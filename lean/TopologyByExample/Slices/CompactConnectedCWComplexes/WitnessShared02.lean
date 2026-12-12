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
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWGraphManifoldSticks
public import TopologyByExample.Spaces.CWGraphProducts
public import TopologyByExample.Spaces.CWKleinProducts
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWSuspendedWild
public import TopologyByExample.Spaces.CWTheta
public import TopologyByExample.Spaces.CWThetaProducts
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsStick
public import TopologyByExample.Spaces.CWThetaProductsSurface
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RealProjectivePlane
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
public import TopologyByExample.Theorems.CWRP2Antipodal
public import TopologyByExample.Theorems.CWSphereObstruction
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Shared02
open TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
theorem fact0 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact1 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact2 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact3 : TopologyByExample.AdmitsHSpaceStructure Circle :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (Circle)))
theorem fact4 : TopologyByExample.AbelianFundamentalGroupSpace Circle :=
  propLogic1 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (Circle)))
theorem fact5 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_abelianFundamentalGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition6 : Nonempty Circle := by
  have h8 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition7 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h10 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h10
theorem fact8 : TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.RealProjectivePlane) :=
  have _h9 : Nonempty Circle := condition6
  have _h11 : Nonempty TopologyByExample.RealProjectivePlane := condition7
  propLogic9 _ _ _ fact4 fact5 («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact9 : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.RealProjectivePlane) := TopologyByExample.CircleRP2Stick.eulerProduct
theorem fact10 : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  propLogic8 _ _ fact9 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (Circle × TopologyByExample.RealProjectivePlane)))
theorem fact11 : ¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (Circle × TopologyByExample.RealProjectivePlane)))
theorem fact12 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical
theorem fact13 : ¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h18 : Nonempty Circle := condition6
  have _h19 : Nonempty TopologyByExample.RealProjectivePlane := condition7
  propLogic10 _ _ _ fact12 («conditional_rule.product-aspherical» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact14 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact15 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact16 : CompactSpace (Circle × TopologyByExample.RealProjectivePlane) :=
  propLogic11 _ _ _ fact14 fact15 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact17 : PreconnectedSpace Circle :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact18 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact19 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact20 : PreconnectedSpace (Circle × TopologyByExample.RealProjectivePlane) :=
  propLogic11 _ _ _ fact17 fact19 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact21 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact22 : ¬(ContractibleSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  propLogic12 _ _ _ fact21 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact23 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact24 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem fact25 : LocallyCompactSpace Circle :=
  propLogic7 _ _ _ fact23 fact14 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact26 : TopologyByExample.CWComplexSpace (Circle × TopologyByExample.RealProjectivePlane) :=
  propLogic13 _ _ _ _ _ fact23 fact24 fact25 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact27 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
theorem fact28 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h36 : Nonempty Circle := condition6
  have _h37 : Nonempty TopologyByExample.RealProjectivePlane := condition7
  propLogic14 _ _ _ fact27 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact29 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact30 : ¬(DiscreteTopology Circle) :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact31 : ¬(DiscreteTopology (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h42 : Nonempty TopologyByExample.RealProjectivePlane := condition7
  propLogic15 _ _ fact30 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact32 : ¬(TopologyByExample.FiniteFundamentalGroupSpace Circle) := TopologyByExample.CWManifolds.circle_not_finiteFundamentalGroup
theorem fact33 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h45 : Nonempty Circle := condition6
  have _h46 : Nonempty TopologyByExample.RealProjectivePlane := condition7
  propLogic12 _ _ _ fact32 («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact34 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact35 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic4 _ _ _ _ fact23 fact14 fact34 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
theorem fact36 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact37 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact38 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact39 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.RealProjectivePlane) :=
  propLogic11 _ _ _ fact35 fact38 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact40 : ¬(Subsingleton Circle) :=
  have _h59 : Nonempty Circle := condition6
  propLogic5 _ _ fact21 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact41 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic6 _ _ _ fact2 fact40 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact42 : ¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.RealProjectivePlane)) :=
  propLogic16 _ _ _ fact41 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact43 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane) := TopologyByExample.CWComplexes.realProjectivePlane_not_hSpace
theorem fact44 : ¬(TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.RealProjectivePlane)) :=
  propLogic10 _ _ _ fact43 («conditional_rule.product-h-space» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact45 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic6 _ _ _ fact2 fact40 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact46 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h68 : Nonempty Circle := condition6
  have _h69 : Nonempty TopologyByExample.RealProjectivePlane := condition7
  propLogic16 _ _ _ fact45 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact47 : ¬(SimplyConnectedSpace Circle) :=
  propLogic5 _ _ fact32 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (Circle)))
