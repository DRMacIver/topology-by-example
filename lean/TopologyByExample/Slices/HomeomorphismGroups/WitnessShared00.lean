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
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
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
Generated shared intermediate witness facts (shard 00).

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
theorem fact0 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1 : ¬(Finite ℕ) :=
  have h5 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h5
  (by
    let X := ℕ
    let h_infinite := h5
    exact (Infinite.not_finite))
theorem fact2 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact3 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic1 _ _ fact2 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact4 : Countable ℕ :=
  have h10 : Countable ℕ := inferInstance
  let : Countable ℕ := h10
  (by
    let X := ℕ
    let h_countable := h10
    exact (inferInstance))
theorem fact5 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic2 _ _ _ _ _ _ _ _ fact0 fact4 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact6 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact7 : T2Space ℕ :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact8 : WeaklyLocallyCompactSpace ℕ :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact9 : RegularSpace (OnePoint ℕ) :=
  propLogic4 _ _ _ _ fact7 fact8 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact10 : T2Space (OnePoint ℕ) :=
  propLogic5 _ _ _ fact7 fact8 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact11 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
theorem fact12 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic6 _ _ _ _ fact9 fact10 fact11 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint ℕ)))
theorem fact13 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact14 : T0Space ℕ :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact15 : T0Space (OnePoint ℕ) :=
  propLogic7 _ _ fact14 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact16 : T1Space ℕ :=
  propLogic8 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact17 : T1Space (OnePoint ℕ) :=
  propLogic7 _ _ fact16 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact18 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact19 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact20 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion
theorem fact21 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) :=
  propLogic0 _ _ _ fact19 fact20 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact22 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact23 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact24 : TopologyByExample.CompactOpenHomeoGroup ℝ := TopologyByExample.HomeoGroups.real_compactOpenHomeoGroup
theorem fact25 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact26 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact27 : PreconnectedSpace ℝ :=
  propLogic8 _ _ fact26 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact28 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition29 : Nonempty ℝ := by
  have h44 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h44
theorem fact30 : ¬(Subsingleton ℝ) :=
  have _h45 : Nonempty ℝ := condition29
  propLogic9 _ _ fact28 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact31 : ¬(Countable ℝ) :=
  propLogic10 _ _ _ fact22 fact30 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact32 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
theorem fact33 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic3 _ _ fact19 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact34 : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) :=
  propLogic11 _ _ _ fact33 fact31 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℝ)))
theorem fact35 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact36 : ¬(DiscreteTopology ℝ) :=
  propLogic10 _ _ _ fact27 fact30 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact37 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact38 : ¬(Finite ℝ) :=
  propLogic9 _ _ fact23 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact39 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) :=
  propLogic12 _ _ fact20 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact40 : TopologyByExample.FinitelyManyOrbitsSpace ℝ :=
  propLogic8 _ _ fact33 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℝ)))
theorem fact41 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogic13 _ _ _ fact18 fact30 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
theorem fact42 : LocallyCompactSpace ℝ :=
  propLogic14 _ _ _ fact27 fact37 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact43 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact44 : LocallyConnectedSpace ℝ :=
  propLogic8 _ _ fact43 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact45 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact46 : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh
theorem fact47 : TopologyByExample.OpenOrbitsSpace ℝ :=
  propLogic8 _ _ fact46 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ)))
theorem fact48 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact49 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic15 _ _ _ fact37 fact48 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact50 : T2Space ℝ :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact51 : T1Space ℝ :=
  propLogic8 _ _ fact50 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact52 : T0Space ℝ :=
  propLogic8 _ _ fact51 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact53 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic9 _ _ fact48 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact54 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic9 _ _ fact53 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact55 : TopologyByExample.RigidSpace Prop := TopologyByExample.HomeoGroups.sierpinski_rigid
theorem fact56 : TopologyByExample.AbelianHomeomorphismGroup Prop :=
  propLogic8 _ _ fact55 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Prop)))
