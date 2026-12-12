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
public import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.CWKleinProducts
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
public import TopologyByExample.Spaces.RealProjectivePlane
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
Generated witness proof shard 06 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval
private noncomputable abbrev sp1 := TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane
private noncomputable abbrev sp2 := TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2
private theorem fact0 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.KleinBottle) :=
  propLogic2 _ _ Shared03.fact22 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.KleinBottle)))
private theorem fact1 : ¬(ContractibleSpace (sp2)) :=
  propLogic54 _ _ _ Shared03.fact7 («conditional_rule.product-contractible» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact2 : ¬(SimplyConnectedSpace (sp2)) :=
  propLogic54 _ _ _ Shared03.fact15 («conditional_rule.product-simply-connected» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty TopologyByExample.KleinBottle := by
  have h8 : Nonempty TopologyByExample.KleinBottle := TopologyByExample.KleinBottle.nonempty
  exact h8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h10 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h10
private theorem fact5 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (sp2)) :=
  have _h9 : Nonempty TopologyByExample.KleinBottle := condition3
  have _h11 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition4
  propLogic54 _ _ _ Shared03.fact5 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact6 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp2)) :=
  have _h14 : Nonempty TopologyByExample.KleinBottle := condition3
  have _h15 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition4
  propLogic54 _ _ _ Shared03.fact17 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact7 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp2) :=
  have _h18 : Nonempty TopologyByExample.KleinBottle := condition3
  have _h19 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition4
  propLogic55 _ _ _ Shared03.fact13 Shared02.fact112 («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact8 : ¬(TopologyByExample.AsphericalSpace (sp2)) :=
  have _h22 : Nonempty TopologyByExample.KleinBottle := condition3
  have _h23 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition4
  propLogic56 _ _ _ Shared02.fact94 («conditional_rule.product-aspherical» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact9 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp2)) :=
  propLogic54 _ _ _ Shared03.fact22 («conditional_rule.product-h-space» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact10 : ¬(TopologyByExample.TorsionFreeHomologySpace (sp2)) := TopologyByExample.KleinProducts.Sphere.homology
private theorem fact11 : ¬(TopologyByExample.AcyclicSpace (sp2)) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (sp2)))
private theorem fact12 : TopologyByExample.EulerCharacteristicZeroSpace (sp2) := TopologyByExample.KleinProducts.Sphere.eulerProduct
private theorem fact13 : ¬(TopologyByExample.RationallyAcyclicSpace (sp2)) :=
  propLogic8 _ _ fact12 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (sp2)))
private theorem fact14 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp2)) := TopologyByExample.KleinProducts.Sphere.firstHomology
private theorem fact15 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic58 _ _ _ Shared03.fact21 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact16 : ¬(Subsingleton (sp2)) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (sp2)))
private theorem fact17 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h36 : Nonempty TopologyByExample.KleinBottle := condition3
  have _h37 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition4
  propLogic58 _ _ _ Shared03.fact8 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact18 : TopologyByExample.HomogeneousSpace (sp2) :=
  propLogic7 _ _ _ Shared03.fact18 Shared03.fact61 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact19 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp2)))
private theorem fact20 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic7 _ _ _ Shared03.fact19 Shared03.fact62 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact21 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  have _h46 : Nonempty TopologyByExample.KleinBottle := condition3
  have _h47 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition4
  propLogic58 _ _ _ Shared03.fact20 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact22 : TopologyByExample.CWComplexSpace (sp2) :=
  propLogic60 _ _ _ _ _ Shared03.fact0 Shared03.fact31 Shared03.fact23 («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact23 : PreconnectedSpace (sp2) :=
  propLogic7 _ _ _ Shared03.fact2 Shared03.fact45 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact24 : CompactSpace (sp2) :=
  propLogic7 _ _ _ Shared03.fact1 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact25 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) := TopologyByExample.GraphManifoldSticks.ThreeSphere.asph
