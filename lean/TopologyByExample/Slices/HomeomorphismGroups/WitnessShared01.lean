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
public import TopologyByExample.Operators.CofiniteRefinement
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
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RefinementOrder
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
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
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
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
public import TopologyByExample.Theorems.Metacompactness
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
public import TopologyByExample.Theorems.ParaDirected
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.RightRayArcs
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UpperMetacompactness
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
theorem fact0 : TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_slh
theorem fact1 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact2 : T0Space (CofiniteTopology ℕ) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact4 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact5 : ¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic4 _ _ _ _ fact0 fact2 fact4 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact6 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact7 : TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_compactOpenHomeoGroup
theorem fact8 : Countable (CofiniteTopology ℕ) :=
  have h11 : Countable ℕ := inferInstance
  let : Countable ℕ := h11
  (by
    let X := ℕ
    let h_countable := h11
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact9 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h14 : Countable ℕ := inferInstance
  let : Countable ℕ := h14
  (by
    let X := ℕ
    let h_countable := h14
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact10 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h16 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h16
  (by
    let X := ℕ
    let h_infinite := h16
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition11 : Nonempty (CofiniteTopology ℕ) := by
  have h18 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h18
  have h17 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h18
    exact (inferInstance))
  exact h17
theorem fact12 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h19 : Nonempty (CofiniteTopology ℕ) := condition11
  propLogic45 _ _ _ _ _ _ fact6 fact9 fact1 fact10 fact3 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact13 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ _ fact8 fact12 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact14 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h23 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h23
  (by
    let X := ℕ
    let h_infinite := h23
    exact (inferInstance))
theorem fact15 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact16 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact17 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact16 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact18 : TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (CofiniteTopology ℕ)))
theorem fact19 : TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ) :=
  propLogic13 _ _ _ fact18 fact6 (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (CofiniteTopology ℕ)))
theorem fact20 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_hfpp
theorem fact21 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h34 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h34
  (by
    let X := ℕ
    let h_infinite := h34
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact22 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact21 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact23 : ¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact24 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact25 : ¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_torsion
theorem fact26 : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact27 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact28 : TopologyByExample.BihomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact29 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact30 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h46 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h46
  have h47 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h46
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h47
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h46
    let h_infinite := h47
    exact (Infinite.not_finite))
theorem fact31 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact29 fact30 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact32 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact33 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact29 fact32 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact34 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h54 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h54
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h54
    exact (not_countable))
theorem fact35 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic22 _ _ _ fact29 fact34 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact36 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ fact29 fact32 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact37 : TopologyByExample.HomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact38 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact39 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact40 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic40 _ _ _ fact39 fact34 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact41 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact42 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact43 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact44 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact45 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact46 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic13 _ _ _ fact45 fact42 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact47 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact46 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact48 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
theorem fact49 : TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact50 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_torsion
theorem fact51 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic5 _ _ _ fact49 fact50 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact52 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_biconnected
theorem fact53 : CompactSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem fact54 : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem fact55 : WeaklyLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact56 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic19 _ _ _ fact54 fact55 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact57 : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem fact58 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
theorem fact59 : ¬(Countable TopologyByExample.DyadicSolenoid.Space) :=
  propLogic9 _ _ fact58 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact60 : TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact61 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic15 _ _ _ fact60 fact59 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact62 : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
theorem fact63 : ¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic9 _ _ fact62 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact64 : ¬(Finite TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact65 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic9 _ _ fact50 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact66 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic7 _ _ fact60 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact67 : ¬(Subsingleton TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact68 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space) :=
  propLogic10 _ _ _ fact48 fact67 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact69 : TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact70 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
theorem fact71 : RegularSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact72 : ¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact73 : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem fact74 : T2Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact75 : T1Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact76 : T0Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic7 _ _ fact75 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact77 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
theorem fact78 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_uniquelyHomogeneous
theorem fact79 : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) :=
  have h120 : ∃ a b : TopologyByExample.Spaces.Incidence.periodic.G, a * b ≠ b * a := TopologyByExample.Spaces.Incidence.periodic_noncomm
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_nonabelian := h120
    exact (TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian))