theorem fact57 : T0Space Prop := inferInstance
theorem fact58 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact59 : ¬(T2Space Prop) :=
  propLogic9 _ _ fact58 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact60 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop) :=
  propLogic0 _ _ _ fact57 fact59 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop)))
theorem fact61 : Finite Prop := inferInstance
theorem fact62 : CompactSpace Prop :=
  propLogic8 _ _ fact61 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact63 : TopologyByExample.CompactOpenHomeoGroup Prop :=
  propLogic8 _ _ fact61 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop)))
theorem fact64 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact65 : PreconnectedSpace Prop :=
  propLogic8 _ _ fact64 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact66 : Countable Prop :=
  propLogic8 _ _ fact61 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
theorem fact67 : TopologyByExample.FiniteHomeomorphismGroup Prop :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop)))
theorem fact68 : TopologyByExample.CountableHomeomorphismGroup Prop :=
  propLogic8 _ _ fact67 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop)))
theorem fact69 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic12 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact70 : ¬(DiscreteTopology Prop) :=
  propLogic12 _ _ fact69 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Prop)))
theorem fact71 : TopologyByExample.FinitelyManyOrbitsSpace Prop :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition72 : Nonempty Prop := by
  have h108 : Nonempty Prop := inferInstance
  exact h108
theorem fact73 : ¬(Subsingleton Prop) :=
  have _h109 : Nonempty Prop := condition72
  propLogic9 _ _ fact60 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (Prop)))
theorem fact74 : TopologyByExample.HomeomorphismFixedPointProperty Prop :=
  propLogic16 _ _ _ fact55 fact73 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Prop)) (h2 := h2))
theorem fact75 : TopologyByExample.TorsionHomeomorphismGroup Prop :=
  propLogic3 _ _ fact67 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop)))
theorem fact76 : ¬(R0Space Prop) :=
  propLogic17 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact77 : ¬(TopologyByExample.OpenOrbitsSpace Prop) :=
  propLogic18 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.open-orbits-torsion-implies-r0» (X := (Prop)))
theorem fact78 : TopologyByExample.ScatteredSpace Prop :=
  propLogic19 _ _ _ fact61 fact57 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
theorem fact79 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact80 : CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact79 fact79 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact81 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact82 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact83 : TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact82 fact82 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact84 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact85 : SecondCountableTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact84 fact84 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact86 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact87 : TopologicalSpace.SeparableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact86 fact86 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact88 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact89 : T0Space TopologyByExample.RigidDendrite :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidDendrite)))
theorem fact90 : T0Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact89 fact89 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact91 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact92 : T1Space TopologyByExample.RigidDendrite :=
  propLogic8 _ _ fact91 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact93 : T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact92 fact92 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact94 : T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ fact91 fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
theorem fact95 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact96 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact97 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact98 : T2Space unitInterval :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact99 : TopologyByExample.CompactOpenHomeoGroup unitInterval :=
  propLogic19 _ _ _ fact96 fact98 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (unitInterval)))
theorem fact100 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact101 : PreconnectedSpace unitInterval :=
  propLogic8 _ _ fact100 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact102 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact103 : ¬(DiscreteTopology unitInterval) :=
  propLogic9 _ _ fact102 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact104 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem fact105 : T1Space unitInterval :=
  propLogic8 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact106 : ¬(Subsingleton unitInterval) :=
  propLogic9 _ _ fact95 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact107 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic21 _ _ _ _ fact101 fact105 fact106 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact108 : TopologyByExample.HomeomorphismFixedPointProperty unitInterval :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (unitInterval)))
theorem fact109 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact110 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic22 _ _ _ fact101 fact109 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact111 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact112 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic23 _ _ fact102 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact113 : T0Space unitInterval :=
  propLogic8 _ _ fact105 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact114 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic9 _ _ fact111 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact115 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic9 _ _ fact114 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