private theorem fact26 : ¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogic5 _ _ fact25 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem fact27 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) := TopologyByExample.GraphManifoldSticks.ThreeSphere.nonabelian
private theorem fact28 : ¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogic5 _ _ fact27 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem fact29 : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.cw
private theorem fact30 : PreconnectedSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.connected
private theorem fact31 : TopologyByExample.PathPreconnectedSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
  propLogic7 _ _ _ fact29 fact30 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem fact32 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := by
  have h62 : Nonempty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := inferInstance
  exact h62
private theorem fact34 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  have _h63 : Nonempty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := condition33
  propLogic23 _ _ _ _ fact31 fact32 fact28 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem fact35 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogic18 _ _ _ fact31 fact27 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem fact36 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) := TopologyByExample.GraphManifoldSticks.ThreeSphere.first
private theorem fact37 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem fact38 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.euler
private theorem fact39 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogic8 _ _ fact38 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem fact40 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.homology
private theorem fact41 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) := TopologyByExample.GraphManifoldSticks.ThreeSphere.noFpp
private theorem fact42 : ¬(Subsingleton TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  have _h72 : Nonempty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := condition33
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem fact43 : CompactSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.compact
private theorem fact44 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogic61 _ _ _ _ _ fact29 fact30 fact43 fact25 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) := TopologyByExample.GraphManifoldSticks.ThreeSphere.nonhomogeneous
private theorem fact46 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem fact47 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem fact48 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.orbits
private theorem fact49 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.hfpp
private theorem fact50 : ¬(ContractibleSpace (sp0)) :=
  propLogic34 _ _ _ fact1 («conditional_rule.product-contractible» (X := (sp2)) (Y := (unitInterval)))
private theorem fact51 : ¬(SimplyConnectedSpace (sp0)) :=
  propLogic34 _ _ _ fact2 («conditional_rule.product-simply-connected» (X := (sp2)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty (sp2) := by
  have h86 : Nonempty TopologyByExample.KleinBottle := condition3
  let : Nonempty TopologyByExample.KleinBottle := h86
  have h87 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition4
  let : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h87
  have h85 : Nonempty (sp2) := inferInstance
  exact h85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition53 : Nonempty unitInterval := by
  have h89 : Nonempty unitInterval := inferInstance
  exact h89
private theorem fact54 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (sp0)) :=
  have _h88 : Nonempty (sp2) := condition52
  have _h90 : Nonempty unitInterval := condition53
  propLogic34 _ _ _ fact5 («conditional_rule.product-abelian-fundamental-group» (X := (sp2)) (Y := (unitInterval)))
private theorem fact55 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp0)) :=
  have _h93 : Nonempty (sp2) := condition52
  have _h94 : Nonempty unitInterval := condition53
  propLogic34 _ _ _ fact6 («conditional_rule.product-finite-fundamental-group» (X := (sp2)) (Y := (unitInterval)))
private theorem fact56 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp0) :=
  have _h97 : Nonempty (sp2) := condition52
  have _h98 : Nonempty unitInterval := condition53
  propLogic35 _ _ _ fact7 Shared00.fact92 («conditional_rule.product-torsion-free-fundamental-group» (X := (sp2)) (Y := (unitInterval)))
private theorem fact57 : ¬(TopologyByExample.AsphericalSpace (sp0)) :=
  have _h101 : Nonempty (sp2) := condition52
  have _h102 : Nonempty unitInterval := condition53
  propLogic34 _ _ _ fact8 («conditional_rule.product-aspherical» (X := (sp2)) (Y := (unitInterval)))
private theorem fact58 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp0)) :=
  propLogic34 _ _ _ fact9 («conditional_rule.product-h-space» (X := (sp2)) (Y := (unitInterval)))
