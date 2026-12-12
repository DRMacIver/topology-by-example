/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessCore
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
public import TopologyByExample.Spaces.CWGraphManifoldSticks
public import TopologyByExample.Spaces.CWGraphProducts
public import TopologyByExample.Spaces.CWKleinProducts
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWSuspendedWild
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsStick
public import TopologyByExample.Spaces.CWThetaProductsSurface
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Sphere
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
public import TopologyByExample.Theorems.CWSphereObstruction
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HurewiczCubeSimplex
import TopologyByExample.Theorems.HurewiczSingKan
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KanHomotopyAbelian
import TopologyByExample.Theorems.KanHomotopyGroup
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
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Shared00
open TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
theorem fact0 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact1 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact2 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact3 : TopologyByExample.AdmitsHSpaceStructure Circle :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (Circle)))
theorem fact4 : TopologyByExample.AbelianFundamentalGroupSpace Circle :=
  propLogic1 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (Circle)))
theorem fact5 : ¬(TopologyByExample.TrivialFirstHomologySpace Circle) := TopologyByExample.CWManifolds.circle_not_trivialFirstHomology
theorem fact6 : ¬(TopologyByExample.AcyclicSpace Circle) :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (Circle)))
theorem fact7 : TopologyByExample.AsphericalSpace Circle := TopologyByExample.CWManifolds.circle_aspherical
theorem fact8 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact9 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact10 : PreconnectedSpace Circle :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact11 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact12 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact13 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact14 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact15 : ¬(DiscreteTopology Circle) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact16 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
theorem fact17 : ¬(TopologyByExample.FiniteFundamentalGroupSpace Circle) := TopologyByExample.CWManifolds.circle_not_finiteFundamentalGroup
theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic4 _ _ _ _ fact12 fact9 fact13 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition19 : Nonempty Circle := by
  have h19 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h19
theorem fact20 : ¬(Subsingleton Circle) :=
  have _h20 : Nonempty Circle := condition19
  propLogic5 _ _ fact11 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact21 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic6 _ _ _ fact2 fact20 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact22 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic6 _ _ _ fact2 fact20 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact23 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact24 : LocallyCompactSpace Circle :=
  propLogic7 _ _ _ fact12 fact9 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact25 : ¬(TopologyByExample.RationallyAcyclicSpace Circle) :=
  propLogic8 _ _ fact16 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact26 : ¬(SimplyConnectedSpace Circle) :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (Circle)))
theorem fact27 : TopologyByExample.TorsionFreeFundamentalGroupSpace Circle := TopologyByExample.CWManifolds.circle_torsionFreeFundamentalGroup
theorem fact28 : TopologyByExample.TorsionFreeHomologySpace Circle := TopologyByExample.CWManifolds.circle_torsionFreeHomology
theorem fact29 : SimplyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.CWManifolds.sphere_simplyConnected
theorem fact30 : TopologyByExample.AbelianFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition31 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h37 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h37
theorem fact32 : TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.EuclSphere 2) :=
  have _h36 : Nonempty Circle := condition19
  have _h38 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition31
  propLogic9 _ _ _ fact4 fact30 («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact33 : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.EuclSphere 2) := TopologyByExample.CircleSphereStick.eulerProduct
theorem fact34 : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  propLogic8 _ _ fact33 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (Circle × TopologyByExample.EuclSphere 2)))
theorem fact35 : ¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (Circle × TopologyByExample.EuclSphere 2)))
theorem fact36 : ¬(TopologyByExample.AsphericalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.CWManifolds.sphere_not_aspherical
theorem fact37 : ¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  have _h45 : Nonempty Circle := condition19
  have _h46 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition31
  propLogic10 _ _ _ fact36 («conditional_rule.product-aspherical» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact38 : CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.compactSpace
theorem fact39 : CompactSpace (Circle × TopologyByExample.EuclSphere 2) :=
  propLogic11 _ _ _ fact9 fact38 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact40 : TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.pathPreconnectedSpace
theorem fact41 : PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact42 : PreconnectedSpace (Circle × TopologyByExample.EuclSphere 2) :=
  propLogic11 _ _ _ fact10 fact41 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact43 : ¬(ContractibleSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  propLogic12 _ _ _ fact11 («conditional_rule.product-contractible» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact44 : TopologyByExample.CWComplexSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
theorem fact45 : TopologyByExample.CWComplexSpace (Circle × TopologyByExample.EuclSphere 2) :=
  propLogic13 _ _ _ _ _ fact12 fact44 fact24 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact46 : ¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
theorem fact47 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  have _h59 : Nonempty Circle := condition19
  have _h60 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition31
  propLogic14 _ _ _ fact46 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact48 : ¬(DiscreteTopology (Circle × TopologyByExample.EuclSphere 2)) :=
  have _h63 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition31
  propLogic15 _ _ fact15 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact49 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  have _h66 : Nonempty Circle := condition19
  have _h67 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition31
  propLogic12 _ _ _ fact17 («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact50 : TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
theorem fact51 : TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact52 : TopologyByExample.FinitelyManyOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact53 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.EuclSphere 2) :=
  propLogic11 _ _ _ fact18 fact52 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact54 : ¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.EuclSphere 2)) :=
  propLogic16 _ _ _ fact21 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact55 : ¬(TopologyByExample.AdmitsHSpaceStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.CWComplexes.sphere_not_hSpace
theorem fact56 : ¬(TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.EuclSphere 2)) :=
  propLogic10 _ _ _ fact55 («conditional_rule.product-h-space» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact57 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.EuclSphere 2)) :=
  have _h80 : Nonempty Circle := condition19
  have _h81 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition31
  propLogic16 _ _ _ fact22 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact58 : ¬(SimplyConnectedSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  propLogic12 _ _ _ fact26 («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact59 : ¬(Subsingleton (Circle × TopologyByExample.EuclSphere 2)) :=
  propLogic5 _ _ fact48 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Circle × TopologyByExample.EuclSphere 2)))
