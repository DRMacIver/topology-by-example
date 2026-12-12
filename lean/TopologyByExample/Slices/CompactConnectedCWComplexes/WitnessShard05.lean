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
import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessShared03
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
import TopologyByExample.Spaces.Sphere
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
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace
private noncomputable abbrev sp1 := TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2
private noncomputable abbrev sp2 := TopologyByExample.FigureEight × TopologyByExample.ThreeSphere
private theorem fact0 : ¬(ContractibleSpace (sp2)) :=
  propLogic12 _ _ _ Shared00.fact69 («conditional_rule.product-contractible» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact1 : ¬(SimplyConnectedSpace (sp2)) :=
  propLogic12 _ _ _ Shared00.fact75 («conditional_rule.product-simply-connected» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty TopologyByExample.FigureEight := by
  have h6 : Nonempty TopologyByExample.FigureEight := inferInstance
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty TopologyByExample.ThreeSphere := by
  have h8 : Nonempty TopologyByExample.ThreeSphere := inferInstance
  exact h8
private theorem fact4 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (sp2)) :=
  have _h7 : Nonempty TopologyByExample.FigureEight := condition2
  have _h9 : Nonempty TopologyByExample.ThreeSphere := condition3
  propLogic12 _ _ _ Shared00.fact64 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact5 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp2)) :=
  have _h12 : Nonempty TopologyByExample.FigureEight := condition2
  have _h13 : Nonempty TopologyByExample.ThreeSphere := condition3
  propLogic12 _ _ _ Shared00.fact71 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact6 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp2) :=
  have _h16 : Nonempty TopologyByExample.FigureEight := condition2
  have _h17 : Nonempty TopologyByExample.ThreeSphere := condition3
  propLogic9 _ _ _ Shared00.fact76 Shared02.fact86 («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact7 : ¬(TopologyByExample.AsphericalSpace (sp2)) :=
  have _h20 : Nonempty TopologyByExample.FigureEight := condition2
  have _h21 : Nonempty TopologyByExample.ThreeSphere := condition3
  propLogic10 _ _ _ Shared02.fact60 («conditional_rule.product-aspherical» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact8 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp2)) :=
  propLogic12 _ _ _ Shared00.fact74 («conditional_rule.product-h-space» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact9 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp2)) := TopologyByExample.GraphProducts.ThreeSphere.firstHomology
private theorem fact10 : ¬(TopologyByExample.AcyclicSpace (sp2)) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (sp2)))
private theorem fact11 : TopologyByExample.EulerCharacteristicZeroSpace (sp2) := TopologyByExample.GraphProducts.ThreeSphere.euler
private theorem fact12 : ¬(TopologyByExample.RationallyAcyclicSpace (sp2)) :=
  propLogic8 _ _ fact11 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (sp2)))
private theorem fact13 : TopologyByExample.TorsionFreeHomologySpace (sp2) := TopologyByExample.GraphProducts.ThreeSphere.homology
private theorem fact14 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic16 _ _ _ Shared00.fact73 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact15 : ¬(Subsingleton (sp2)) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.subsingleton-implies-trivial-first-homology» (X := (sp2)))
private theorem fact16 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h34 : Nonempty TopologyByExample.FigureEight := condition2
  have _h35 : Nonempty TopologyByExample.ThreeSphere := condition3
  propLogic14 _ _ _ Shared02.fact69 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact17 : ¬(TopologyByExample.HomogeneousSpace (sp2)) := TopologyByExample.GraphProducts.ThreeSphere.nonhomogeneous
private theorem fact18 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp2)))
private theorem fact19 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic11 _ _ _ Shared00.fact72 Shared02.fact76 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact20 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  have _h42 : Nonempty TopologyByExample.FigureEight := condition2
  have _h43 : Nonempty TopologyByExample.ThreeSphere := condition3
  propLogic14 _ _ _ Shared01.fact99 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact21 : LocallyCompactSpace TopologyByExample.FigureEight :=
  propLogic7 _ _ _ Shared00.fact70 Shared00.fact65 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.FigureEight)))
