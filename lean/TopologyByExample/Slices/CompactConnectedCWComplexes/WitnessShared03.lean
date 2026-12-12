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
public import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.CWKleinHomology
public import TopologyByExample.Spaces.CWKleinMotion
public import TopologyByExample.Spaces.CWKleinProducts
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWSuspendedWild
public import TopologyByExample.Spaces.CWTheta
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsStick
public import TopologyByExample.Spaces.CWThetaProductsSurface
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.Sphere
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWRP2Antipodal
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Shared03
open TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
theorem fact0 : TopologyByExample.CWComplexSpace TopologyByExample.KleinBottle := TopologyByExample.KleinBottle.cwComplexSpace
theorem fact1 : CompactSpace TopologyByExample.KleinBottle := TopologyByExample.KleinBottle.compact
theorem fact2 : PreconnectedSpace TopologyByExample.KleinBottle := TopologyByExample.KleinBottle.connected
theorem fact3 : TopologyByExample.AsphericalSpace TopologyByExample.KleinBottle := TopologyByExample.KleinBottle.aspherical
theorem fact4 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinBottle) := TopologyByExample.KleinBottle.not_torsionFreeHomology
theorem fact5 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinBottle) :=
  propLogic24 _ _ _ _ _ _ fact0 fact1 fact2 fact3 fact4 (fun _ _ _ _ _ ↦ «conditional_rule.cw-abelian-aspherical-implies-torsion-free-homology» (X := (TopologyByExample.KleinBottle)))
theorem fact6 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.KleinBottle) :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.KleinBottle)))
theorem fact7 : ¬(ContractibleSpace TopologyByExample.KleinBottle) :=
  propLogic5 _ _ fact6 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.KleinBottle)))
theorem fact8 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.KleinBottle) :=
  propLogic25 _ _ _ _ fact0 fact1 fact4 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.KleinBottle)))
theorem fact9 : ¬(Subsingleton TopologyByExample.KleinBottle) :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (TopologyByExample.KleinBottle)))
theorem fact10 : ¬(DiscreteTopology TopologyByExample.KleinBottle) :=
  propLogic26 _ _ _ fact2 fact9 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KleinBottle)))
theorem fact11 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinBottle := TopologyByExample.KleinBottle.euler
theorem fact12 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KleinBottle :=
  propLogic7 _ _ _ fact0 fact2 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.KleinBottle)))
theorem fact13 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinBottle :=
  propLogic27 _ _ _ _ _ fact0 fact1 fact2 fact3 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-aspherical-implies-torsion-free-pi1» (X := (TopologyByExample.KleinBottle)))
theorem fact14 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinBottle) := TopologyByExample.KleinBottle.not_trivialFirstHomology
theorem fact15 : ¬(SimplyConnectedSpace TopologyByExample.KleinBottle) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.KleinBottle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition16 : Nonempty TopologyByExample.KleinBottle := by
  have h20 : Nonempty TopologyByExample.KleinBottle := TopologyByExample.KleinBottle.nonempty
  exact h20
theorem fact17 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.KleinBottle) :=
  have _h21 : Nonempty TopologyByExample.KleinBottle := condition16
  propLogic23 _ _ _ _ fact12 fact13 fact15 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.KleinBottle)))
theorem fact18 : TopologyByExample.HomogeneousSpace TopologyByExample.KleinBottle := TopologyByExample.KleinBottle.homogeneous
theorem fact19 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinBottle :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.KleinBottle)))
theorem fact20 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinBottle) := TopologyByExample.KleinBottle.not_hfpp
theorem fact21 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinBottle) :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.KleinBottle)))
theorem fact22 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.KleinBottle) :=
  propLogic18 _ _ _ fact12 fact5 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.KleinBottle)))
theorem fact23 : LocallyCompactSpace TopologyByExample.KleinBottle :=
  propLogic7 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.KleinBottle)))
theorem fact24 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.KleinBottle) :=
  propLogic8 _ _ fact11 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.KleinBottle)))
