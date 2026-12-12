/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessCore
import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessShared00
import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessShared01
import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessShared02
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
public import TopologyByExample.Spaces.CWCylinderExamples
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
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.Sphere
import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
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
import TopologyByExample.Theorems.Connectedness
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
import TopologyByExample.Theorems.HomeomorphInvariance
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
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExamples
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
Generated witness proof shard 04 for explicit study spaces.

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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
open TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
private noncomputable abbrev sp0 := (Circle × TopologyByExample.EuclSphere 2) × unitInterval
private noncomputable abbrev sp1 := (Circle × TopologyByExample.ThreeSphere) × unitInterval
private noncomputable abbrev sp2 := unitInterval × unitInterval
private theorem fact0 : TopologyByExample.AsphericalSpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.asphericalSpace
private theorem fact1 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.FigureEight) :=
  propLogic2 _ _ Shared00.fact68 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.FigureEight)))
private theorem fact2 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_trivialFirstHomologySpace
private theorem fact3 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.torsionFreeHomologySpace
private theorem fact4 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_eulerCharacteristicZeroSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5 : Nonempty TopologyByExample.FigureEight := by
  have h4 : Nonempty TopologyByExample.FigureEight := inferInstance
  exact h4
private theorem fact6 : ¬(Subsingleton TopologyByExample.FigureEight) :=
  have _h5 : Nonempty TopologyByExample.FigureEight := condition5
  propLogic5 _ _ Shared00.fact73 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.FigureEight)))
private theorem fact7 : TopologyByExample.DimAtMostOneSpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.dimAtMostOneSpace
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_homogeneousSpace
private theorem fact9 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FigureEight) :=
  propLogic2 _ _ Shared00.fact74 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.FigureEight)))
private theorem fact10 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FigureEight := TopologyByExample.FigureEight.homeomorphismFixedPointProperty
private theorem fact11 : ¬(ContractibleSpace (Circle × unitInterval)) :=
  propLogic12 _ _ _ Shared02.fact21 («conditional_rule.product-contractible» (X := (Circle)) (Y := (unitInterval)))
private theorem fact12 : ¬(SimplyConnectedSpace (Circle × unitInterval)) :=
  propLogic12 _ _ _ Shared02.fact47 («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition13 : Nonempty Circle := by
  have h14 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nonempty unitInterval := by
  have h16 : Nonempty unitInterval := inferInstance
  exact h16
private theorem fact15 : TopologyByExample.AbelianFundamentalGroupSpace (Circle × unitInterval) :=
  have _h15 : Nonempty Circle := condition13
  have _h17 : Nonempty unitInterval := condition14
  propLogic9 _ _ _ Shared02.fact4 Shared00.fact79 («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (unitInterval)))
private theorem fact16 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × unitInterval)) :=
  have _h20 : Nonempty Circle := condition13
  have _h21 : Nonempty unitInterval := condition14
  propLogic12 _ _ _ Shared02.fact32 («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (unitInterval)))
private theorem fact17 : TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × unitInterval) :=
  have _h24 : Nonempty Circle := condition13
  have _h25 : Nonempty unitInterval := condition14
  propLogic9 _ _ _ Shared02.fact85 Shared00.fact92 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (unitInterval)))
private theorem fact18 : TopologyByExample.AsphericalSpace (Circle × unitInterval) :=
  have _h28 : Nonempty Circle := condition13
  have _h29 : Nonempty unitInterval := condition14
  propLogic9 _ _ _ Shared00.fact7 Shared00.fact81 («conditional_rule.product-aspherical» (X := (Circle)) (Y := (unitInterval)))
private theorem fact19 : TopologyByExample.AdmitsHSpaceStructure (Circle × unitInterval) :=
  propLogic9 _ _ _ Shared02.fact3 Shared00.fact91 («conditional_rule.product-h-space» (X := (Circle)) (Y := (unitInterval)))
