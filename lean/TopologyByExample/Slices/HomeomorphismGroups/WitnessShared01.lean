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
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Sierpinski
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
public import TopologyByExample.Theorems.CountableDispersionSet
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
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
theorem fact0 : Finite TopologyByExample.FourPointCrown := inferInstance
theorem fact1 : CompactSpace TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FourPointCrown)))
theorem fact2 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact3 : T0Space TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.t0Space
theorem fact4 : ¬(T1Space TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_t1Space
theorem fact5 : ¬(R0Space TopologyByExample.FourPointCrown) :=
  propLogic25 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact6 : ¬(RegularSpace TopologyByExample.FourPointCrown) :=
  propLogic11 _ _ fact5 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FourPointCrown)))
theorem fact7 : ¬(CompletelyRegularSpace TopologyByExample.FourPointCrown) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FourPointCrown)))
theorem fact8 : PreconnectedSpace TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.preconnectedSpace
theorem fact9 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact10 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem fact11 : ¬(T2Space TopologyByExample.FourPointCrown) :=
  propLogic11 _ _ fact4 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact12 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact13 : ¬(DiscreteTopology TopologyByExample.FourPointCrown) :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FourPointCrown)))
theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)))
theorem fact15 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_hfpp
theorem fact16 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown) :=
  propLogic26 _ _ _ _ fact1 fact3 fact4 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact17 : ¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_rigid
theorem fact18 : TopologyByExample.ScatteredSpace TopologyByExample.FourPointCrown :=
  propLogic16 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.FourPointCrown)))
theorem fact19 : SecondCountableTopology TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FourPointCrown)))
theorem fact20 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem fact21 : ¬(TotallySeparatedSpace TopologyByExample.FourPointCrown) :=
  propLogic11 _ _ fact11 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact22 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact23 : ¬(Finite ℕ) :=
  have h37 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h37
  (by
    let X := ℕ
    let h_infinite := h37
    exact (Infinite.not_finite))
theorem fact24 : ¬(CompactSpace ℕ) :=
  propLogic27 _ _ _ fact22 fact23 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact25 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic18 _ _ fact24 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact26 : Countable ℕ :=
  have h42 : Countable ℕ := inferInstance
  let : Countable ℕ := h42
  (by
    let X := ℕ
    let h_countable := h42
    exact (inferInstance))
theorem fact27 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic28 _ _ _ _ _ _ _ _ fact22 fact26 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact28 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint ℕ)))
theorem fact29 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact30 : T0Space ℕ :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact31 : T0Space (OnePoint ℕ) :=
  propLogic29 _ _ fact30 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact32 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact33 : T2Space ℕ :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact34 : T1Space ℕ :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact35 : T1Space (OnePoint ℕ) :=
  propLogic29 _ _ fact34 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact36 : WeaklyLocallyCompactSpace ℕ :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact37 : T2Space (OnePoint ℕ) :=
  propLogic30 _ _ _ fact33 fact36 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact38 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact39 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact40 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion
theorem fact41 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) :=
  propLogic27 _ _ _ fact39 fact40 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact42 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact43 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact44 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact45 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact46 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact47 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition48 : Nonempty ℝ := by
  have h72 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h72
theorem fact49 : ¬(Subsingleton ℝ) :=
  have _h73 : Nonempty ℝ := condition48
  propLogic11 _ _ fact47 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact50 : ¬(Countable ℝ) :=
  propLogic6 _ _ _ fact42 fact49 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact51 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact52 : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) :=
  propLogic8 _ _ _ fact51 fact50 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℝ)))
theorem fact53 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact54 : ¬(DiscreteTopology ℝ) :=
  propLogic6 _ _ _ fact46 fact49 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact55 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact56 : ¬(Finite ℝ) :=
  propLogic11 _ _ fact43 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact57 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact58 : TopologyByExample.FinitelyManyOrbitsSpace ℝ :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℝ)))
theorem fact59 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogic17 _ _ _ fact38 fact49 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
theorem fact60 : LocallyCompactSpace ℝ :=
  propLogic31 _ _ _ fact46 fact55 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact61 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact62 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact63 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact64 : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh
theorem fact65 : TopologyByExample.OpenOrbitsSpace ℝ :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ)))
theorem fact66 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact67 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic32 _ _ _ fact55 fact66 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact68 : T2Space ℝ :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact69 : T1Space ℝ :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact70 : T0Space ℝ :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact71 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic11 _ _ fact66 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact72 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic11 _ _ fact71 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact73 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact74 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact75 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
theorem fact76 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact77 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealProjectivePlane :=
  propLogic16 _ _ _ fact74 fact76 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact78 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact79 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact80 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
theorem fact81 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem fact82 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact83 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact84 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
theorem fact85 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
theorem fact86 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact87 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_stronglyLocallyHomogeneous
theorem fact88 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact89 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic22 _ _ _ fact81 fact74 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact90 : T0Space TopologyByExample.RealProjectivePlane :=
  propLogic22 _ _ _ fact89 fact80 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact91 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact92 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
theorem fact93 : TopologyByExample.RigidSpace Prop := TopologyByExample.HomeoGroups.sierpinski_rigid
theorem fact94 : TopologyByExample.AbelianHomeomorphismGroup Prop :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Prop)))
theorem fact95 : Finite Prop := inferInstance
theorem fact96 : T0Space Prop := inferInstance
theorem fact97 : TopologyByExample.ScatteredSpace Prop :=
  propLogic16 _ _ _ fact95 fact96 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
theorem fact98 : BaireSpace Prop :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Prop)))
theorem fact99 : CompactSpace Prop :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact100 : TopologyByExample.CompactOpenHomeoGroup Prop :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop)))
theorem fact101 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact102 : PreconnectedSpace Prop :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact103 : Countable Prop :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
theorem fact104 : TopologyByExample.CountableDimensionalSpace Prop :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (Prop)))
theorem fact105 : TopologyByExample.FiniteHomeomorphismGroup Prop :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop)))
theorem fact106 : TopologyByExample.CountableHomeomorphismGroup Prop :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Prop)))
theorem fact107 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact108 : ¬(T2Space Prop) :=
  propLogic11 _ _ fact107 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact109 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact110 : ¬(DiscreteTopology Prop) :=
  propLogic2 _ _ fact109 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Prop)))
theorem fact111 : TopologyByExample.FinitelyManyOrbitsSpace Prop :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Prop)))
theorem fact112 : PreirreducibleSpace Prop := TopologyByExample.Sierpinski.preirreducibleSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition113 : Nonempty Prop := by
  have h159 : Nonempty Prop := inferInstance
  exact h159
theorem fact114 : TopologyByExample.HomeomorphismFixedPointProperty Prop :=
  have _h160 : Nonempty Prop := condition113
  propLogic33 _ _ _ _ _ fact98 fact112 fact104 fact96 (fun _ _ _ _ ↦ «conditional_rule.baire-hyperconnected-countable-dimensional-t0-nonempty-implies-hfpp» (X := (Prop)))
theorem fact115 : ¬(TopologyByExample.OpenOrbitsSpace Prop) :=
  propLogic26 _ _ _ _ fact99 fact96 fact107 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (Prop)))
theorem fact116 : SecondCountableTopology Prop :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact117 : TopologyByExample.TorsionHomeomorphismGroup Prop :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared01