private theorem fact59 : ¬(TopologyByExample.AcyclicSpace (sp0)) :=
  propLogic36 _ _ _ _ _ Shared00.fact77 fact11 («conditional_rule.product-acyclic-contractible-factor» (X := (sp2)) (Y := (unitInterval)))
private theorem fact60 : ¬(TopologyByExample.RationallyAcyclicSpace (sp0)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 fact13 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (sp2)) (Y := (unitInterval)))
private theorem fact61 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp0)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 fact14 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (sp2)) (Y := (unitInterval)))
private theorem fact62 : ¬(TopologyByExample.TorsionFreeHomologySpace (sp0)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 fact10 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (sp2)) (Y := (unitInterval)))
private theorem fact63 : TopologyByExample.EulerCharacteristicZeroSpace (sp0) :=
  propLogic38 _ _ _ _ _ Shared00.fact77 fact12 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (sp2)) (Y := (unitInterval)))
private theorem fact64 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic39 _ _ _ fact15 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp2)) (Y := (unitInterval)))
private theorem fact65 : ¬(DiscreteTopology (sp2)) :=
  have _h121 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition4
  propLogic15 _ _ Shared03.fact10 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact66 : ¬(DiscreteTopology (sp0)) :=
  have _h123 : Nonempty unitInterval := condition53
  propLogic40 _ _ fact65 («conditional_rule.product-discrete-first-factor» (X := (sp2)) (Y := (unitInterval)))
private theorem fact67 : ¬(Subsingleton (sp0)) :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp0)))
private theorem fact68 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h127 : Nonempty (sp2) := condition52
  have _h128 : Nonempty unitInterval := condition53
  propLogic39 _ _ _ fact17 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp2)) (Y := (unitInterval)))
private theorem fact69 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := TopologyByExample.KleinProducts.Sphere.cylinder
private theorem fact70 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp0)))
private theorem fact71 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic41 _ _ _ fact20 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (sp2)) (Y := (unitInterval)))
private theorem fact72 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h135 : Nonempty (sp2) := condition52
  have _h136 : Nonempty unitInterval := condition53
  propLogic39 _ _ _ fact21 («conditional_rule.product-hfpp-reflects» (X := (sp2)) (Y := (unitInterval)))
private theorem fact73 : LocallyCompactSpace (sp2) :=
  propLogic7 _ _ _ Shared03.fact23 Shared02.fact111 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact74 : TopologyByExample.CWComplexSpace (sp0) :=
  propLogic42 _ _ _ _ _ fact22 Shared02.fact127 fact73 («conditional_rule.product-cw-complex-locally-compact» (X := (sp2)) (Y := (unitInterval)))
private theorem fact75 : PreconnectedSpace (sp0) :=
  propLogic41 _ _ _ fact23 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp2)) (Y := (unitInterval)))
private theorem fact76 : CompactSpace (sp0) :=
  propLogic41 _ _ _ fact24 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp2)) (Y := (unitInterval)))
private theorem fact77 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.KleinProducts.Sphere.Stick) := TopologyByExample.KleinProducts.Sphere.asph
private theorem fact78 : ¬(ContractibleSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem fact79 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick) := TopologyByExample.KleinProducts.Sphere.nonabelian
private theorem fact80 : ¬(SimplyConnectedSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogic5 _ _ fact79 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem fact81 : TopologyByExample.CWComplexSpace TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.cw
private theorem fact82 : PreconnectedSpace TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.connected
private theorem fact83 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KleinProducts.Sphere.Stick :=
  propLogic7 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem fact84 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.torsionFree
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty TopologyByExample.KleinProducts.Sphere.Stick := by
  have h153 : Nonempty TopologyByExample.KleinProducts.Sphere.Stick := inferInstance
  exact h153
private theorem fact86 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
  have _h154 : Nonempty TopologyByExample.KleinProducts.Sphere.Stick := condition85
  propLogic23 _ _ _ _ fact83 fact84 fact80 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem fact87 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogic18 _ _ _ fact83 fact79 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem fact88 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinProducts.Sphere.Stick) := TopologyByExample.KleinProducts.Sphere.stickHomology
