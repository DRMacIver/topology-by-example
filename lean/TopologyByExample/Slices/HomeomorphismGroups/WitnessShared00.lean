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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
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
theorem fact0 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact1 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact2 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact3 : T2Space TopologyByExample.Appert :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact4 : T1Space TopologyByExample.Appert :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact5 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact6 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact7 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic3 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact8 : ¬(Finite TopologyByExample.Appert) :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact9 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic5 _ _ _ _ fact1 fact4 fact8 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact10 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact11 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic6 _ _ _ _ fact10 fact4 fact6 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact12 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact13 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Appert :=
  propLogic7 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (TopologyByExample.Appert)))
theorem fact14 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact15 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact16 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic3 _ _ _ fact15 fact6 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact17 : Countable TopologyByExample.Appert := inferInstance
theorem fact18 : NormalSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact19 : TopologyByExample.PseudonormalSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.Appert)))
theorem fact20 : RegularSpace TopologyByExample.Appert :=
  propLogic7 _ _ _ fact4 fact19 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact21 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic5 _ _ _ _ fact20 fact1 fact8 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact22 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic8 _ _ _ _ fact1 fact4 fact8 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact23 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.Appert)))
theorem fact24 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic9 _ _ _ fact10 fact4 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact25 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic10 _ _ _ fact24 fact6 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact26 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact27 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact28 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Appert) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.Appert)))
theorem fact29 : ¬(TopologyByExample.RigidSpace TopologyByExample.Appert) :=
  propLogic8 _ _ _ _ fact1 fact4 fact6 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact30 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Appert) :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.Appert)))
theorem fact31 : T0Space TopologyByExample.Appert :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact32 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic12 _ _ _ _ fact20 fact1 fact8 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact33 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact34 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact35 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact36 : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) :=
  propLogic13 _ _ _ fact34 fact35 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact37 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact38 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact39 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact40 : WeaklyLocallyCompactSpace Circle :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact41 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic14 _ _ _ fact39 fact40 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact42 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact43 : PreconnectedSpace Circle :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact44 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact45 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact46 : ¬(DiscreteTopology Circle) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact47 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact48 : ¬(Countable Circle) :=
  propLogic15 _ _ _ fact46 fact47 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact49 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact50 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact51 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic16 _ _ _ _ fact49 fact38 fact50 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
theorem fact52 : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) :=
  propLogic17 _ _ _ fact51 fact48 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (Circle)))
theorem fact53 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact54 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact55 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact56 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic10 _ _ _ fact55 fact46 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition57 : Nonempty Circle := by
  have h85 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h85
theorem fact58 : ¬(Subsingleton Circle) :=
  have _h86 : Nonempty Circle := condition57
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact59 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic18 _ _ _ fact33 fact58 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact60 : T2Space Circle :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact61 : TopologyByExample.KCSpace Circle :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact62 : LocallyCompactSpace Circle :=
  propLogic19 _ _ _ fact49 fact38 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact63 : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh
theorem fact64 : TopologyByExample.OpenOrbitsSpace Circle :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle)))
theorem fact65 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact66 : RegularSpace Circle :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact67 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact68 : TopologicalSpace.SeparableSpace Circle :=
  propLogic19 _ _ _ fact49 fact38 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact69 : SecondCountableTopology Circle :=
  propLogic9 _ _ _ fact39 fact68 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact70 : T0Space Circle :=
  propLogic19 _ _ _ fact68 fact47 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact71 : T1Space Circle :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact72 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact73 : ¬(TotallySeparatedSpace Circle) :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact74 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
theorem fact75 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h116 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h116
  (by
    let X := ℝ
    let h_uncountable := h116
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact76 : TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_stronglyTwoHomogeneous
theorem fact77 : TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact78 : ¬(TopologyByExample.ClosedRetracts (TopologyByExample.CocountableTopology ℝ)) :=
  have h120 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h120
  (by
    let X := ℝ
    let h_uncountable := h120
    exact (TopologyByExample.CocountableTopology.not_closedRetracts))
theorem fact79 : ¬(TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.CocountableTopology ℝ)) :=
  have h124 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h124
  (by
    let X := ℝ
    let h_uncountable := h124
    exact (TopologyByExample.CoverGames.not_sigma_cocountable))