private theorem fact22 : TopologyByExample.CWComplexSpace (sp2) :=
  propLogic13 _ _ _ _ _ Shared00.fact70 Shared02.fact67 fact21 («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact23 : PreconnectedSpace (sp2) :=
  propLogic11 _ _ _ Shared00.fact67 Shared02.fact64 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact24 : CompactSpace (sp2) :=
  propLogic11 _ _ _ Shared00.fact65 Shared02.fact62 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact25 : ¬(ContractibleSpace (sp0)) :=
  propLogic12 _ _ _ Shared00.fact69 («conditional_rule.product-contractible» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact26 : ¬(SimplyConnectedSpace (sp0)) :=
  propLogic12 _ _ _ Shared00.fact75 («conditional_rule.product-simply-connected» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition27 : Nonempty TopologyByExample.RealProjectiveThreeSpace := by
  have h59 : Nonempty TopologyByExample.RealProjectiveThreeSpace := inferInstance
  exact h59
private theorem fact28 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (sp0)) :=
  have _h58 : Nonempty TopologyByExample.FigureEight := condition2
  have _h60 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition27
  propLogic12 _ _ _ Shared00.fact64 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact29 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp0)) :=
  have _h63 : Nonempty TopologyByExample.FigureEight := condition2
  have _h64 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition27
  propLogic12 _ _ _ Shared00.fact71 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact30 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (sp0)) :=
  have _h67 : Nonempty TopologyByExample.FigureEight := condition2
  have _h68 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition27
  propLogic10 _ _ _ Shared01.fact51 («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact31 : ¬(TopologyByExample.AsphericalSpace (sp0)) :=
  have _h71 : Nonempty TopologyByExample.FigureEight := condition2
  have _h72 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition27
  propLogic10 _ _ _ Shared01.fact14 («conditional_rule.product-aspherical» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact32 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp0)) :=
  propLogic12 _ _ _ Shared00.fact74 («conditional_rule.product-h-space» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact33 : ¬(TopologyByExample.TorsionFreeHomologySpace (sp0)) := TopologyByExample.GraphProducts.RealProjectiveThreeSpace.homology
private theorem fact34 : ¬(TopologyByExample.AcyclicSpace (sp0)) :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (sp0)))
private theorem fact35 : TopologyByExample.EulerCharacteristicZeroSpace (sp0) := TopologyByExample.GraphProducts.RealProjectiveThreeSpace.euler
private theorem fact36 : ¬(TopologyByExample.RationallyAcyclicSpace (sp0)) :=
  propLogic8 _ _ fact35 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (sp0)))
private theorem fact37 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp0)) := TopologyByExample.GraphProducts.RealProjectiveThreeSpace.firstHomology
private theorem fact38 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic16 _ _ _ Shared00.fact73 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact39 : ¬(Subsingleton (sp0)) :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (sp0)))
private theorem fact40 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h85 : Nonempty TopologyByExample.FigureEight := condition2
  have _h86 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition27
  propLogic14 _ _ _ Shared01.fact27 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact41 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := TopologyByExample.GraphProducts.RealProjectiveThreeSpace.nonhomogeneous
private theorem fact42 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp0)))
private theorem fact43 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic11 _ _ _ Shared00.fact72 Shared01.fact39 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact44 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h93 : Nonempty TopologyByExample.FigureEight := condition2
  have _h94 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition27
  propLogic14 _ _ _ Shared01.fact77 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact45 : TopologyByExample.CWComplexSpace (sp0) :=
  propLogic13 _ _ _ _ _ Shared00.fact70 Shared01.fact24 fact21 («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact46 : PreconnectedSpace (sp0) :=
  propLogic11 _ _ _ Shared00.fact67 Shared01.fact20 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact47 : CompactSpace (sp0) :=
  propLogic11 _ _ _ Shared00.fact65 Shared01.fact17 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact48 : ¬(ContractibleSpace (sp1)) :=
  propLogic54 _ _ _ Shared00.fact69 («conditional_rule.product-contractible» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact49 : ¬(SimplyConnectedSpace (sp1)) :=
  propLogic54 _ _ _ Shared00.fact75 («conditional_rule.product-simply-connected» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h108 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h108
private theorem fact51 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (sp1)) :=
  have _h107 : Nonempty TopologyByExample.FigureEight := condition2
  have _h109 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition50
  propLogic54 _ _ _ Shared00.fact64 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact52 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp1)) :=
  have _h112 : Nonempty TopologyByExample.FigureEight := condition2
  have _h113 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition50
  propLogic54 _ _ _ Shared00.fact71 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact53 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp1) :=
  have _h116 : Nonempty TopologyByExample.FigureEight := condition2
  have _h117 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition50
  propLogic55 _ _ _ Shared00.fact76 Shared02.fact112 («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact54 : ¬(TopologyByExample.AsphericalSpace (sp1)) :=
  have _h120 : Nonempty TopologyByExample.FigureEight := condition2
  have _h121 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition50
  propLogic56 _ _ _ Shared02.fact94 («conditional_rule.product-aspherical» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact55 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp1)) :=
  propLogic54 _ _ _ Shared00.fact74 («conditional_rule.product-h-space» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact56 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp1)) := TopologyByExample.GraphProducts.Sphere.firstHomology