private theorem fact89 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem fact90 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.stickEuler
private theorem fact91 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogic8 _ _ fact90 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem fact92 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinProducts.Sphere.Stick) := TopologyByExample.KleinProducts.Sphere.stickFirst
private theorem fact93 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinProducts.Sphere.Stick) := TopologyByExample.KleinProducts.Sphere.noFpp
private theorem fact94 : ¬(Subsingleton TopologyByExample.KleinProducts.Sphere.Stick) :=
  have _h163 : Nonempty TopologyByExample.KleinProducts.Sphere.Stick := condition85
  propLogic5 _ _ fact93 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem fact95 : CompactSpace TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.compact
private theorem fact96 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogic25 _ _ _ _ fact81 fact95 fact88 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem fact97 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.KleinProducts.Sphere.Stick) := TopologyByExample.KleinProducts.Sphere.nonhomogeneous
private theorem fact98 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem fact99 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogic2 _ _ fact98 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem fact100 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.orbits
private theorem fact101 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.hfpp
private theorem fact102 : ¬(ContractibleSpace (sp1)) :=
  propLogic12 _ _ _ Shared03.fact7 («conditional_rule.product-contractible» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact103 : ¬(SimplyConnectedSpace (sp1)) :=
  propLogic12 _ _ _ Shared03.fact15 («conditional_rule.product-simply-connected» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition104 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h177 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h177
private theorem fact105 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (sp1)) :=
  have _h176 : Nonempty TopologyByExample.KleinBottle := condition3
  have _h178 : Nonempty TopologyByExample.RealProjectivePlane := condition104
  propLogic12 _ _ _ Shared03.fact5 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact106 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp1)) :=
  have _h181 : Nonempty TopologyByExample.KleinBottle := condition3
  have _h182 : Nonempty TopologyByExample.RealProjectivePlane := condition104
  propLogic12 _ _ _ Shared03.fact17 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact107 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (sp1)) :=
  have _h185 : Nonempty TopologyByExample.KleinBottle := condition3
  have _h186 : Nonempty TopologyByExample.RealProjectivePlane := condition104
  propLogic10 _ _ _ Shared03.fact71 («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact108 : ¬(TopologyByExample.AsphericalSpace (sp1)) :=
  have _h189 : Nonempty TopologyByExample.KleinBottle := condition3
  have _h190 : Nonempty TopologyByExample.RealProjectivePlane := condition104
  propLogic10 _ _ _ Shared03.fact42 («conditional_rule.product-aspherical» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact109 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp1)) :=
  propLogic12 _ _ _ Shared03.fact22 («conditional_rule.product-h-space» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact110 : ¬(TopologyByExample.TorsionFreeHomologySpace (sp1)) := TopologyByExample.KleinProducts.RealProjectivePlane.homology
private theorem fact111 : ¬(TopologyByExample.AcyclicSpace (sp1)) :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (sp1)))
private theorem fact112 : TopologyByExample.EulerCharacteristicZeroSpace (sp1) := TopologyByExample.KleinProducts.RealProjectivePlane.eulerProduct
private theorem fact113 : ¬(TopologyByExample.RationallyAcyclicSpace (sp1)) :=
  propLogic8 _ _ fact112 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (sp1)))
private theorem fact114 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp1)) := TopologyByExample.KleinProducts.RealProjectivePlane.firstHomology
private theorem fact115 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic16 _ _ _ Shared03.fact21 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact116 : ¬(Subsingleton (sp1)) :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (sp1)))
private theorem fact117 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h203 : Nonempty TopologyByExample.KleinBottle := condition3
  have _h204 : Nonempty TopologyByExample.RealProjectivePlane := condition104
  propLogic16 _ _ _ Shared03.fact8 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact118 : TopologyByExample.HomogeneousSpace (sp1) :=
  propLogic11 _ _ _ Shared03.fact18 Shared03.fact64 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact119 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact109 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp1)))