theorem fact80 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact81 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact82 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact83 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
theorem fact84 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact85 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h134 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h134
  (by
    let X := ℝ
    let h_uncountable := h134
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact86 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact87 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact88 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic13 _ _ _ fact86 fact87 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact89 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ _ fact84 fact88 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact90 : TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_cdh
theorem fact91 : TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact92 : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact91 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact93 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem fact94 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact95 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact96 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact97 : TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_slh
theorem fact98 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact99 : T0Space (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact100 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact101 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact102 : ¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic20 _ _ _ _ fact97 fact99 fact101 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact103 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact104 : TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_compactOpenHomeoGroup
theorem fact105 : Countable (CofiniteTopology ℕ) :=
  have h160 : Countable ℕ := inferInstance
  let : Countable ℕ := h160
  (by
    let X := ℕ
    let h_countable := h160
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact106 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h163 : Countable ℕ := inferInstance
  let : Countable ℕ := h163
  (by
    let X := ℕ
    let h_countable := h163
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact107 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h165 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h165
  (by
    let X := ℕ
    let h_infinite := h165
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition108 : Nonempty (CofiniteTopology ℕ) := by
  have h167 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h167
  have h166 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h167
    exact (inferInstance))
  exact h166
theorem fact109 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h168 : Nonempty (CofiniteTopology ℕ) := condition108
  propLogic21 _ _ _ _ _ _ fact103 fact106 fact98 fact107 fact100 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact110 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic13 _ _ _ fact105 fact109 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact111 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h172 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h172
  (by
    let X := ℕ
    let h_infinite := h172
    exact (inferInstance))
theorem fact112 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact113 : ¬(TopologyByExample.CountableEndomorphisms (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact114 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (CofiniteTopology ℕ)))
theorem fact115 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact116 : TopologyByExample.HasCofiniteTopology (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.HasCofiniteTopology.canonical))
theorem fact117 : TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact118 : TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (CofiniteTopology ℕ)))
theorem fact119 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_hfpp
theorem fact120 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h186 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h186
  (by
    let X := ℕ
    let h_infinite := h186
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact121 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact120 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact122 : TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (CofiniteTopology ℕ)))
theorem fact123 : ¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact115 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact124 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact125 : ¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_torsion
theorem fact126 : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact127 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
theorem fact128 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h198 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h198
  have h199 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h198
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h199
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h198
    let h_infinite := h199
    exact (Infinite.not_finite))
theorem fact129 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic13 _ _ _ fact127 fact128 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition130 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h203 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h203
  have h204 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h203
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h204
  have h202 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h203
    let h_infinite := h204
    exact (inferInstance))
  exact h202
theorem fact131 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  have _h205 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition130
  propLogic1 _ _ fact127 (fun _ ↦ «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact132 : TopologyByExample.BihomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact133 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic13 _ _ _ fact127 fact128 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact134 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact127 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact135 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h214 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h214
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h214
    exact (not_countable))
theorem fact136 : ¬(∀ S : Set (Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic17 _ _ _ fact127 fact135 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h1 := h1))
theorem fact137 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic13 _ _ _ fact127 fact128 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact138 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact137 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact139 : TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact140 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact141 : ¬(Subsingleton TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact142 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic18 _ _ _ fact127 fact141 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact143 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact144 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact145 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact146 : TopologyByExample.OpenOrbitsSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact145 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact147 : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact129 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact148 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact149 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact150 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact151 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact152 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact153 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic22 _ _ _ fact127 fact128 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact154 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact155 : TotallySeparatedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic7 _ _ _ fact154 fact150 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact156 : TotallyDisconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact157 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact158 : TopologyByExample.BihomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact159 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact160 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h262 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h262
  have h263 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h262
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h263
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h262
    let h_infinite := h263
    exact (Infinite.not_finite))
theorem fact161 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact159 fact160 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact162 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact160 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact163 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact159 fact162 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact164 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h270 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h270
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h270
    exact (not_countable))
theorem fact165 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic17 _ _ _ fact159 fact164 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact166 : TopologyByExample.HomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact167 : TopologyByExample.FinitelyManyOrbitsSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact166 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
theorem fact168 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (WithDiscreteTopology ℝ)) :=
  propLogic18 _ _ _ fact159 fact162 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact169 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact170 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact171 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact170 fact164 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact172 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact173 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact174 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact175 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact176 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact177 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ _ fact176 fact173 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact178 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact177 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact179 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