theorem fact48 : ¬(SimplyConnectedSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  propLogic12 _ _ _ fact47 («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact49 : ¬(Subsingleton (Circle × TopologyByExample.RealProjectivePlane)) :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Circle × TopologyByExample.RealProjectivePlane)))
theorem fact50 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup
theorem fact51 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h78 : Nonempty Circle := condition6
  have _h79 : Nonempty TopologyByExample.RealProjectivePlane := condition7
  propLogic10 _ _ _ fact50 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
theorem fact52 : ¬(TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  propLogic21 _ _ _ _ _ _ fact26 fact20 fact8 fact49 fact51 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (Circle × TopologyByExample.RealProjectivePlane)) (h5 := h5))
theorem fact53 : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  propLogic17 _ _ _ _ _ _ fact26 fact20 fact8 fact49 fact48 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (Circle × TopologyByExample.RealProjectivePlane)) (h5 := h5))
theorem fact54 : SimplyConnectedSpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_simplyConnected
theorem fact55 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThreeSphere :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.ThreeSphere)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition56 : Nonempty TopologyByExample.ThreeSphere := by
  have h89 : Nonempty TopologyByExample.ThreeSphere := inferInstance
  exact h89
theorem fact57 : TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.ThreeSphere) :=
  have _h88 : Nonempty Circle := condition6
  have _h90 : Nonempty TopologyByExample.ThreeSphere := condition56
  propLogic9 _ _ _ fact4 fact55 («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact58 : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.ThreeSphere)) := TopologyByExample.circleCrossThreeSphere_not_rationallyAcyclic
theorem fact59 : ¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.ThreeSphere)) :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (Circle × TopologyByExample.ThreeSphere)))
theorem fact60 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.ThreeSphere) := TopologyByExample.CWManifolds.threeSphere_not_aspherical
theorem fact61 : ¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.ThreeSphere)) :=
  have _h95 : Nonempty Circle := condition6
  have _h96 : Nonempty TopologyByExample.ThreeSphere := condition56
  propLogic10 _ _ _ fact60 («conditional_rule.product-aspherical» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact62 : CompactSpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_compactSpace
theorem fact63 : CompactSpace (Circle × TopologyByExample.ThreeSphere) :=
  propLogic11 _ _ _ fact14 fact62 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact64 : PreconnectedSpace TopologyByExample.ThreeSphere :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.simply-connected-implies-connected» (X := (TopologyByExample.ThreeSphere)))
theorem fact65 : PreconnectedSpace (Circle × TopologyByExample.ThreeSphere) :=
  propLogic11 _ _ _ fact17 fact64 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact66 : ¬(ContractibleSpace (Circle × TopologyByExample.ThreeSphere)) :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (Circle × TopologyByExample.ThreeSphere)))
theorem fact67 : TopologyByExample.CWComplexSpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_cwComplexSpace
theorem fact68 : TopologyByExample.CWComplexSpace (Circle × TopologyByExample.ThreeSphere) :=
  propLogic13 _ _ _ _ _ fact23 fact67 fact25 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact69 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ThreeSphere) := TopologyByExample.CWManifolds.threeSphere_not_dimAtMostOne