private theorem fact57 : ¬(TopologyByExample.AcyclicSpace (sp1)) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (sp1)))
private theorem fact58 : TopologyByExample.TorsionFreeHomologySpace (sp1) := TopologyByExample.GraphProducts.Sphere.homology
private theorem fact59 : ¬(TopologyByExample.RationallyAcyclicSpace (sp1)) :=
  propLogic57 _ _ _ fact58 fact57 (fun _ _ ↦ «conditional_rule.rationally-acyclic-torsion-free-homology-implies-acyclic» (X := (sp1)))
private theorem fact60 : ¬(TopologyByExample.EulerCharacteristicZeroSpace (sp1)) := TopologyByExample.GraphProducts.Sphere.euler
private theorem fact61 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic58 _ _ _ Shared00.fact73 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact62 : ¬(Subsingleton (sp1)) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.subsingleton-implies-trivial-first-homology» (X := (sp1)))
private theorem fact63 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h134 : Nonempty TopologyByExample.FigureEight := condition2
  have _h135 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition50
  propLogic59 _ _ _ Shared02.fact101 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact64 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := TopologyByExample.GraphProducts.Sphere.nonhomogeneous
private theorem fact65 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp1)))
private theorem fact66 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic7 _ _ _ Shared00.fact72 Shared03.fact62 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact67 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  have _h142 : Nonempty TopologyByExample.FigureEight := condition2
  have _h143 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition50
  propLogic59 _ _ _ Shared03.fact69 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact68 : TopologyByExample.CWComplexSpace (sp1) :=
  propLogic60 _ _ _ _ _ Shared00.fact70 Shared03.fact31 fact21 («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact69 : PreconnectedSpace (sp1) :=
  propLogic7 _ _ _ Shared00.fact67 Shared03.fact45 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact70 : CompactSpace (sp1) :=
  propLogic7 _ _ _ Shared00.fact65 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact71 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.asph
private theorem fact72 : ¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogic5 _ _ fact71 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem fact73 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.nonabelian
private theorem fact74 : ¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogic5 _ _ fact73 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem fact75 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.infiniteGroup
private theorem fact76 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.torsion
private theorem fact77 : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.cw
private theorem fact78 : PreconnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.connected
private theorem fact79 : TopologyByExample.PathPreconnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
  propLogic7 _ _ _ fact77 fact78 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem fact80 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogic18 _ _ _ fact79 fact73 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem fact81 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.homology
private theorem fact82 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem fact83 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.euler
private theorem fact84 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogic8 _ _ fact83 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem fact85 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.first
private theorem fact86 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.noFpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition87 : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := by
  have h164 : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := inferInstance
  exact h164
private theorem fact88 : ¬(Subsingleton TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  have _h165 : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := condition87
  propLogic5 _ _ fact86 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem fact89 : CompactSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.compact
private theorem fact90 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogic25 _ _ _ _ fact77 fact89 fact81 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem fact91 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.nonhomogeneous
private theorem fact92 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem fact93 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem fact94 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.orbits
private theorem fact95 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.hfpp
private theorem fact96 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) := TopologyByExample.GraphManifoldSticks.Sphere.asph
private theorem fact97 : ¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogic5 _ _ fact96 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem fact98 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) := TopologyByExample.GraphManifoldSticks.Sphere.nonabelian
private theorem fact99 : ¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem fact100 : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.cw
private theorem fact101 : PreconnectedSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.connected
private theorem fact102 : TopologyByExample.PathPreconnectedSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
  propLogic7 _ _ _ fact100 fact101 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem fact103 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition104 : Nonempty TopologyByExample.GraphManifoldSticks.Sphere.Stick := by
  have h180 : Nonempty TopologyByExample.GraphManifoldSticks.Sphere.Stick := inferInstance
  exact h180
private theorem fact105 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  have _h181 : Nonempty TopologyByExample.GraphManifoldSticks.Sphere.Stick := condition104
  propLogic23 _ _ _ _ fact102 fact103 fact99 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem fact106 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogic18 _ _ _ fact102 fact98 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem fact107 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) := TopologyByExample.GraphManifoldSticks.Sphere.first