theorem fact180 : TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact181 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_torsion
theorem fact182 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic13 _ _ _ fact180 fact181 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact183 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_biconnected
theorem fact184 : CompactSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem fact185 : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem fact186 : WeaklyLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact187 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic14 _ _ _ fact185 fact186 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact188 : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem fact189 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
theorem fact190 : ¬(Countable TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact191 : TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact192 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic10 _ _ _ fact191 fact190 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact193 : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
theorem fact194 : ¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact195 : ¬(Finite TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact196 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact197 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact198 : ¬(Subsingleton TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact199 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space) :=
  propLogic18 _ _ _ fact179 fact198 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact200 : TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact201 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
theorem fact202 : RegularSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact203 : ¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact204 : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space := inferInstance
theorem fact205 : T2Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact206 : T1Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact207 : T0Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DyadicSolenoid.Space)))
theorem fact208 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
theorem fact209 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_uniquelyHomogeneous
theorem fact210 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact211 : ¬(Finite ℕ) :=
  have h341 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h341
  (by
    let X := ℕ
    let h_infinite := h341
    exact (Infinite.not_finite))
theorem fact212 : ¬(CompactSpace ℕ) :=
  propLogic13 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact213 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic24 _ _ fact212 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact214 : Countable ℕ :=
  have h346 : Countable ℕ := inferInstance
  let : Countable ℕ := h346
  (by
    let X := ℕ
    let h_countable := h346
    exact (inferInstance))
theorem fact215 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic25 _ _ _ _ _ _ _ _ fact210 fact214 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact216 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint ℕ)))
theorem fact217 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact218 : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogic26 _ _ fact217 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact219 : T0Space ℕ :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact220 : T0Space (OnePoint ℕ) :=
  propLogic26 _ _ fact219 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact221 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact222 : T2Space ℕ :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact223 : T1Space ℕ :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact224 : T1Space (OnePoint ℕ) :=
  propLogic26 _ _ fact223 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact225 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact226 : T2Space (OnePoint ℕ) :=
  propLogic27 _ _ _ fact222 fact225 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact227 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact228 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact229 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact230 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact229 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact231 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
theorem fact232 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem fact233 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact234 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact235 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
theorem fact236 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
theorem fact237 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact238 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
theorem fact239 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_stronglyLocallyHomogeneous
theorem fact240 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact241 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic19 _ _ _ fact232 fact228 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact242 : T0Space TopologyByExample.RealProjectivePlane :=
  propLogic19 _ _ _ fact241 fact231 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact243 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact244 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact245 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
theorem fact246 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic4 _ _ fact236 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact247 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact248 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_abelian
theorem fact249 : Finite TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.finite
theorem fact250 : CompactSpace TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact249 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SierpinskiCube)))
theorem fact251 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact249 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.SierpinskiCube)))
theorem fact252 : T0Space TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.t0Space
theorem fact253 : ¬(T1Space TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_t1Space
theorem fact254 : ¬(R0Space TopologyByExample.SierpinskiCube) :=
  propLogic28 _ _ _ fact252 fact253 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
theorem fact255 : ¬(RegularSpace TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SierpinskiCube)))
theorem fact256 : ¬(CompletelyRegularSpace TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ fact255 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SierpinskiCube)))
theorem fact257 : PreconnectedSpace TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.preconnectedSpace
theorem fact258 : Countable TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact249 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.SierpinskiCube)))
theorem fact259 : ¬(Subsingleton TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact248 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
theorem fact260 : ¬(DiscreteTopology TopologyByExample.SierpinskiCube) :=
  propLogic29 _ _ _ fact257 fact259 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
theorem fact261 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic30 _ _ _ fact258 fact260 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SierpinskiCube)) (h2 := h2))
theorem fact262 : TopologyByExample.CountableEndomorphisms TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact249 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.SierpinskiCube)))
theorem fact263 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
theorem fact264 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
theorem fact265 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)))
theorem fact266 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.hfpp
theorem fact267 : ¬(T2Space TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
theorem fact268 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ fact267 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
theorem fact269 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube) :=
  propLogic31 _ _ _ _ fact250 fact252 fact253 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
theorem fact270 : TopologyByExample.ScatteredSpace TopologyByExample.SierpinskiCube :=
  propLogic9 _ _ _ fact249 fact252 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.SierpinskiCube)))
theorem fact271 : SecondCountableTopology TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SierpinskiCube)))
theorem fact272 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact269 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.SierpinskiCube)))
theorem fact273 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)))
theorem fact274 : ¬(TotallySeparatedSpace TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact267 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
theorem fact275 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact276 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact275 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact277 : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic32 _ _ fact276 fact276 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact278 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact279 : SecondCountableTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic32 _ _ fact278 fact278 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact280 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact281 : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact282 : T0Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic32 _ _ fact281 fact281 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact283 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact284 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact283 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact285 : T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic32 _ _ fact284 fact284 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact286 : T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic32 _ _ fact283 fact283 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