private theorem fact20 : ¬(TopologyByExample.AcyclicSpace (Circle × unitInterval)) :=
  propLogic43 _ _ _ _ _ Shared00.fact77 Shared00.fact6 («conditional_rule.product-acyclic-contractible-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact21 : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × unitInterval)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 Shared00.fact25 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact22 : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × unitInterval)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 Shared00.fact5 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact23 : TopologyByExample.TorsionFreeHomologySpace (Circle × unitInterval) :=
  propLogic45 _ _ _ _ _ Shared00.fact77 Shared00.fact28 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact24 : TopologyByExample.EulerCharacteristicZeroSpace (Circle × unitInterval) :=
  propLogic45 _ _ _ _ _ Shared00.fact77 Shared00.fact16 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact25 : ¬(TopologyByExample.FixedPointProperty (Circle × unitInterval)) :=
  propLogic16 _ _ _ Shared02.fact41 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact26 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h47 : Nonempty unitInterval := condition14
  propLogic15 _ _ Shared02.fact30 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact27 : ¬(Subsingleton (Circle × unitInterval)) :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Circle × unitInterval)))
private theorem fact28 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_dimAtMostOne
private theorem fact29 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
private theorem fact30 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact31 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact32 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
private theorem fact33 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) :=
  have _h55 : Nonempty Circle := condition13
  have _h56 : Nonempty unitInterval := condition14
  propLogic16 _ _ _ Shared02.fact45 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact34 : TopologyByExample.CWComplexSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ _ _ Shared02.fact23 Shared02.fact127 Shared02.fact25 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact35 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic11 _ _ _ Shared02.fact17 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact36 : CompactSpace (Circle × unitInterval) :=
  propLogic11 _ _ _ Shared02.fact14 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact37 : ¬(ContractibleSpace Empty) := TopologyByExample.PolishSpaces.empty_not_contractible
private theorem fact38 : Subsingleton Empty := inferInstance
private theorem fact39 : ¬(SimplyConnectedSpace Empty) :=
  propLogic18 _ _ _ fact38 fact37 (fun _ _ ↦ «conditional_rule.subsingleton-simply-connected-implies-contractible» (X := (Empty)))
private theorem fact40 : TopologyByExample.AbelianFundamentalGroupSpace Empty :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-fundamental-group» (X := (Empty)))
private theorem fact41 : TopologyByExample.FiniteFundamentalGroupSpace Empty :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.subsingleton-implies-finite-fundamental-group» (X := (Empty)))
private theorem fact42 : TopologyByExample.TorsionFreeFundamentalGroupSpace Empty :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-fundamental-group» (X := (Empty)))
private theorem fact43 : TopologyByExample.AsphericalSpace Empty :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (Empty)))
private theorem fact44 : ¬(TopologyByExample.AdmitsHSpaceStructure Empty) :=
  propLogic18 _ _ _ fact38 fact37 (fun _ _ ↦ «conditional_rule.subsingleton-h-space-implies-contractible» (X := (Empty)))
private theorem fact45 : ¬(TopologyByExample.AcyclicSpace Empty) :=
  propLogic46 _ _ _ fact38 fact37 (fun _ _ ↦ «conditional_rule.subsingleton-acyclic-implies-contractible» (X := (Empty)))
private theorem fact46 : ¬(TopologyByExample.RationallyAcyclicSpace Empty) :=
  propLogic18 _ _ _ fact38 fact37 (fun _ _ ↦ «conditional_rule.subsingleton-rationally-acyclic-implies-contractible» (X := (Empty)))
private theorem fact47 : TopologyByExample.TrivialFirstHomologySpace Empty :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.subsingleton-implies-trivial-first-homology» (X := (Empty)))
private theorem fact48 : TopologyByExample.TorsionFreeHomologySpace Empty :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (Empty)))
private theorem fact49 : TopologyByExample.EulerCharacteristicZeroSpace Empty :=
  propLogic47 _ _ _ fact38 fact37 (fun _ h2 ↦ «conditional_rule.subsingleton-not-contractible-implies-euler-characteristic-zero» (X := (Empty)) (h2 := h2))
private theorem fact50 : ¬(TopologyByExample.FixedPointProperty Empty) := TopologyByExample.PolishSpaces.empty_not_fixedPointProperty
private theorem fact51 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
private theorem fact52 : TopologyByExample.DimAtMostOneSpace Empty :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Empty)))
private theorem fact53 : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem fact54 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem fact55 : TopologyByExample.FinitelyManyOrbitsSpace Empty :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Empty)))
private theorem fact56 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Empty) :=
  propLogic18 _ _ _ fact38 fact54 (fun _ _ ↦ «conditional_rule.subsingleton-hfpp-implies-admits-group» (X := (Empty)))