private theorem fact120 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic11 _ _ _ Shared03.fact19 Shared03.fact65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact121 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  have _h213 : Nonempty TopologyByExample.KleinBottle := condition3
  have _h214 : Nonempty TopologyByExample.RealProjectivePlane := condition104
  propLogic16 _ _ _ Shared03.fact20 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact122 : TopologyByExample.CWComplexSpace (sp1) :=
  propLogic13 _ _ _ _ _ Shared03.fact0 Shared03.fact32 Shared03.fact23 («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact123 : PreconnectedSpace (sp1) :=
  propLogic11 _ _ _ Shared03.fact2 Shared03.fact47 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact124 : CompactSpace (sp1) :=
  propLogic11 _ _ _ Shared03.fact1 Shared03.fact33 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.KleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
-- 0000110000010001010: klein-bottle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(ContractibleSpace TopologyByExample.KleinBottle)) ∧ (¬(SimplyConnectedSpace TopologyByExample.KleinBottle)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinBottle)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.KleinBottle)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinBottle) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.KleinBottle) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.KleinBottle)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.KleinBottle)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.KleinBottle)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinBottle)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinBottle)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinBottle) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinBottle)) ∧ (¬(Subsingleton TopologyByExample.KleinBottle)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.KleinBottle)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.KleinBottle) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.KleinBottle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinBottle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinBottle)) := ⟨Shared03.fact7, Shared03.fact15, Shared03.fact5, Shared03.fact17, Shared03.fact13, Shared03.fact3, Shared03.fact22, Shared03.fact6, Shared03.fact24, Shared03.fact14, Shared03.fact4, Shared03.fact11, Shared03.fact21, Shared03.fact9, Shared03.fact8, Shared03.fact18, fact0, Shared03.fact19, Shared03.fact20⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (TopologyByExample.KleinBottle) = (fun i ↦ (165936 : Nat).testBit i.val) :=
  Core.mk_realises 165936 (dec_false Shared03.fact7) (dec_false Shared03.fact15) (dec_false Shared03.fact5) (dec_false Shared03.fact17) (dec_true Shared03.fact13) (dec_true Shared03.fact3) (dec_false Shared03.fact22) (dec_false Shared03.fact6) (dec_false Shared03.fact24) (dec_false Shared03.fact14) (dec_false Shared03.fact4) (dec_true Shared03.fact11) (dec_false Shared03.fact21) (dec_false Shared03.fact9) (dec_false Shared03.fact8) (dec_true Shared03.fact18) (dec_false fact0) (dec_true Shared03.fact19) (dec_false Shared03.fact20)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (165936 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.KleinBottle), inferInstance, ⟨Shared03.fact0, Shared03.fact2, Shared03.fact1⟩, realises48⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.KleinBottle)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.KleinBottle), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared03.fact0), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared03.fact2), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact1)⟩, Core.mk_realises 165936 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact17)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared03.fact13)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr Shared03.fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr Shared03.fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared03.fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr Shared03.fact4)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr Shared03.fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared03.fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr Shared03.fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact8)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr Shared03.fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact0)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared03.fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared03.fact20))⟩
-- 0000100000010001010: klein-bottle-cross-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(ContractibleSpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(Subsingleton (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2))) := ⟨fact1, fact2, fact5, fact6, fact7, fact8, fact9, fact11, fact13, fact14, fact10, fact12, fact15, fact16, fact17, fact18, fact19, fact20, fact21⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) = (fun i ↦ (165904 : Nat).testBit i.val) :=
  Core.mk_realises 165904 (dec_false fact1) (dec_false fact2) (dec_false fact5) (dec_false fact6) (dec_true fact7) (dec_false fact8) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact14) (dec_false fact10) (dec_true fact12) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_false fact19) (dec_true fact20) (dec_false fact21)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (165904 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2), inferInstance, ⟨fact22, fact23, fact24⟩, realises69⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact22), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact23), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact24)⟩, Core.mk_realises 165904 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact21))⟩
