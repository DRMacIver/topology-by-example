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
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Shared01
open TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
theorem fact0 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact1 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact2 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact3 : TopologyByExample.AdmitsHSpaceStructure Circle :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (Circle)))
theorem fact4 : TopologyByExample.AbelianFundamentalGroupSpace Circle :=
  propLogic1 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (Circle)))
theorem fact5 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (Or.inr TopologyByExample.CWManifolds.realProjectiveThreeSpace_pathConnectedSpace)
theorem fact6 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_admitsTopologicalGroupStructure
theorem fact7 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectiveThreeSpace :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact8 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic1 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.RealProjectiveThreeSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition9 : Nonempty Circle := by
  have h12 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition10 : Nonempty TopologyByExample.RealProjectiveThreeSpace := by
  have h14 : Nonempty TopologyByExample.RealProjectiveThreeSpace := inferInstance
  exact h14
theorem fact11 : TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  have _h13 : Nonempty Circle := condition9
  have _h15 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition10
  propLogic9 _ _ _ fact4 fact8 («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact12 : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) := TopologyByExample.circleCrossRP3_not_rationallyAcyclic
theorem fact13 : ¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
theorem fact14 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_aspherical
theorem fact15 : ¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h20 : Nonempty Circle := condition9
  have _h21 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition10
  propLogic10 _ _ _ fact14 («conditional_rule.product-aspherical» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact16 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact17 : CompactSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_compactSpace
theorem fact18 : CompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic11 _ _ _ fact16 fact17 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact19 : PreconnectedSpace Circle :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact20 : PreconnectedSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact21 : PreconnectedSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic11 _ _ _ fact19 fact20 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact22 : ¬(ContractibleSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
theorem fact23 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact24 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_cwComplexSpace
theorem fact25 : LocallyCompactSpace Circle :=
  propLogic7 _ _ _ fact23 fact16 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact26 : TopologyByExample.CWComplexSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic13 _ _ _ _ _ fact23 fact24 fact25 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact27 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_dimAtMostOne
theorem fact28 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h38 : Nonempty Circle := condition9
  have _h39 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition10
  propLogic14 _ _ _ fact27 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact29 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact30 : ¬(DiscreteTopology Circle) :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact31 : ¬(DiscreteTopology (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h44 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition10
  propLogic15 _ _ fact30 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact32 : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.circleCrossRP3_eulerCharacteristicZero
theorem fact33 : ¬(TopologyByExample.FiniteFundamentalGroupSpace Circle) := TopologyByExample.CWManifolds.circle_not_finiteFundamentalGroup
theorem fact34 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h47 : Nonempty Circle := condition9
  have _h48 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition10
  propLogic12 _ _ _ fact33 («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact35 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact36 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic4 _ _ _ _ fact23 fact16 fact35 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
theorem fact37 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_stronglyLocallyHomogeneous
theorem fact38 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact39 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic20 _ _ _ fact38 fact17 (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact40 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic11 _ _ _ fact36 fact39 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact41 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact42 : ¬(Subsingleton Circle) :=
  have _h61 : Nonempty Circle := condition9
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact43 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic6 _ _ _ fact2 fact42 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact44 : ¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogic16 _ _ _ fact43 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact45 : TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic9 _ _ _ fact3 fact7 («conditional_rule.product-h-space» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact46 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic6 _ _ _ fact2 fact42 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact47 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h70 : Nonempty Circle := condition9
  have _h71 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition10
  propLogic16 _ _ _ fact46 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact48 : ¬(SimplyConnectedSpace Circle) :=
  propLogic5 _ _ fact33 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (Circle)))
theorem fact49 : ¬(SimplyConnectedSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogic12 _ _ _ fact48 («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact50 : ¬(Subsingleton (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
theorem fact51 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
theorem fact52 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h80 : Nonempty Circle := condition9
  have _h81 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition10
  propLogic10 _ _ _ fact51 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact53 : ¬(TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogic21 _ _ _ _ _ _ fact26 fact21 fact11 fact50 fact52 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (h5 := h5))
theorem fact54 : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogic17 _ _ _ _ _ _ fact26 fact21 fact11 fact50 fact49 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (h5 := h5))
theorem fact55 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_abelianFundamentalGroup
theorem fact56 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical
theorem fact57 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact58 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact59 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact60 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact61 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
theorem fact62 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem fact63 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
theorem fact64 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_finiteFundamentalGroup
theorem fact65 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact66 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact67 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane) := TopologyByExample.CWComplexes.realProjectivePlane_not_hSpace
theorem fact68 : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic7 _ _ _ fact62 fact58 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact69 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup
theorem fact70 : ¬(SimplyConnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact71 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_torsionFreeHomology
theorem fact72 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact73 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact74 : ¬(ContractibleSpace TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact75 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_eulerCharacteristicZero
theorem fact76 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_finiteFundamentalGroup
theorem fact77 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_homeomorphismFixedPointProperty
theorem fact78 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact79 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact80 : LocallyCompactSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic7 _ _ _ fact24 fact17 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact81 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic8 _ _ fact75 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact82 : ¬(SimplyConnectedSpace TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact83 : ¬(Subsingleton TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact84 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_trivialFirstHomology
theorem fact85 : SimplyConnectedSpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_simplyConnected
theorem fact86 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThreeSphere :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.ThreeSphere)))
theorem fact87 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_admitsTopologicalGroupStructure
theorem fact88 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.ThreeSphere) := TopologyByExample.CWManifolds.threeSphere_not_aspherical
theorem fact89 : TopologyByExample.BihomogeneousSpace TopologyByExample.ThreeSphere :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ThreeSphere)))
theorem fact90 : CompactSpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_compactSpace
theorem fact91 : PreconnectedSpace TopologyByExample.ThreeSphere :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.simply-connected-implies-connected» (X := (TopologyByExample.ThreeSphere)))
theorem fact92 : TopologyByExample.CWComplexSpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_cwComplexSpace
theorem fact93 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ThreeSphere) := TopologyByExample.CWManifolds.threeSphere_not_dimAtMostOne
theorem fact94 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.ThreeSphere :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.ThreeSphere)))
theorem fact95 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_stronglyLocallyHomogeneous
theorem fact96 : TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreeSphere :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ThreeSphere)))
theorem fact97 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreeSphere :=
  propLogic20 _ _ _ fact96 fact90 (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (TopologyByExample.ThreeSphere)))
theorem fact98 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThreeSphere :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.ThreeSphere)))
theorem fact99 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreeSphere) := TopologyByExample.CWManifolds.threeSphere_not_homeomorphismFixedPointProperty
theorem fact100 : TopologyByExample.HomogeneousSpace TopologyByExample.ThreeSphere :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ThreeSphere)))
theorem fact101 : LocallyCompactSpace TopologyByExample.ThreeSphere :=
  propLogic7 _ _ _ fact92 fact90 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.ThreeSphere)))
theorem fact102 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThreeSphere :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.ThreeSphere)))
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Shared01