private theorem fact57 : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem fact58 : TopologyByExample.BiconnectedSpace Empty :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact59 : PreconnectedSpace Empty :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem fact60 : Finite Empty :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem fact61 : CompactSpace Empty :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact62 : ContractibleSpace (sp2) :=
  propLogic48 _ _ Shared00.fact77 Shared00.fact77 («conditional_rule.product-contractible» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact63 : SimplyConnectedSpace (sp2) :=
  propLogic48 _ _ Shared00.fact78 Shared00.fact78 («conditional_rule.product-simply-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact64 : TopologyByExample.AbelianFundamentalGroupSpace (sp2) :=
  have _h105 : Nonempty unitInterval := condition14
  have _h106 : Nonempty unitInterval := condition14
  propLogic48 _ _ Shared00.fact79 Shared00.fact79 («conditional_rule.product-abelian-fundamental-group» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact65 : TopologyByExample.FiniteFundamentalGroupSpace (sp2) :=
  have _h109 : Nonempty unitInterval := condition14
  have _h110 : Nonempty unitInterval := condition14
  propLogic48 _ _ Shared00.fact89 Shared00.fact89 («conditional_rule.product-finite-fundamental-group» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact66 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp2) :=
  have _h113 : Nonempty unitInterval := condition14
  have _h114 : Nonempty unitInterval := condition14
  propLogic48 _ _ Shared00.fact92 Shared00.fact92 («conditional_rule.product-torsion-free-fundamental-group» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact67 : TopologyByExample.AsphericalSpace (sp2) :=
  have _h117 : Nonempty unitInterval := condition14
  have _h118 : Nonempty unitInterval := condition14
  propLogic48 _ _ Shared00.fact81 Shared00.fact81 («conditional_rule.product-aspherical» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact68 : TopologyByExample.AdmitsHSpaceStructure (sp2) :=
  propLogic48 _ _ Shared00.fact91 Shared00.fact91 («conditional_rule.product-h-space» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact69 : TopologyByExample.AcyclicSpace (sp2) :=
  propLogic49 _ _ _ Shared00.fact77 Shared00.fact80 («conditional_rule.product-acyclic-contractible-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact70 : TopologyByExample.RationallyAcyclicSpace (sp2) :=
  propLogic50 _ _ _ Shared00.fact77 Shared00.fact87 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact71 : TopologyByExample.TrivialFirstHomologySpace (sp2) :=
  propLogic50 _ _ _ Shared00.fact77 Shared00.fact94 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact72 : TopologyByExample.TorsionFreeHomologySpace (sp2) :=
  propLogic50 _ _ _ Shared00.fact77 Shared00.fact93 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact73 : ¬(TopologyByExample.EulerCharacteristicZeroSpace (sp2)) :=
  propLogic51 _ _ _ Shared00.fact77 Shared00.fact88 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact74 : TopologyByExample.FixedPointProperty (sp2) := TopologyByExample.unitInterval_sq_fixedPointProperty
private theorem fact75 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
private theorem fact76 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact75 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
private theorem fact77 : ¬(DiscreteTopology (sp2)) :=
  have _h136 : Nonempty unitInterval := condition14
  propLogic15 _ _ fact76 («conditional_rule.product-discrete-first-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact78 : ¬(Subsingleton (sp2)) :=
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact79 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
private theorem fact80 : ¬(TopologyByExample.HomogeneousSpace (sp2)) := TopologyByExample.unitInterval_sq_not_homogeneous
private theorem fact81 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact82 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact83 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := TopologyByExample.unitInterval_sq_finitelyManyOrbits
private theorem fact84 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (sp2)))
private theorem fact85 : LocallyCompactSpace unitInterval :=
  propLogic7 _ _ _ Shared02.fact127 Shared02.fact120 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact86 : TopologyByExample.CWComplexSpace (sp2) :=
  propLogic52 _ _ _ Shared02.fact127 Shared02.fact127 fact85 («conditional_rule.product-cw-complex-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact87 : PreconnectedSpace (sp2) :=
  propLogic53 _ _ Shared02.fact124 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact88 : CompactSpace (sp2) :=
  propLogic53 _ _ Shared02.fact120 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact89 : ¬(ContractibleSpace (sp1)) :=
  propLogic34 _ _ _ Shared02.fact66 («conditional_rule.product-contractible» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact90 : ¬(SimplyConnectedSpace (sp1)) :=
  propLogic34 _ _ _ Shared02.fact83 («conditional_rule.product-simply-connected» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition91 : Nonempty TopologyByExample.ThreeSphere := by
  have h160 : Nonempty TopologyByExample.ThreeSphere := inferInstance
  exact h160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition92 : Nonempty (Circle × TopologyByExample.ThreeSphere) := by
  have h159 : Nonempty Circle := condition13
  let : Nonempty Circle := h159
  have h161 : Nonempty TopologyByExample.ThreeSphere := condition91
  let : Nonempty TopologyByExample.ThreeSphere := h161
  have h158 : Nonempty (Circle × TopologyByExample.ThreeSphere) := inferInstance
  exact h158
private theorem fact93 : TopologyByExample.AbelianFundamentalGroupSpace (sp1) :=
  have _h162 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition92
  have _h163 : Nonempty unitInterval := condition14
  propLogic35 _ _ _ Shared02.fact57 Shared00.fact79 («conditional_rule.product-abelian-fundamental-group» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact94 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp1)) :=
  have _h166 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition92
  have _h167 : Nonempty unitInterval := condition14
  propLogic34 _ _ _ Shared02.fact73 («conditional_rule.product-finite-fundamental-group» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact95 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp1) :=
  have _h170 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition92
  have _h171 : Nonempty unitInterval := condition14
  propLogic35 _ _ _ Shared02.fact87 Shared00.fact92 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact96 : ¬(TopologyByExample.AsphericalSpace (sp1)) :=
  have _h174 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition92
  have _h175 : Nonempty unitInterval := condition14
  propLogic34 _ _ _ Shared02.fact61 («conditional_rule.product-aspherical» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact97 : TopologyByExample.AdmitsHSpaceStructure (sp1) :=
  propLogic35 _ _ _ Shared02.fact81 Shared00.fact91 («conditional_rule.product-h-space» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact98 : ¬(TopologyByExample.AcyclicSpace (sp1)) :=
  propLogic36 _ _ _ _ _ Shared00.fact77 Shared02.fact59 («conditional_rule.product-acyclic-contractible-factor» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact99 : ¬(TopologyByExample.RationallyAcyclicSpace (sp1)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared02.fact58 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact100 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp1)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared02.fact89 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact101 : TopologyByExample.TorsionFreeHomologySpace (sp1) :=
  propLogic38 _ _ _ _ _ Shared00.fact77 Shared02.fact88 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact102 : TopologyByExample.EulerCharacteristicZeroSpace (sp1) :=
  propLogic38 _ _ _ _ _ Shared00.fact77 Shared02.fact72 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact103 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic39 _ _ _ Shared02.fact78 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact104 : ¬(DiscreteTopology (sp1)) :=
  have _h193 : Nonempty unitInterval := condition14
  propLogic40 _ _ Shared02.fact71 («conditional_rule.product-discrete-first-factor» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact105 : ¬(Subsingleton (sp1)) :=
  propLogic5 _ _ fact104 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact106 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h197 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition92
  have _h198 : Nonempty unitInterval := condition14
  propLogic39 _ _ _ Shared02.fact70 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact107 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := TopologyByExample.Cylinders.threeSphereCircle
private theorem fact108 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact109 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact110 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic41 _ _ _ Shared02.fact77 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact111 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  have _h207 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition92
  have _h208 : Nonempty unitInterval := condition14
  propLogic39 _ _ _ Shared02.fact82 («conditional_rule.product-hfpp-reflects» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact112 : LocallyCompactSpace (Circle × TopologyByExample.ThreeSphere) :=
  propLogic11 _ _ _ Shared02.fact25 Shared01.fact101 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact113 : TopologyByExample.CWComplexSpace (sp1) :=
  propLogic42 _ _ _ _ _ Shared02.fact68 Shared02.fact127 fact112 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact114 : PreconnectedSpace (sp1) :=
  propLogic41 _ _ _ Shared02.fact65 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact115 : CompactSpace (sp1) :=
  propLogic41 _ _ _ Shared02.fact63 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact116 : ¬(ContractibleSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact43 («conditional_rule.product-contractible» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact117 : ¬(SimplyConnectedSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact58 («conditional_rule.product-simply-connected» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition118 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h225 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition119 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := by
  have h224 : Nonempty Circle := condition13
  let : Nonempty Circle := h224
  have h226 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition118
  let : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h226
  have h223 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := inferInstance
  exact h223
private theorem fact120 : TopologyByExample.AbelianFundamentalGroupSpace (sp0) :=
  have _h227 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := condition119
  have _h228 : Nonempty unitInterval := condition14
  propLogic35 _ _ _ Shared00.fact32 Shared00.fact79 («conditional_rule.product-abelian-fundamental-group» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact121 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp0)) :=
  have _h231 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := condition119
  have _h232 : Nonempty unitInterval := condition14
  propLogic34 _ _ _ Shared00.fact49 («conditional_rule.product-finite-fundamental-group» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact122 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp0) :=
  have _h235 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := condition119
  have _h236 : Nonempty unitInterval := condition14
  propLogic35 _ _ _ Shared00.fact61 Shared00.fact92 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact123 : ¬(TopologyByExample.AsphericalSpace (sp0)) :=
  have _h239 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := condition119
  have _h240 : Nonempty unitInterval := condition14
  propLogic34 _ _ _ Shared00.fact37 («conditional_rule.product-aspherical» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact124 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp0)) :=
  propLogic34 _ _ _ Shared00.fact56 («conditional_rule.product-h-space» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact125 : ¬(TopologyByExample.AcyclicSpace (sp0)) :=
  propLogic36 _ _ _ _ _ Shared00.fact77 Shared00.fact35 («conditional_rule.product-acyclic-contractible-factor» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact126 : ¬(TopologyByExample.RationallyAcyclicSpace (sp0)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared00.fact34 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact127 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp0)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared00.fact63 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact128 : TopologyByExample.TorsionFreeHomologySpace (sp0) :=
  propLogic38 _ _ _ _ _ Shared00.fact77 Shared00.fact62 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact129 : TopologyByExample.EulerCharacteristicZeroSpace (sp0) :=
  propLogic38 _ _ _ _ _ Shared00.fact77 Shared00.fact33 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact130 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic39 _ _ _ Shared00.fact54 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact131 : ¬(DiscreteTopology (sp0)) :=
  have _h258 : Nonempty unitInterval := condition14
  propLogic40 _ _ Shared00.fact48 («conditional_rule.product-discrete-first-factor» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact132 : ¬(Subsingleton (sp0)) :=
  propLogic5 _ _ fact131 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp0)))
private theorem fact133 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h262 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := condition119
  have _h263 : Nonempty unitInterval := condition14
  propLogic39 _ _ _ Shared00.fact47 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact134 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := TopologyByExample.Cylinders.sphereCircle
private theorem fact135 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact124 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp0)))
private theorem fact136 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic41 _ _ _ Shared00.fact53 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact137 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h270 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := condition119
  have _h271 : Nonempty unitInterval := condition14
  propLogic39 _ _ _ Shared00.fact57 («conditional_rule.product-hfpp-reflects» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact138 : LocallyCompactSpace (Circle × TopologyByExample.EuclSphere 2) :=
  propLogic11 _ _ _ Shared02.fact25 Shared02.fact111 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact139 : TopologyByExample.CWComplexSpace (sp0) :=
  propLogic42 _ _ _ _ _ Shared00.fact45 Shared02.fact127 fact138 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact140 : PreconnectedSpace (sp0) :=
  propLogic41 _ _ _ Shared00.fact42 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact141 : CompactSpace (sp0) :=
  propLogic41 _ _ _ Shared00.fact39 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
-- 0000110000100010011: figure-eight
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(ContractibleSpace TopologyByExample.FigureEight)) ∧ (¬(SimplyConnectedSpace TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.FigureEight)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.FigureEight) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.FigureEight) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.FigureEight)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.FigureEight) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.FigureEight)) ∧ (¬(Subsingleton TopologyByExample.FigureEight)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.FigureEight) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FigureEight)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FigureEight) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FigureEight) := ⟨Shared00.fact69, Shared00.fact75, Shared00.fact64, Shared00.fact71, Shared00.fact76, fact0, Shared00.fact74, fact1, Shared00.fact68, fact2, fact3, fact4, Shared00.fact73, fact6, fact7, fact8, fact9, Shared00.fact72, fact10⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow (TopologyByExample.FigureEight) = (fun i ↦ (410672 : Nat).testBit i.val) :=
  Core.mk_realises 410672 (dec_false Shared00.fact69) (dec_false Shared00.fact75) (dec_false Shared00.fact64) (dec_false Shared00.fact71) (dec_true Shared00.fact76) (dec_true fact0) (dec_false Shared00.fact74) (dec_false fact1) (dec_false Shared00.fact68) (dec_false fact2) (dec_true fact3) (dec_false fact4) (dec_false Shared00.fact73) (dec_false fact6) (dec_true fact7) (dec_false fact8) (dec_false fact9) (dec_true Shared00.fact72) (dec_true fact10)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (410672 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FigureEight), inferInstance, ⟨Shared00.fact70, Shared00.fact67, Shared00.fact65⟩, realises0⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FigureEight)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FigureEight), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared00.fact70), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared00.fact67), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact65)⟩, Core.mk_realises 410672 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact71)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.fact76)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr Shared00.fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact6)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact9)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact72)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact10))⟩