-- 0000100000110000011: figure-eight-cross-three-sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(Subsingleton TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) := ⟨fact26, fact28, fact27, fact34, fact32, fact25, fact35, fact37, fact39, fact36, fact40, fact38, fact41, fact42, fact44, fact45, fact47, fact48, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) = (fun i ↦ (396304 : Nat).testBit i.val) :=
  Core.mk_realises 396304 (dec_false fact26) (dec_false fact28) (dec_false fact27) (dec_false fact34) (dec_true fact32) (dec_false fact25) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_false fact36) (dec_true fact40) (dec_true fact38) (dec_false fact41) (dec_false fact42) (dec_false fact44) (dec_false fact45) (dec_false fact47) (dec_true fact48) (dec_true fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (396304 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick), inferInstance, ⟨fact29, fact30, fact43⟩, realises75⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact29), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact30), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact43)⟩, Core.mk_realises 396304 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact47)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact48)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact49))⟩
-- 0000100000010000010: klein-bottle-cross-sphere-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(ContractibleSpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.AsphericalSpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(Subsingleton ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) := ⟨fact50, fact51, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact67, fact68, fact69, fact70, fact71, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval) = (fun i ↦ (133136 : Nat).testBit i.val) :=
  Core.mk_realises 133136 (dec_false fact50) (dec_false fact51) (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_true fact63) (dec_false fact64) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_false fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133136 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval), inferInstance, ⟨fact74, fact75, fact76⟩, realises79⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.KleinBottle × TopologyByExample.EuclSphere 2) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact74), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact75), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact76)⟩, Core.mk_realises 133136 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact70)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact72))⟩
-- 0000100000010000011: klein-bottle-cross-sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(ContractibleSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinProducts.Sphere.Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(Subsingleton TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinProducts.Sphere.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinProducts.Sphere.Stick) := ⟨fact78, fact80, fact79, fact86, fact84, fact77, fact87, fact89, fact91, fact92, fact88, fact90, fact93, fact94, fact96, fact97, fact99, fact100, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.KleinProducts.Sphere.Stick) = (fun i ↦ (395280 : Nat).testBit i.val) :=
  Core.mk_realises 395280 (dec_false fact78) (dec_false fact80) (dec_false fact79) (dec_false fact86) (dec_true fact84) (dec_false fact77) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact92) (dec_false fact88) (dec_true fact90) (dec_false fact93) (dec_false fact94) (dec_false fact96) (dec_false fact97) (dec_false fact99) (dec_true fact100) (dec_true fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (395280 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.KleinProducts.Sphere.Stick), inferInstance, ⟨fact81, fact82, fact95⟩, realises81⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.KleinProducts.Sphere.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.KleinProducts.Sphere.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact81), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact82), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact95)⟩, Core.mk_realises 395280 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact99)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact100)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact101))⟩
-- 0000000000010001010: klein-bottle-cross-rp2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(ContractibleSpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(Subsingleton (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane))) := ⟨fact102, fact103, fact105, fact106, fact107, fact108, fact109, fact111, fact113, fact114, fact110, fact112, fact115, fact116, fact117, fact118, fact119, fact120, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane) = (fun i ↦ (165888 : Nat).testBit i.val) :=
  Core.mk_realises 165888 (dec_false fact102) (dec_false fact103) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact114) (dec_false fact110) (dec_true fact112) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_true fact118) (dec_false fact119) (dec_true fact120) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (165888 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane), inferInstance, ⟨fact122, fact123, fact124⟩, realises85⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.KleinBottle × TopologyByExample.RealProjectivePlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact122), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact123), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact124)⟩, Core.mk_realises 165888 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact119)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact121))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