theorem fact70 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.ThreeSphere)) :=
  have _h109 : Nonempty Circle := condition6
  have _h110 : Nonempty TopologyByExample.ThreeSphere := condition56
  propLogic14 _ _ _ fact69 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact71 : ¬(DiscreteTopology (Circle × TopologyByExample.ThreeSphere)) :=
  have _h113 : Nonempty TopologyByExample.ThreeSphere := condition56
  propLogic15 _ _ fact30 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact72 : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.ThreeSphere) := TopologyByExample.circleCrossThreeSphere_eulerCharacteristicZero
theorem fact73 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.ThreeSphere)) :=
  have _h116 : Nonempty Circle := condition6
  have _h117 : Nonempty TopologyByExample.ThreeSphere := condition56
  propLogic12 _ _ _ fact32 («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact74 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_stronglyLocallyHomogeneous
theorem fact75 : TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreeSphere :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ThreeSphere)))
theorem fact76 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreeSphere :=
  propLogic20 _ _ _ fact75 fact62 (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (TopologyByExample.ThreeSphere)))
theorem fact77 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.ThreeSphere) :=
  propLogic11 _ _ _ fact35 fact76 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact78 : ¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.ThreeSphere)) :=
  propLogic16 _ _ _ fact41 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact79 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_admitsTopologicalGroupStructure
theorem fact80 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThreeSphere :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.ThreeSphere)))
theorem fact81 : TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.ThreeSphere) :=
  propLogic9 _ _ _ fact3 fact80 («conditional_rule.product-h-space» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact82 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.ThreeSphere)) :=
  have _h132 : Nonempty Circle := condition6
  have _h133 : Nonempty TopologyByExample.ThreeSphere := condition56
  propLogic16 _ _ _ fact45 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact83 : ¬(SimplyConnectedSpace (Circle × TopologyByExample.ThreeSphere)) :=
  propLogic12 _ _ _ fact47 («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact84 : ¬(Subsingleton (Circle × TopologyByExample.ThreeSphere)) :=
  propLogic5 _ _ fact71 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Circle × TopologyByExample.ThreeSphere)))
theorem fact85 : TopologyByExample.TorsionFreeFundamentalGroupSpace Circle := TopologyByExample.CWManifolds.circle_torsionFreeFundamentalGroup
theorem fact86 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThreeSphere :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.ThreeSphere)))
theorem fact87 : TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.ThreeSphere) :=
  have _h142 : Nonempty Circle := condition6
  have _h143 : Nonempty TopologyByExample.ThreeSphere := condition56
  propLogic9 _ _ _ fact85 fact86 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
theorem fact88 : TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.ThreeSphere) := TopologyByExample.circleCrossThreeSphere_torsionFreeHomology
theorem fact89 : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.ThreeSphere)) :=
  propLogic17 _ _ _ _ _ _ fact68 fact65 fact57 fact84 fact83 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (Circle × TopologyByExample.ThreeSphere)) (h5 := h5))