-- 0010111000110000010: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(ContractibleSpace (Circle × unitInterval))) ∧ (¬(SimplyConnectedSpace (Circle × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × unitInterval))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × unitInterval)) ∧ (TopologyByExample.AsphericalSpace (Circle × unitInterval)) ∧ (TopologyByExample.AdmitsHSpaceStructure (Circle × unitInterval)) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × unitInterval))) ∧ (TopologyByExample.TorsionFreeHomologySpace (Circle × unitInterval)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × unitInterval))) ∧ (¬(Subsingleton (Circle × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval))) := ⟨fact11, fact12, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact27, fact28, fact29, fact31, fact32, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (134260 : Nat).testBit i.val) :=
  Core.mk_realises 134260 (dec_false fact11) (dec_false fact12) (dec_true fact15) (dec_false fact16) (dec_true fact17) (dec_true fact18) (dec_true fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_true fact23) (dec_true fact24) (dec_false fact25) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact31) (dec_true fact32) (dec_false fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134260 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × unitInterval), inferInstance, ⟨fact34, fact35, fact36⟩, realises3⟩
  | let smallEquiv := (equivShrink.{0} (Circle × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact34), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact35), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact36)⟩, Core.mk_realises 134260 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact17)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact23)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact33))⟩
-- 0011110001110111010: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(ContractibleSpace Empty)) ∧ (¬(SimplyConnectedSpace Empty)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace Empty) ∧ (TopologyByExample.FiniteFundamentalGroupSpace Empty) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace Empty) ∧ (TopologyByExample.AsphericalSpace Empty) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure Empty)) ∧ (¬(TopologyByExample.AcyclicSpace Empty)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace Empty)) ∧ (TopologyByExample.TrivialFirstHomologySpace Empty) ∧ (TopologyByExample.TorsionFreeHomologySpace Empty) ∧ (TopologyByExample.EulerCharacteristicZeroSpace Empty) ∧ (¬(TopologyByExample.FixedPointProperty Empty)) ∧ (Subsingleton Empty) ∧ (TopologyByExample.DimAtMostOneSpace Empty) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Empty) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Empty)) := ⟨fact37, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact38, fact52, fact53, fact54, fact55, fact56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (Empty) = (fun i ↦ (192060 : Nat).testBit i.val) :=
  Core.mk_realises 192060 (dec_false fact37) (dec_false fact39) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_true fact48) (dec_true fact49) (dec_false fact50) (dec_true fact38) (dec_true fact52) (dec_true fact53) (dec_false fact54) (dec_true fact55) (dec_false fact56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (192060 : Nat).testBit i.val) := by
  first
  | exact ⟨(Empty), inferInstance, ⟨fact57, fact59, fact61⟩, realises10⟩
  | let smallEquiv := (equivShrink.{0} (Empty)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Empty), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact57), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact59), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact61)⟩, Core.mk_realises 192060 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact41)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact47)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact48)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph).mpr fact38)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr fact52)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact56))⟩