theorem fact25 : SimplyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.CWManifolds.sphere_simplyConnected
theorem fact26 : TopologyByExample.AbelianFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact27 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_abelianFundamentalGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition28 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h36 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition29 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h38 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h38
theorem fact30 : TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  have _h37 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition28
  have _h39 : Nonempty TopologyByExample.RealProjectivePlane := condition29
  propLogic9 _ _ _ fact26 fact27 («conditional_rule.product-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact31 : TopologyByExample.CWComplexSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
theorem fact32 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem fact33 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact34 : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic7 _ _ _ fact32 fact33 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact35 : TopologyByExample.CWComplexSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  propLogic28 _ _ _ _ _ fact31 fact32 fact34 («conditional_rule.product-cw-complex-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact36 : CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.compactSpace
theorem fact37 : CompactSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  propLogic11 _ _ _ fact36 fact33 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact38 : ¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
theorem fact39 : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  propLogic16 _ _ _ fact38 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact40 : ¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  propLogic29 _ _ _ _ fact35 fact37 fact39 (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)))
theorem fact41 : ¬(TopologyByExample.AcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)))
theorem fact42 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical
theorem fact43 : ¬(TopologyByExample.AsphericalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h54 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition28
  have _h55 : Nonempty TopologyByExample.RealProjectivePlane := condition29
  propLogic10 _ _ _ fact42 («conditional_rule.product-aspherical» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact44 : TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.pathPreconnectedSpace
theorem fact45 : PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact46 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact47 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact48 : PreconnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  propLogic11 _ _ _ fact45 fact47 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact49 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
theorem fact50 : ¬(ContractibleSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  propLogic10 _ _ _ fact49 («conditional_rule.product-contractible» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact51 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
theorem fact52 : ¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h66 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition28
  have _h67 : Nonempty TopologyByExample.RealProjectivePlane := condition29
  propLogic14 _ _ _ fact51 («conditional_rule.product-dim-at-most-one-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact53 : ¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
theorem fact54 : ¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact55 : ¬(DiscreteTopology (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h72 : Nonempty TopologyByExample.RealProjectivePlane := condition29
  propLogic15 _ _ fact54 («conditional_rule.product-discrete-first-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact56 : ¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) := TopologyByExample.SphereManifolds.RealProjectivePlane.eulerProduct
theorem fact57 : TopologyByExample.FiniteFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact58 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_finiteFundamentalGroup
theorem fact59 : TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  have _h77 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition28
  have _h78 : Nonempty TopologyByExample.RealProjectivePlane := condition29
  propLogic9 _ _ _ fact57 fact58 («conditional_rule.product-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact60 : TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
theorem fact61 : TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact62 : TopologyByExample.FinitelyManyOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact63 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact64 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact65 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact66 : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  propLogic11 _ _ _ fact62 fact65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact67 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane) := TopologyByExample.CWComplexes.realProjectivePlane_not_hSpace
theorem fact68 : ¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  propLogic10 _ _ _ fact67 («conditional_rule.product-h-space» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact69 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.HomeoGroups.sphere_not_hfpp
theorem fact70 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h93 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition28
  have _h94 : Nonempty TopologyByExample.RealProjectivePlane := condition29
  propLogic16 _ _ _ fact69 («conditional_rule.product-hfpp-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact71 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup
theorem fact72 : ¬(SimplyConnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact73 : ¬(SimplyConnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  propLogic10 _ _ _ fact72 («conditional_rule.product-simply-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact74 : ¬(Subsingleton (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  propLogic5 _ _ fact55 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)))
theorem fact75 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h103 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition28
  have _h104 : Nonempty TopologyByExample.RealProjectivePlane := condition29
  propLogic10 _ _ _ fact71 («conditional_rule.product-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact76 : ¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  propLogic21 _ _ _ _ _ _ fact35 fact48 fact30 fact74 fact75 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (h5 := h5))
theorem fact77 : ¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  propLogic17 _ _ _ _ _ _ fact35 fact48 fact30 fact74 fact73 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (h5 := h5))
theorem fact78 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThetaGraph) := TopologyByExample.ThetaGraph.not_abelianFundamentalGroupSpace
theorem fact79 : TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.cwComplexSpace
theorem fact80 : CompactSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.compactSpace
theorem fact81 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThetaGraph) := TopologyByExample.ThetaGraph.not_homeomorphismFixedPointProperty
theorem fact82 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ThetaGraph) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ThetaGraph)))
theorem fact83 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.ThetaGraph) :=
  propLogic29 _ _ _ _ fact79 fact80 fact82 (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.ThetaGraph)))
theorem fact84 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.ThetaGraph) :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.ThetaGraph)))
theorem fact85 : PreconnectedSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.preconnectedSpace
theorem fact86 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.dimAtMostOneSpace
theorem fact87 : TopologyByExample.AsphericalSpace TopologyByExample.ThetaGraph :=
  propLogic30 _ _ _ _ _ fact79 fact85 fact80 fact86 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.ThetaGraph)))
theorem fact88 : ¬(SimplyConnectedSpace TopologyByExample.ThetaGraph) :=
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph)))
theorem fact89 : ¬(ContractibleSpace TopologyByExample.ThetaGraph) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.ThetaGraph)))
theorem fact90 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThetaGraph) :=
  propLogic31 _ _ _ _ _ _ fact79 fact85 fact80 fact86 fact78 (fun _ _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-euler-zero-implies-abelian-pi1» (X := (TopologyByExample.ThetaGraph)))
theorem fact91 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ThetaGraph :=
  propLogic7 _ _ _ fact79 fact85 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.ThetaGraph)))
theorem fact92 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThetaGraph :=
  propLogic22 _ _ _ _ _ fact79 fact85 fact80 fact86 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-torsion-free-pi1» (X := (TopologyByExample.ThetaGraph)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition93 : Nonempty TopologyByExample.ThetaGraph := by
  have h129 : Nonempty TopologyByExample.ThetaGraph := inferInstance
  exact h129
theorem fact94 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.ThetaGraph) :=
  have _h130 : Nonempty TopologyByExample.ThetaGraph := condition93
  propLogic23 _ _ _ _ fact91 fact92 fact88 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.ThetaGraph)))
theorem fact95 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThetaGraph :=
  propLogic4 _ _ _ _ fact79 fact80 fact86 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.ThetaGraph)))
theorem fact96 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThetaGraph) :=
  propLogic18 _ _ _ fact91 fact78 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph)))
theorem fact97 : LocallyCompactSpace TopologyByExample.ThetaGraph :=
  propLogic7 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.ThetaGraph)))
theorem fact98 : ¬(Subsingleton TopologyByExample.ThetaGraph) :=
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph)))
theorem fact99 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThetaGraph :=
  propLogic4 _ _ _ _ fact79 fact80 fact86 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.ThetaGraph)))
theorem fact100 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.ThetaGraph) :=
  propLogic32 _ _ _ _ _ _ _ fact79 fact85 fact80 fact86 fact98 fact89 (fun _ _ _ _ _ h6 ↦ «conditional_rule.cw-compact-connected-dim1-trivial-h1-implies-contractible» (X := (TopologyByExample.ThetaGraph)) (h6 := h6))
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Shared03