private theorem fact108 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem fact109 : CompactSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.compact
private theorem fact110 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.Sphere.Stick) := TopologyByExample.GraphManifoldSticks.Sphere.noFpp
private theorem fact111 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogic29 _ _ _ _ fact100 fact109 fact110 (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem fact112 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.homology
private theorem fact113 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) := TopologyByExample.GraphManifoldSticks.Sphere.euler
private theorem fact114 : ¬(Subsingleton TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  have _h190 : Nonempty TopologyByExample.GraphManifoldSticks.Sphere.Stick := condition104
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem fact115 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogic61 _ _ _ _ _ fact100 fact101 fact109 fact96 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem fact116 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) := TopologyByExample.GraphManifoldSticks.Sphere.nonhomogeneous
private theorem fact117 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem fact118 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem fact119 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.orbits
private theorem fact120 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.hfpp
-- 0000100000110000010: figure-eight-cross-three-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(ContractibleSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(Subsingleton (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) := ⟨fact0, fact1, fact4, fact5, fact6, fact7, fact8, fact10, fact12, fact9, fact13, fact11, fact14, fact15, fact16, fact17, fact18, fact19, fact20⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere) = (fun i ↦ (134160 : Nat).testBit i.val) :=
  Core.mk_realises 134160 (dec_false fact0) (dec_false fact1) (dec_false fact4) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact9) (dec_true fact13) (dec_true fact11) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_true fact19) (dec_false fact20)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134160 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FigureEight × TopologyByExample.ThreeSphere), inferInstance, ⟨fact22, fact23, fact24⟩, realises45⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact22), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact23), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact24)⟩, Core.mk_realises 134160 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact20))⟩
-- 0000000000010000010: figure-eight-cross-rp3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(ContractibleSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(Subsingleton (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) := ⟨fact25, fact26, fact28, fact29, fact30, fact31, fact32, fact34, fact36, fact37, fact33, fact35, fact38, fact39, fact40, fact41, fact42, fact43, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace) = (fun i ↦ (133120 : Nat).testBit i.val) :=
  Core.mk_realises 133120 (dec_false fact25) (dec_false fact26) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact34) (dec_false fact36) (dec_false fact37) (dec_false fact33) (dec_true fact35) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_true fact43) (dec_false fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133120 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace), inferInstance, ⟨fact45, fact46, fact47⟩, realises49⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact45), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact46), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact47)⟩, Core.mk_realises 133120 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact44))⟩
-- 0000100000100000010: figure-eight-cross-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(ContractibleSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(Subsingleton (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) := ⟨fact48, fact49, fact51, fact52, fact53, fact54, fact55, fact57, fact59, fact56, fact58, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2) = (fun i ↦ (132112 : Nat).testBit i.val) :=
  Core.mk_realises 132112 (dec_false fact48) (dec_false fact49) (dec_false fact51) (dec_false fact52) (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact57) (dec_false fact59) (dec_false fact56) (dec_true fact58) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_false fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (132112 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2), inferInstance, ⟨fact68, fact69, fact70⟩, realises56⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact68), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact69), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact70)⟩, Core.mk_realises 132112 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact67))⟩
-- 0000000000010000011: figure-eight-cross-rp3-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(Subsingleton TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := ⟨fact72, fact74, fact73, fact75, fact76, fact71, fact80, fact82, fact84, fact85, fact81, fact83, fact86, fact88, fact90, fact91, fact93, fact94, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) = (fun i ↦ (395264 : Nat).testBit i.val) :=
  Core.mk_realises 395264 (dec_false fact72) (dec_false fact74) (dec_false fact73) (dec_false fact75) (dec_false fact76) (dec_false fact71) (dec_false fact80) (dec_false fact82) (dec_false fact84) (dec_false fact85) (dec_false fact81) (dec_true fact83) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact91) (dec_false fact93) (dec_true fact94) (dec_true fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (395264 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick), inferInstance, ⟨fact77, fact78, fact89⟩, realises68⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact77), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact78), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact89)⟩, Core.mk_realises 395264 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact94)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact95))⟩
-- 0000100000100000011: figure-eight-cross-sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(Subsingleton TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.Sphere.Stick) := ⟨fact97, fact99, fact98, fact105, fact103, fact96, fact106, fact108, fact111, fact107, fact112, fact113, fact110, fact114, fact115, fact116, fact118, fact119, fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.GraphManifoldSticks.Sphere.Stick) = (fun i ↦ (394256 : Nat).testBit i.val) :=
  Core.mk_realises 394256 (dec_false fact97) (dec_false fact99) (dec_false fact98) (dec_false fact105) (dec_true fact103) (dec_false fact96) (dec_false fact106) (dec_false fact108) (dec_false fact111) (dec_false fact107) (dec_true fact112) (dec_false fact113) (dec_false fact110) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact118) (dec_true fact119) (dec_true fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (394256 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.GraphManifoldSticks.Sphere.Stick), inferInstance, ⟨fact100, fact101, fact109⟩, realises76⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.GraphManifoldSticks.Sphere.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.GraphManifoldSticks.Sphere.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact100), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact101), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact109)⟩, Core.mk_realises 394256 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact118)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact119)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact120))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