-- 1111111111101000011: closed-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (ContractibleSpace (unitInterval × unitInterval)) ∧ (SimplyConnectedSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.AsphericalSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.AdmitsHSpaceStructure (unitInterval × unitInterval)) ∧ (TopologyByExample.AcyclicSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.RationallyAcyclicSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.TrivialFirstHomologySpace (unitInterval × unitInterval)) ∧ (TopologyByExample.TorsionFreeHomologySpace (unitInterval × unitInterval)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace (unitInterval × unitInterval))) ∧ (TopologyByExample.FixedPointProperty (unitInterval × unitInterval)) ∧ (¬(Subsingleton (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (unitInterval × unitInterval)) := ⟨fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact78, fact79, fact80, fact82, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (unitInterval × unitInterval) = (fun i ↦ (399359 : Nat).testBit i.val) :=
  Core.mk_realises 399359 (dec_true fact62) (dec_true fact63) (dec_true fact64) (dec_true fact65) (dec_true fact66) (dec_true fact67) (dec_true fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_true fact72) (dec_false fact73) (dec_true fact74) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact82) (dec_true fact83) (dec_true fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (399359 : Nat).testBit i.val) := by
  first
  | exact ⟨(unitInterval × unitInterval), inferInstance, ⟨fact86, fact87, fact88⟩, realises13⟩
  | let smallEquiv := (equivShrink.{0} (unitInterval × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (unitInterval × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact86), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact87), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact88)⟩, Core.mk_realises 399359 (dec_true ((TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph).mpr fact62)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact63)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact64)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact67)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr fact70)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact71)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact82)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact84))⟩
