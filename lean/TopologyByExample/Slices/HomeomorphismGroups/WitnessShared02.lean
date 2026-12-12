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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
theorem fact0 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1 : ¬(Finite ℕ) :=
  have h4 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4
  (by
    let X := ℕ
    let h_infinite := h4
    exact (Infinite.not_finite))
theorem fact2 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic1 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact4 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact5 : ¬(CompactSpace ℕ) :=
  propLogic1 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact6 : TopologyByExample.CompactOpenHomeoGroup ℕ :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (ℕ)))
theorem fact7 : ¬(Subsingleton ℕ) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact8 : ¬(PreconnectedSpace ℕ) :=
  propLogic1 _ _ _ fact0 fact7 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact9 : Countable ℕ :=
  have h17 : Countable ℕ := inferInstance
  let : Countable ℕ := h17
  (by
    let X := ℕ
    let h_countable := h17
    exact (inferInstance))
theorem fact10 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact11 : ¬(TopologyByExample.CountableHomeomorphismGroup ℕ) :=
  propLogic1 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (ℕ)))
theorem fact12 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℕ) :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ)))
theorem fact13 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace ℕ :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ)))
theorem fact15 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic7 _ _ _ fact0 fact7 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact16 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact17 : TopologyByExample.StronglyLocallyHomogeneousSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (ℕ)))
theorem fact18 : TopologyByExample.OpenOrbitsSpace ℕ :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ)))
theorem fact19 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact20 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact21 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact22 : T0Space ℕ :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact23 : T2Space ℕ :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact24 : T1Space ℕ :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact25 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℕ) :=
  propLogic27 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (ℕ)))
theorem fact26 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact27 : TotallySeparatedSpace ℕ :=
  propLogic28 _ _ _ fact26 fact22 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact28 : TotallyDisconnectedSpace ℕ :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact29 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact30 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact31 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact32 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact33 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact34 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact35 : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
theorem fact36 : ¬(Finite (Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact37 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact38 : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
theorem fact39 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact40 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact41 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact42 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact43 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact44 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact45 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact46 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_torsion
theorem fact47 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact42 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact48 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic29 _ _ fact5 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact49 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic30 _ _ _ _ _ _ _ _ fact0 fact9 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact50 : RegularSpace (OnePoint ℕ) :=
  propLogic31 _ _ _ _ fact23 fact29 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact51 : T2Space (OnePoint ℕ) :=
  propLogic32 _ _ _ fact23 fact29 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact52 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
theorem fact53 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic33 _ _ _ _ fact50 fact51 fact52 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint ℕ)))
theorem fact54 : T0Space (OnePoint ℕ) :=
  propLogic34 _ _ fact22 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact55 : T1Space (OnePoint ℕ) :=
  propLogic34 _ _ fact24 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact56 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact57 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact56 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact58 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact59 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact60 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidDendrite :=
  propLogic11 _ _ _ fact58 fact59 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact61 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact62 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact63 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact64 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact65 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact66 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h102 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h101 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic6 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact64 fact65 h102
  exact h101
theorem fact67 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ _ _ fact58 fact59 fact66 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact68 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact69 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic35 _ _ _ _ fact68 fact57 fact67 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact70 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact56 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact71 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidDendrite)))
theorem fact72 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact73 : T1Space TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact74 : ¬(Finite TopologyByExample.RigidDendrite) :=
  propLogic36 _ _ _ fact73 fact66 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact75 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidDendrite) :=
  propLogic25 _ _ _ fact71 fact67 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact76 : ¬(Subsingleton TopologyByExample.RigidDendrite) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact77 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ _ _ fact63 fact73 fact76 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
theorem fact78 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidDendrite)))
theorem fact79 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact80 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite) :=
  propLogic37 _ _ _ _ fact70 fact73 fact72 (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact81 : T0Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact82 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite)))
theorem fact83 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic27 _ _ _ fact63 fact72 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact84 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