theorem fact80 : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
theorem fact81 : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
theorem fact82 : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.noetherian))
theorem fact83 : ¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact84 : ¬(BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h126 : (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3 h4
    let : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    let : BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h121 : ¬(BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic46 (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact80 fact81 fact82 fact83 h126
  exact h121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact85 : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h128 : (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h127 : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic7 (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact82 h128
  exact h127
theorem fact86 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
theorem fact87 : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact88 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h133 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h131 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic0 (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact87 h133
  exact h131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact89 : PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h134 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h130 : PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic7 (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact88 h134
  exact h130
theorem fact90 : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact91 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h137 : (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h135 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic14 (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact80 fact90 h137
  exact h135
theorem fact92 : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  have h140 : ∀ g : TopologyByExample.Spaces.Incidence.periodic.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := TopologyByExample.Spaces.Incidence.periodic_order
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_torsion := h140
    exact (TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact93 : ¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h141 : (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.discrete-torsion-homeo-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h138 : ¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic30 (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact92 fact83 h141
  exact h138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact94 : ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h143 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.hyperconnected-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h142 : ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic7 (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact87 h143
  exact h142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact95 : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h146 : (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h145 : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic7 (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact90 h146
  exact h145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact96 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h147 : (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h144 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic15 (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact95 fact83 h147
  exact h144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact97 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h149 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.hyperconnected-isolated-point-implies-baire» (X := X) : BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h148 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic15 (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact87 fact84 h149
  exact h148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact98 : ¬(Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h152 : (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h151 : ¬(Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic2 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact79 h152
  exact h151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact99 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h153 : (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h150 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic47 (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact90 fact98 h153
  exact h150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact100 : ¬(TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h155 : (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h154 : ¬(TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic15 (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact82 fact83 h155
  exact h154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact101 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h157 : (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3
    let : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h156 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic48 (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact85 fact90 fact93 h157
  exact h156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact102 : TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h159 : (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h158 : TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic0 (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact95 h159
  exact h158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact103 : ¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h161 : (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h160 : ¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic2 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact79 h161
  exact h160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact104 : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h164 : (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h163 : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic7 (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact81 h164
  exact h163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact105 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h165 : (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h162 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic49 (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact90 fact104 fact93 h165
  exact h162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact106 : ¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h167 : (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h166 : ¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic2 (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact100 h167
  exact h166
theorem fact107 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact108 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact109 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact110 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic19 _ _ _ fact108 fact109 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact111 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact112 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact113 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact114 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact115 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic19 _ _ _ fact114 fact109 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact116 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact117 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic50 _ _ _ _ _ _ fact110 fact113 fact111 fact115 fact116 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact118 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact119 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic7 _ _ fact118 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact120 : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
theorem fact121 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact122 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact123 : TopologyByExample.OpenOrbitsSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact124 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic32 _ _ _ fact110 fact117 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact125 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact126 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic7 _ _ fact125 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact127 : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic7 _ _ fact126 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact128 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact129 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact130 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ fact129 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact131 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact132 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact133 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion
theorem fact134 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) :=
  propLogic5 _ _ _ fact132 fact133 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact135 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact136 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact137 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact138 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact139 : PreconnectedSpace ℝ :=
  propLogic7 _ _ fact138 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact140 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition141 : Nonempty ℝ := by
  have h206 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h206
theorem fact142 : ¬(Subsingleton ℝ) :=
  have _h207 : Nonempty ℝ := condition141
  propLogic2 _ _ fact140 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact143 : ¬(Countable ℝ) :=
  propLogic51 _ _ _ fact135 fact142 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact144 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact145 : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) :=
  propLogic15 _ _ _ fact144 fact143 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℝ)))
theorem fact146 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact147 : ¬(DiscreteTopology ℝ) :=
  propLogic51 _ _ _ fact139 fact142 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact148 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact149 : ¬(Finite ℝ) :=
  propLogic2 _ _ fact136 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact150 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) :=
  propLogic9 _ _ fact133 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact151 : TopologyByExample.FinitelyManyOrbitsSpace ℝ :=
  propLogic7 _ _ fact144 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℝ)))
theorem fact152 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogic10 _ _ _ fact131 fact142 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
theorem fact153 : LocallyCompactSpace ℝ :=
  propLogic39 _ _ _ fact139 fact148 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact154 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact155 : LocallyConnectedSpace ℝ :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact156 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact157 : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh
theorem fact158 : TopologyByExample.OpenOrbitsSpace ℝ :=
  propLogic7 _ _ fact157 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ)))
theorem fact159 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact160 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic52 _ _ _ fact148 fact159 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact161 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact162 : T2Space ℝ :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact163 : T1Space ℝ :=
  propLogic7 _ _ fact162 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact164 : T0Space ℝ :=
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact165 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact166 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic2 _ _ fact165 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact167 : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.Spaces.RealLayeredSpace.refined_abelian
theorem fact168 : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.t0Space
theorem fact169 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact170 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h250 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h249 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic7 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact169 h250
  exact h249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact171 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h251 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h248 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic0 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact170 h251
  exact h248
theorem fact172 : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := inferInstance
theorem fact173 : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.separable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact174 : ∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have h255 : (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h254 : ∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := propLogic7 (∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact173 h255
  exact h254
theorem fact175 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.Spaces.RealLayeredSpace.not_countableHomeomorphismGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact176 : ¬(Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h257 : (Countable TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h256 : ¬(Countable TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic30 (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact169 fact175 h257
  exact h256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact177 : ¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h258 : (∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.countable-chain-condition-discrete-implies-countable» (X := X) (h1 := h1) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h253 : ¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic31 (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) fact174 fact176 h258
  exact h253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact178 : ¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h259 : (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T1Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h252 : ¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic32 (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) fact172 fact177 h259
  exact h252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact179 : ¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h260 : (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h247 : ¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic35 (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) fact168 fact171 fact178 h260
  exact h247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact180 : ¬(CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h261 : ((CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-compact» (X := X) : (CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h246 : ¬(CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic53 (CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact179 h261
  exact h246
theorem fact181 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := TopologyByExample.Spaces.RealLayeredSpace.refined_not_cog
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact182 : T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h265 : (((T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-t1» (X := X) : ((T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))))
  have h264 : T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic54 (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) h265
  exact h264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact183 : T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h266 : (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h263 : T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic7 (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) fact182 h266
  exact h263
theorem fact184 : PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.Spaces.RealLayeredSpace.refined_hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact185 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h269 : (PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h268 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic0 (PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) fact184 h269
  exact h268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact186 : ¬(Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h272 : (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h271 : ¬(Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic2 (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) fact175 h272
  exact h271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact187 : ¬(Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h273 : ((Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ↔ (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-subsingleton» (X := X) : (Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ↔ (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X))
  have h270 : ¬(Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic53 (Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) fact186 h273
  exact h270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact188 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h274 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h267 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic5 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) fact185 fact187 h274
  exact h267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact189 : ¬(CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h275 : (CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h1
    let : T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h262 : ¬(CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic30 (CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) fact183 fact188 h275
  exact h262
theorem fact190 : TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.Spaces.RealLayeredSpace.refined_separable
theorem fact191 : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.Spaces.RealLayeredSpace.refined_unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact192 : ¬(DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h278 : (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h277 : ¬(DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic2 (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) fact181 h278
  exact h277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact193 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h279 : (TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h3
    exact («conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h276 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic4 (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) fact190 fact191 fact192 h279
  exact h276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact194 : ¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h281 : (((TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-countable-homeomorphism-group» (X := X) : ((TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h280 : ¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic55 (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact175 h281
  exact h280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact195 : ¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h284 : (Finite TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : Finite TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.finite-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h283 : ¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic2 (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) fact176 h284
  exact h283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact196 : ¬(Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h285 : ((Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-finite» (X := X) : (Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h282 : ¬(Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic53 (Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) fact195 h285
  exact h282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact197 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h288 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h287 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic2 (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact175 h288
  exact h287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact198 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h289 : (((TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-finite-homeomorphism-group» (X := X) : ((TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h286 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic55 (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact197 h289
  exact h286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact199 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h292 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h291 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic7 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact170 h292
  exact h291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact200 : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h293 : (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h290 : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic7 (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact199 h293
  exact h290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact201 : TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h296 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h295 : TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic7 (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact170 h296
  exact h295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact202 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h297 : (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h1
    let : TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h294 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic15 (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) fact201 fact192 h297
  exact h294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact203 : LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h299 : (PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h298 : LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic0 (PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) fact184 h299
  exact h298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact204 : ¬(SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h303 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h302 : ¬(SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic37 (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact168 fact172 fact176 h303
  exact h302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact205 : ¬(SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h304 : (((SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-second-countable» (X := X) : ((SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h301 : ¬(SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic55 (SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) fact204 h304
  exact h301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact206 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h305 : (TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h1
    let : TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h300 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic30 (TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) fact190 fact205 h305
  exact h300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact207 : TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h307 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h306 : TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic7 (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact171 h307
  exact h306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact208 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h310 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h309 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic2 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact197 h310
  exact h309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact209 : ¬(TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h311 : (((TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-rigid» (X := X) : ((TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h308 : ¬(TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic55 (TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact208 h311
  exact h308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact210 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h313 : (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h2
    let : T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h312 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic44 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) fact167 fact183 fact192 h313
  exact h312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact211 : ¬(T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h315 : (PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h1
    let : T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h314 : ¬(T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic32 (PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (Subsingleton (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) fact184 fact187 h315
  exact h314
theorem fact212 : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.ultraconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact213 : ¬(IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h320 : (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h319 : ¬(IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic30 (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact168 fact186 h320
  exact h319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact214 : ¬(R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h321 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : R0Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.ultraconnected-r0-implies-indiscrete» (X := X) : IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h318 : ¬(R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic15 (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact212 fact213 h321
  exact h318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact215 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h322 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h317 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic32 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact171 fact214 h322
  exact h317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact216 : ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h323 : (((TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-torsion-homeomorphism-group» (X := X) : ((TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h316 : ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic55 (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact215 h323
  exact h316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact217 : ¬(TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h325 : (LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h324 : ¬(TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic31 (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (LocallyConnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) fact203 fact192 h325
  exact h324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact218 : ¬(TotallySeparatedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
  have h327 : (TotallySeparatedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) → (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TotallySeparatedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))
  have h326 : ¬(TotallySeparatedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) := propLogic2 (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) (TotallySeparatedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) fact211 h327
  exact h326
theorem fact219 : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
theorem fact220 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
theorem fact221 : PreirreducibleSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.preirreducibleSpace
theorem fact222 : TopologyByExample.StronglyConnectedSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact223 : ¬(IndiscreteTopology TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact219 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact224 : ¬(CompletelyRegularSpace TopologyByExample.RightOrderIntegers) :=
  propLogic47 _ _ _ fact222 fact223 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact225 : PreconnectedSpace TopologyByExample.RightOrderIntegers := inferInstance
theorem fact226 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
theorem fact227 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogic7 _ _ fact226 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact228 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic7 _ _ fact227 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact229 : ¬(Subsingleton TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact230 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers) :=
  propLogic47 _ _ _ fact226 fact229 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact231 : T0Space TopologyByExample.RightOrderIntegers := inferInstance
theorem fact232 : ¬(T1Space TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_t1
theorem fact233 : ¬(T2Space TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact232 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact234 : ¬(TotallySeparatedSpace TopologyByExample.RightOrderIntegers) :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact235 : TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ) := TopologyByExample.HomeoGroups.rightOrderReal_slh
theorem fact236 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact237 : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
theorem fact238 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact237 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem fact239 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ _ _ fact235 fact236 fact238 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
theorem fact240 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
theorem fact241 : ¬(CountablyCompactSpace (Topology.WithUpper ℝ)) :=
  have h353 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h353
  have h354 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h353
    exact (inferInstance))
  let : Nonempty ℝ := h354
  have h355 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h355
  have h356 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h357 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h353
    let h_nonempty := h354
    let h_no_bot := h355
    let h_embeds_in_reals := h356
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h353
    let h_nonempty := h354
    let h_no_bot := h355
    let h_embeds_in_reals := h356
    let h_countable_coinitial := h357
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact242 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic9 _ _ fact241 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
theorem fact243 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_cdh
theorem fact244 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic30 _ _ _ fact235 fact243 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (Topology.WithUpper ℝ)))
theorem fact245 : SecondCountableTopology (Topology.WithUpper ℝ) :=
  have h365 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  (by
    let X := ℝ
    let h_embeds_in_reals := h365
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact246 : TopologyByExample.SigmaLocallyFiniteBase (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact245 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (Topology.WithUpper ℝ)))
theorem fact247 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h369 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h369
  have h370 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h369
    exact (inferInstance))
  let : Nonempty ℝ := h370
  have h371 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h371
  have h372 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h373 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h369
    let h_nonempty := h370
    let h_no_bot := h371
    let h_embeds_in_reals := h372
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h369
    let h_nonempty := h370
    let h_no_bot := h371
    let h_embeds_in_reals := h372
    let h_countable_coinitial := h373
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact248 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
theorem fact249 : ¬(RegularSpace (Topology.WithUpper ℝ)) :=
  propLogic22 _ _ _ fact246 fact248 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem fact250 : ¬(CompletelyRegularSpace (Topology.WithUpper ℝ)) :=
  propLogic9 _ _ fact249 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℝ)))
theorem fact251 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact252 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic7 _ _ fact251 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
theorem fact253 : ¬(Countable (Topology.WithUpper ℝ)) := TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable
theorem fact254 : TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic7 _ _ fact235 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℝ)))
theorem fact255 : TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ) :=
  propLogic13 _ _ _ fact254 fact252 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Topology.WithUpper ℝ)))
theorem fact256 : ¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic15 _ _ _ fact255 fact253 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (Topology.WithUpper ℝ)))
theorem fact257 : ¬(Finite (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact253 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Topology.WithUpper ℝ)))
theorem fact258 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_torsion
theorem fact259 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic9 _ _ fact258 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℝ)))
theorem fact260 : TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic7 _ _ fact255 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Topology.WithUpper ℝ)))
theorem fact261 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact262 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_hfpp
theorem fact263 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
theorem fact264 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
theorem fact265 : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic7 _ _ fact264 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
theorem fact266 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
theorem fact267 : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact268 : WeaklyLocallyCompactSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact269 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic22 _ _ _ fact268 fact244 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Topology.WithUpper ℝ)))
theorem fact270 : ¬(TopologyByExample.RigidSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact237 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem fact271 : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h408 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h408
  (by
    let X := ℝ
    let h_nontrivial := h408
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact272 : ¬(T1Space (Topology.WithUpper ℝ)) :=
  propLogic40 _ _ _ fact265 fact241 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
theorem fact273 : ¬(T2Space (Topology.WithUpper ℝ)) :=
  propLogic32 _ _ _ fact263 fact271 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℝ)))
theorem fact274 : ¬(TotallySeparatedSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpper ℝ)))
theorem fact275 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_abelian
theorem fact276 : Finite TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.finite
theorem fact277 : CompactSpace TopologyByExample.SierpinskiCube :=
  propLogic7 _ _ fact276 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SierpinskiCube)))
theorem fact278 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube :=
  propLogic7 _ _ fact276 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.SierpinskiCube)))
theorem fact279 : T0Space TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.t0Space
theorem fact280 : ¬(T1Space TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_t1Space
theorem fact281 : ¬(R0Space TopologyByExample.SierpinskiCube) :=
  propLogic24 _ _ _ fact279 fact280 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
theorem fact282 : ¬(RegularSpace TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SierpinskiCube)))
theorem fact283 : ¬(CompletelyRegularSpace TopologyByExample.SierpinskiCube) :=
  propLogic9 _ _ fact282 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SierpinskiCube)))
theorem fact284 : PreconnectedSpace TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.preconnectedSpace
theorem fact285 : Countable TopologyByExample.SierpinskiCube :=
  propLogic7 _ _ fact276 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.SierpinskiCube)))
theorem fact286 : ¬(Subsingleton TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ fact275 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
theorem fact287 : ¬(DiscreteTopology TopologyByExample.SierpinskiCube) :=
  propLogic51 _ _ _ fact284 fact286 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
theorem fact288 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic29 _ _ _ fact285 fact287 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SierpinskiCube)) (h2 := h2))
theorem fact289 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.hfpp
theorem fact290 : SecondCountableTopology TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SierpinskiCube)))
theorem fact291 : ¬(T2Space TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
theorem fact292 : ¬(TotallySeparatedSpace TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ fact291 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared01
