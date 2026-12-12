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
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
public import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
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
theorem fact0 : Finite TopologyByExample.FourPointCrown := inferInstance
theorem fact1 : CompactSpace TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FourPointCrown)))
theorem fact2 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact3 : T0Space TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.t0Space
theorem fact4 : ¬(T1Space TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_t1Space
theorem fact5 : ¬(R0Space TopologyByExample.FourPointCrown) :=
  propLogic1 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact6 : ¬(RegularSpace TopologyByExample.FourPointCrown) :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FourPointCrown)))
theorem fact7 : ¬(CompletelyRegularSpace TopologyByExample.FourPointCrown) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FourPointCrown)))
theorem fact8 : PreconnectedSpace TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.preconnectedSpace
theorem fact9 : Countable TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.FourPointCrown)))
theorem fact10 : TopologyByExample.CountableEndomorphisms TopologyByExample.FourPointCrown :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.FourPointCrown)))
theorem fact11 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact12 : ¬(TopologyByExample.HasCofiniteTopology TopologyByExample.FourPointCrown) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact13 : ¬(DiscreteTopology TopologyByExample.FourPointCrown) :=
  propLogic1 _ _ _ fact0 fact12 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (TopologyByExample.FourPointCrown)))
theorem fact14 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
theorem fact15 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)))
theorem fact16 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_hfpp
theorem fact17 : ¬(T2Space TopologyByExample.FourPointCrown) :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact18 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown) :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact19 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown) :=
  propLogic5 _ _ _ _ fact1 fact3 fact4 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (TopologyByExample.FourPointCrown)))
theorem fact20 : ¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_rigid
theorem fact21 : TopologyByExample.ScatteredSpace TopologyByExample.FourPointCrown :=
  propLogic6 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.FourPointCrown)))
theorem fact22 : SecondCountableTopology TopologyByExample.FourPointCrown :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FourPointCrown)))
theorem fact23 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.FourPointCrown)))
theorem fact24 : ¬(TotallySeparatedSpace TopologyByExample.FourPointCrown) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FourPointCrown)))
theorem fact25 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact26 : TopologyByExample.AbelianHomeomorphismGroup Unit :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Unit)))
theorem fact27 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact28 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact29 : CompactSpace Unit :=
  propLogic7 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact30 : TopologyByExample.CompactOpenHomeoGroup Unit :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Unit)))
theorem fact31 : Subsingleton Unit := inferInstance
theorem fact32 : DiscreteTopology Unit :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact33 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact34 : TopologyByExample.CountableHomeomorphismGroup Unit :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Unit)))
theorem fact35 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact36 : Finite Unit :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact37 : TopologyByExample.FiniteHomeomorphismGroup Unit :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Unit)))
theorem fact38 : TopologyByExample.FinitelyManyOrbitsSpace Unit :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (Unit)))
theorem fact39 : TopologyByExample.HomeomorphismFixedPointProperty Unit :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (Unit)))
theorem fact40 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Unit)))
theorem fact41 : TopologyByExample.OpenOrbitsSpace Unit :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (Unit)))
theorem fact42 : TopologyByExample.PunctiformSpace Unit :=
  propLogic8 _ _ _ fact28 fact25 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact43 : SecondCountableTopology Unit :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact44 : TopologicalSpace.SeparableSpace Unit :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact45 : TopologyByExample.StronglyLocallyHomogeneousSpace Unit :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Unit)))
theorem fact46 : T0Space Unit :=
  propLogic4 _ _ fact25 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact47 : T2Space Unit :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact48 : T1Space Unit :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact49 : TopologyByExample.TorsionHomeomorphismGroup Unit :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Unit)))
theorem fact50 : TotallyDisconnectedSpace Unit :=
  propLogic9 _ _ _ fact29 fact42 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact51 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact52 : ¬(Finite ℕ) :=
  have h85 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h85
  (by
    let X := ℕ
    let h_infinite := h85
    exact (Infinite.not_finite))
theorem fact53 : ¬(CompactSpace ℕ) :=
  propLogic10 _ _ _ fact51 fact52 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact54 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic11 _ _ fact53 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact55 : Countable ℕ :=
  have h90 : Countable ℕ := inferInstance
  let : Countable ℕ := h90
  (by
    let X := ℕ
    let h_countable := h90
    exact (inferInstance))
theorem fact56 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic12 _ _ _ _ _ _ _ _ fact51 fact55 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact57 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact58 : T2Space ℕ :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact59 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact60 : RegularSpace (OnePoint ℕ) :=
  propLogic13 _ _ _ _ fact58 fact59 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact61 : T2Space (OnePoint ℕ) :=
  propLogic14 _ _ _ fact58 fact59 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact62 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic4 _ _ fact56 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
theorem fact63 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic15 _ _ _ _ fact60 fact61 fact62 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint ℕ)))
theorem fact64 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact65 : T0Space ℕ :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact66 : T0Space (OnePoint ℕ) :=
  propLogic16 _ _ fact65 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact67 : T1Space ℕ :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact68 : T1Space (OnePoint ℕ) :=
  propLogic16 _ _ fact67 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact69 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact70 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic4 _ _ fact69 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact71 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion
theorem fact72 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) :=
  propLogic10 _ _ _ fact70 fact71 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact73 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact74 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact75 : TopologyByExample.CompactOpenHomeoGroup ℝ := TopologyByExample.HomeoGroups.real_compactOpenHomeoGroup
theorem fact76 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact77 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact78 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact79 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition80 : Nonempty ℝ := by
  have h124 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h124
theorem fact81 : ¬(Subsingleton ℝ) :=
  have _h125 : Nonempty ℝ := condition80
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact82 : ¬(Countable ℝ) :=
  propLogic17 _ _ _ fact73 fact81 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact83 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
theorem fact84 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact85 : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) :=
  propLogic18 _ _ _ fact84 fact82 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℝ)))
theorem fact86 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact87 : ¬(DiscreteTopology ℝ) :=
  propLogic17 _ _ _ fact78 fact81 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact88 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact89 : ¬(Finite ℝ) :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact90 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact91 : TopologyByExample.FinitelyManyOrbitsSpace ℝ :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℝ)))
theorem fact92 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogic19 _ _ _ fact69 fact81 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
theorem fact93 : LocallyCompactSpace ℝ :=
  propLogic9 _ _ _ fact78 fact88 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact94 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact95 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact96 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact97 : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh
theorem fact98 : TopologyByExample.OpenOrbitsSpace ℝ :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ)))
theorem fact99 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact100 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic20 _ _ _ fact88 fact99 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact101 : T2Space ℝ :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact102 : T1Space ℝ :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact103 : T0Space ℝ :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact104 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact105 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact106 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_abelian
theorem fact107 : Finite TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.finite
theorem fact108 : CompactSpace TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SierpinskiCube)))
theorem fact109 : PreconnectedSpace TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.preconnectedSpace
theorem fact110 : Countable TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.SierpinskiCube)))
theorem fact111 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube :=
  propLogic4 _ _ fact107 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)))
theorem fact112 : T0Space TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.t0Space
theorem fact113 : TopologyByExample.ScatteredSpace TopologyByExample.SierpinskiCube :=
  propLogic6 _ _ _ fact107 fact112 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.SierpinskiCube)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