theorem fact60 : TopologyByExample.TorsionFreeFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact61 : TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.EuclSphere 2) :=
  have _h90 : Nonempty Circle := condition19
  have _h91 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition31
  propLogic9 _ _ _ fact27 fact60 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact62 : TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.EuclSphere 2) := TopologyByExample.CircleSphereStick.torsionFreeProduct
theorem fact63 : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.EuclSphere 2)) :=
  propLogic17 _ _ _ _ _ _ fact45 fact42 fact32 fact59 fact58 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (Circle × TopologyByExample.EuclSphere 2)) (h5 := h5))
theorem fact64 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_abelianFundamentalGroupSpace
theorem fact65 : CompactSpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.compactSpace
theorem fact66 : TopologyByExample.PathPreconnectedSpace TopologyByExample.FigureEight := inferInstance
theorem fact67 : PreconnectedSpace TopologyByExample.FigureEight :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FigureEight)))
theorem fact68 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_rationallyAcyclicSpace
theorem fact69 : ¬(ContractibleSpace TopologyByExample.FigureEight) :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.FigureEight)))
theorem fact70 : TopologyByExample.CWComplexSpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.cwComplexSpace
theorem fact71 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_finiteFundamentalGroupSpace
theorem fact72 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.finitelyManyOrbitsSpace
theorem fact73 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_fixedPointProperty
theorem fact74 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.FigureEight) :=
  propLogic18 _ _ _ fact66 fact64 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.FigureEight)))
theorem fact75 : ¬(SimplyConnectedSpace TopologyByExample.FigureEight) :=
  propLogic5 _ _ fact64 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.FigureEight)))
theorem fact76 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.torsionFreeFundamentalGroupSpace
theorem fact77 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact78 : SimplyConnectedSpace unitInterval :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (unitInterval)))
theorem fact79 : TopologyByExample.AbelianFundamentalGroupSpace unitInterval :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (unitInterval)))
theorem fact80 : TopologyByExample.AcyclicSpace unitInterval :=
  propLogic3 _ _ fact77 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (unitInterval)))
theorem fact81 : TopologyByExample.AsphericalSpace unitInterval :=
  propLogic3 _ _ fact77 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (unitInterval)))
theorem fact82 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact83 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact84 : PreconnectedSpace unitInterval :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact85 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact86 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact87 : TopologyByExample.RationallyAcyclicSpace unitInterval :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (unitInterval)))
theorem fact88 : ¬(TopologyByExample.EulerCharacteristicZeroSpace unitInterval) :=
  propLogic19 _ _ fact87 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (unitInterval)))
theorem fact89 : TopologyByExample.FiniteFundamentalGroupSpace unitInterval :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (unitInterval)))
theorem fact90 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem fact91 : TopologyByExample.AdmitsHSpaceStructure unitInterval := TopologyByExample.CWManifolds.unitInterval_admitsHSpaceStructure
theorem fact92 : TopologyByExample.TorsionFreeFundamentalGroupSpace unitInterval :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (unitInterval)))
theorem fact93 : TopologyByExample.TorsionFreeHomologySpace unitInterval :=
  propLogic4 _ _ _ _ fact85 fact82 fact86 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (unitInterval)))
theorem fact94 : TopologyByExample.TrivialFirstHomologySpace unitInterval :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (unitInterval)))
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Shared00