-- 0010101000110000010: circle-three-sphere-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(ContractibleSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.AsphericalSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.AdmitsHSpaceStructure ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.AcyclicSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.TorsionFreeHomologySpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(Subsingleton ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) := ⟨fact89, fact90, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact105, fact106, fact107, fact109, fact110, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((Circle × TopologyByExample.ThreeSphere) × unitInterval) = (fun i ↦ (134228 : Nat).testBit i.val) :=
  Core.mk_realises 134228 (dec_false fact89) (dec_false fact90) (dec_true fact93) (dec_false fact94) (dec_true fact95) (dec_false fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_true fact101) (dec_true fact102) (dec_false fact103) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact109) (dec_true fact110) (dec_false fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134228 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × TopologyByExample.ThreeSphere) × unitInterval), inferInstance, ⟨fact113, fact114, fact115⟩, realises44⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × TopologyByExample.ThreeSphere) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × TopologyByExample.ThreeSphere) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact113), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact114), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact115)⟩, Core.mk_realises 134228 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact111))⟩
-- 0010100000110000010: circle-sphere-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(ContractibleSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.AsphericalSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.TorsionFreeHomologySpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(Subsingleton ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) := ⟨fact116, fact117, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact132, fact133, fact134, fact135, fact136, fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((Circle × TopologyByExample.EuclSphere 2) × unitInterval) = (fun i ↦ (134164 : Nat).testBit i.val) :=
  Core.mk_realises 134164 (dec_false fact116) (dec_false fact117) (dec_true fact120) (dec_false fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_true fact128) (dec_true fact129) (dec_false fact130) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_false fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134164 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × TopologyByExample.EuclSphere 2) × unitInterval), inferInstance, ⟨fact139, fact140, fact141⟩, realises51⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × TopologyByExample.EuclSphere 2) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact139), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact140), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact141)⟩, Core.mk_realises 134164 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact127)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact128)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact133)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact134)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact135)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact136)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact137))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