theorem fact90 : SimplyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.CWManifolds.sphere_simplyConnected
theorem fact91 : TopologyByExample.AbelianFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic3 _ _ fact90 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact92 : ¬(TopologyByExample.RationallyAcyclicSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.CWManifolds.sphere_not_rationallyAcyclic
theorem fact93 : ¬(TopologyByExample.AcyclicSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact94 : ¬(TopologyByExample.AsphericalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.CWManifolds.sphere_not_aspherical
theorem fact95 : TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
theorem fact96 : CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.compactSpace
theorem fact97 : TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.pathPreconnectedSpace
theorem fact98 : PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact99 : ¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.PolishSpaces.sphere_not_contractible
theorem fact100 : TopologyByExample.CWComplexSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
theorem fact101 : ¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
theorem fact102 : ¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
theorem fact103 : ¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact104 : ¬(TopologyByExample.EulerCharacteristicZeroSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.CWManifolds.sphere_not_eulerCharacteristicZero
theorem fact105 : TopologyByExample.FiniteFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic3 _ _ fact90 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact106 : TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact107 : TopologyByExample.FinitelyManyOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact108 : ¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
theorem fact109 : ¬(TopologyByExample.AdmitsHSpaceStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.CWComplexes.sphere_not_hSpace
theorem fact110 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.HomeoGroups.sphere_not_hfpp
theorem fact111 : LocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic7 _ _ _ fact100 fact96 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact112 : TopologyByExample.TorsionFreeFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact113 : TopologyByExample.TorsionFreeHomologySpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.CWManifolds.sphere_torsionFreeHomology
theorem fact114 : TopologyByExample.TrivialFirstHomologySpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact115 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThetaGraph) := TopologyByExample.ThetaGraph.not_abelianFundamentalGroupSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition116 : Nonempty TopologyByExample.ThetaGraph := by
  have h168 : Nonempty TopologyByExample.ThetaGraph := inferInstance
  exact h168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition117 : Nonempty unitInterval := by
  have h170 : Nonempty unitInterval := inferInstance
  exact h170
theorem fact118 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.ThetaGraph × unitInterval)) :=
  have _h169 : Nonempty TopologyByExample.ThetaGraph := condition116
  have _h171 : Nonempty unitInterval := condition117
  propLogic12 _ _ _ fact115 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem fact119 : CompactSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.compactSpace
theorem fact120 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact121 : CompactSpace (TopologyByExample.ThetaGraph × unitInterval) :=
  propLogic11 _ _ _ fact119 fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem fact122 : PreconnectedSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.preconnectedSpace
theorem fact123 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact124 : PreconnectedSpace unitInterval :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact125 : PreconnectedSpace (TopologyByExample.ThetaGraph × unitInterval) :=
  propLogic11 _ _ _ fact122 fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem fact126 : TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.cwComplexSpace
theorem fact127 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact128 : LocallyCompactSpace TopologyByExample.ThetaGraph :=
  propLogic7 _ _ _ fact126 fact119 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.ThetaGraph)))
theorem fact129 : TopologyByExample.CWComplexSpace (TopologyByExample.ThetaGraph × unitInterval) :=
  propLogic13 _ _ _ _ _ fact126 fact127 fact128 («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem fact130 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ThetaGraph :=
  propLogic7 _ _ _ fact126 fact122 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.ThetaGraph)))
theorem fact131 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.dimAtMostOneSpace
theorem fact132 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThetaGraph :=
  propLogic22 _ _ _ _ _ fact126 fact122 fact119 fact131 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-torsion-free-pi1» (X := (TopologyByExample.ThetaGraph)))
theorem fact133 : ¬(SimplyConnectedSpace TopologyByExample.ThetaGraph) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph)))
theorem fact134 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.ThetaGraph) :=
  have _h191 : Nonempty TopologyByExample.ThetaGraph := condition116
  propLogic23 _ _ _ _ fact130 fact132 fact133 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.ThetaGraph)))
theorem fact135 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.ThetaGraph × unitInterval)) :=
  have _h193 : Nonempty TopologyByExample.ThetaGraph := condition116
  have _h194 : Nonempty unitInterval := condition117
  propLogic12 _ _ _ fact134 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem fact136 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThetaGraph :=
  propLogic4 _ _ _ _ fact126 fact119 fact131 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.ThetaGraph)))
theorem fact137 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem fact138 : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ThetaGraph × unitInterval) :=
  propLogic11 _ _ _ fact136 fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem fact139 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThetaGraph) := TopologyByExample.ThetaGraph.not_homeomorphismFixedPointProperty
theorem fact140 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ThetaGraph) :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ThetaGraph)))
theorem fact141 : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.ThetaGraph × unitInterval)) :=
  propLogic16 _ _ _ fact140 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem fact142 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ThetaGraph × unitInterval)) :=
  have _h205 : Nonempty TopologyByExample.ThetaGraph := condition116
  have _h206 : Nonempty unitInterval := condition117
  propLogic16 _ _ _ fact139 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Shared02
