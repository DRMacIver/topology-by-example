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
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval
private noncomputable abbrev sp1 := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval
private noncomputable abbrev sp2 := TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace
private theorem fact0 : ¬(ContractibleSpace (sp2)) :=
  propLogic10 _ _ _ Shared01.fact74 («conditional_rule.product-contractible» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact1 : ¬(SimplyConnectedSpace (sp2)) :=
  propLogic10 _ _ _ Shared01.fact82 («conditional_rule.product-simply-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h6 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty TopologyByExample.RealProjectiveThreeSpace := by
  have h8 : Nonempty TopologyByExample.RealProjectiveThreeSpace := inferInstance
  exact h8
private theorem fact4 : TopologyByExample.AbelianFundamentalGroupSpace (sp2) :=
  have _h7 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition2
  have _h9 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition3
  propLogic9 _ _ _ Shared03.fact26 Shared01.fact8 («conditional_rule.product-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact5 : TopologyByExample.FiniteFundamentalGroupSpace (sp2) :=
  have _h12 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition2
  have _h13 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition3
  propLogic9 _ _ _ Shared03.fact57 Shared01.fact76 («conditional_rule.product-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact6 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (sp2)) :=
  have _h16 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition2
  have _h17 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition3
  propLogic10 _ _ _ Shared01.fact51 («conditional_rule.product-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact7 : ¬(TopologyByExample.AsphericalSpace (sp2)) :=
  have _h20 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition2
  have _h21 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition3
  propLogic10 _ _ _ Shared01.fact14 («conditional_rule.product-aspherical» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact8 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp2)) :=
  propLogic12 _ _ _ Shared02.fact109 («conditional_rule.product-h-space» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact9 : TopologyByExample.EulerCharacteristicZeroSpace (sp2) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.eulerProduct
private theorem fact10 : ¬(TopologyByExample.RationallyAcyclicSpace (sp2)) :=
  propLogic8 _ _ fact9 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (sp2)))
private theorem fact11 : ¬(TopologyByExample.AcyclicSpace (sp2)) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (sp2)))
private theorem fact12 : TopologyByExample.CWComplexSpace (sp2) :=
  propLogic28 _ _ _ _ _ Shared03.fact31 Shared01.fact24 Shared01.fact80 («conditional_rule.product-cw-complex-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact13 : PreconnectedSpace (sp2) :=
  propLogic11 _ _ _ Shared03.fact45 Shared01.fact20 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact14 : ¬(DiscreteTopology (sp2)) :=
  have _h36 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition3
  propLogic15 _ _ Shared03.fact54 («conditional_rule.product-discrete-first-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact15 : ¬(Subsingleton (sp2)) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact16 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp2)) :=
  propLogic17 _ _ _ _ _ _ fact12 fact13 fact4 fact15 fact1 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (sp2)) (h5 := h5))
private theorem fact17 : ¬(TopologyByExample.TorsionFreeHomologySpace (sp2)) :=
  propLogic21 _ _ _ _ _ _ fact12 fact13 fact4 fact15 fact6 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (sp2)) (h5 := h5))
private theorem fact18 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic14 _ _ _ Shared01.fact78 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact19 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h45 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition2
  have _h46 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition3
  propLogic14 _ _ _ Shared01.fact27 («conditional_rule.product-dim-at-most-one-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact20 : TopologyByExample.HomogeneousSpace (sp2) :=
  propLogic11 _ _ _ Shared03.fact61 Shared01.fact79 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp2)))
private theorem fact22 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic11 _ _ _ Shared03.fact62 Shared01.fact39 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact23 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  have _h55 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition2
  have _h56 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition3
  propLogic14 _ _ _ Shared01.fact77 («conditional_rule.product-hfpp-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact24 : CompactSpace (sp2) :=
  propLogic11 _ _ _ Shared03.fact36 Shared01.fact17 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact25 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := TopologyByExample.SphereManifolds.RealProjectivePlane.asph
private theorem fact26 : ¬(ContractibleSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogic5 _ _ fact25 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem fact27 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := TopologyByExample.SphereManifolds.RealProjectivePlane.torsion
private theorem fact28 : ¬(SimplyConnectedSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem fact29 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.abelian
private theorem fact30 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.finiteGroup
private theorem fact31 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := TopologyByExample.SphereManifolds.RealProjectivePlane.hspace
private theorem fact32 : TopologyByExample.CWComplexSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.cw
private theorem fact33 : CompactSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.compact
private theorem fact34 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := TopologyByExample.SphereManifolds.RealProjectivePlane.noFpp
private theorem fact35 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogic29 _ _ _ _ fact32 fact33 fact34 (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem fact36 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem fact37 : PreconnectedSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.connected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition38 : Nonempty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := by
  have h70 : Nonempty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := inferInstance
  exact h70
private theorem fact39 : ¬(Subsingleton TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  have _h71 : Nonempty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := condition38
  propLogic5 _ _ fact34 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem fact40 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogic17 _ _ _ _ _ _ fact32 fact37 fact29 fact39 fact28 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) (h5 := h5))
private theorem fact41 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogic21 _ _ _ _ _ _ fact32 fact37 fact29 fact39 fact27 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) (h5 := h5))
private theorem fact42 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := TopologyByExample.SphereManifolds.RealProjectivePlane.euler
private theorem fact43 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogic61 _ _ _ _ _ fact32 fact37 fact33 fact25 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem fact44 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := TopologyByExample.SphereManifolds.RealProjectivePlane.nonhomogeneous
private theorem fact45 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem fact46 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.orbits
private theorem fact47 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.hfpp
private theorem fact48 : ¬(ContractibleSpace (sp0)) :=
  propLogic34 _ _ _ fact0 («conditional_rule.product-contractible» (X := (sp2)) (Y := (unitInterval)))
private theorem fact49 : ¬(SimplyConnectedSpace (sp0)) :=
  propLogic34 _ _ _ fact1 («conditional_rule.product-simply-connected» (X := (sp2)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty (sp2) := by
  have h86 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition2
  let : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h86
  have h87 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition3
  let : Nonempty TopologyByExample.RealProjectiveThreeSpace := h87
  have h85 : Nonempty (sp2) := inferInstance
  exact h85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty unitInterval := by
  have h89 : Nonempty unitInterval := inferInstance
  exact h89
private theorem fact52 : TopologyByExample.AbelianFundamentalGroupSpace (sp0) :=
  have _h88 : Nonempty (sp2) := condition50
  have _h90 : Nonempty unitInterval := condition51
  propLogic35 _ _ _ fact4 Shared00.fact79 («conditional_rule.product-abelian-fundamental-group» (X := (sp2)) (Y := (unitInterval)))
private theorem fact53 : TopologyByExample.FiniteFundamentalGroupSpace (sp0) :=
  have _h93 : Nonempty (sp2) := condition50
  have _h94 : Nonempty unitInterval := condition51
  propLogic35 _ _ _ fact5 Shared00.fact89 («conditional_rule.product-finite-fundamental-group» (X := (sp2)) (Y := (unitInterval)))
private theorem fact54 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (sp0)) :=
  have _h97 : Nonempty (sp2) := condition50
  have _h98 : Nonempty unitInterval := condition51
  propLogic34 _ _ _ fact6 («conditional_rule.product-torsion-free-fundamental-group» (X := (sp2)) (Y := (unitInterval)))
private theorem fact55 : ¬(TopologyByExample.AsphericalSpace (sp0)) :=
  have _h101 : Nonempty (sp2) := condition50
  have _h102 : Nonempty unitInterval := condition51
  propLogic34 _ _ _ fact7 («conditional_rule.product-aspherical» (X := (sp2)) (Y := (unitInterval)))
private theorem fact56 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp0)) :=
  propLogic34 _ _ _ fact8 («conditional_rule.product-h-space» (X := (sp2)) (Y := (unitInterval)))
private theorem fact57 : ¬(TopologyByExample.AcyclicSpace (sp0)) :=
  propLogic36 _ _ _ _ _ Shared00.fact77 fact11 («conditional_rule.product-acyclic-contractible-factor» (X := (sp2)) (Y := (unitInterval)))
private theorem fact58 : ¬(TopologyByExample.RationallyAcyclicSpace (sp0)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 fact10 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (sp2)) (Y := (unitInterval)))
private theorem fact59 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp0)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 fact16 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (sp2)) (Y := (unitInterval)))
private theorem fact60 : ¬(TopologyByExample.TorsionFreeHomologySpace (sp0)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 fact17 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (sp2)) (Y := (unitInterval)))
private theorem fact61 : TopologyByExample.EulerCharacteristicZeroSpace (sp0) :=
  propLogic38 _ _ _ _ _ Shared00.fact77 fact9 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (sp2)) (Y := (unitInterval)))
private theorem fact62 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic39 _ _ _ fact18 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp2)) (Y := (unitInterval)))
private theorem fact63 : ¬(DiscreteTopology (sp0)) :=
  have _h120 : Nonempty unitInterval := condition51
  propLogic40 _ _ fact14 («conditional_rule.product-discrete-first-factor» (X := (sp2)) (Y := (unitInterval)))
private theorem fact64 : ¬(Subsingleton (sp0)) :=
  propLogic5 _ _ fact63 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp0)))
private theorem fact65 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h124 : Nonempty (sp2) := condition50
  have _h125 : Nonempty unitInterval := condition51
  propLogic39 _ _ _ fact19 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp2)) (Y := (unitInterval)))
private theorem fact66 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.cylinder
private theorem fact67 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp0)))
private theorem fact68 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic41 _ _ _ fact22 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (sp2)) (Y := (unitInterval)))
private theorem fact69 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h132 : Nonempty (sp2) := condition50
  have _h133 : Nonempty unitInterval := condition51
  propLogic39 _ _ _ fact23 («conditional_rule.product-hfpp-reflects» (X := (sp2)) (Y := (unitInterval)))
private theorem fact70 : LocallyCompactSpace (sp2) :=
  propLogic11 _ _ _ Shared02.fact111 Shared01.fact80 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact71 : TopologyByExample.CWComplexSpace (sp0) :=
  propLogic42 _ _ _ _ _ fact12 Shared02.fact127 fact70 («conditional_rule.product-cw-complex-locally-compact» (X := (sp2)) (Y := (unitInterval)))
private theorem fact72 : PreconnectedSpace (sp0) :=
  propLogic41 _ _ _ fact13 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp2)) (Y := (unitInterval)))
private theorem fact73 : CompactSpace (sp0) :=
  propLogic41 _ _ _ fact24 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp2)) (Y := (unitInterval)))
private theorem fact74 : ¬(ContractibleSpace (sp1)) :=
  propLogic34 _ _ _ Shared03.fact50 («conditional_rule.product-contractible» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact75 : ¬(SimplyConnectedSpace (sp1)) :=
  propLogic34 _ _ _ Shared03.fact73 («conditional_rule.product-simply-connected» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition76 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h150 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := by
  have h149 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition2
  let : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h149
  have h151 : Nonempty TopologyByExample.RealProjectivePlane := condition76
  let : Nonempty TopologyByExample.RealProjectivePlane := h151
  have h148 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := inferInstance
  exact h148
private theorem fact78 : TopologyByExample.AbelianFundamentalGroupSpace (sp1) :=
  have _h152 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := condition77
  have _h153 : Nonempty unitInterval := condition51
  propLogic35 _ _ _ Shared03.fact30 Shared00.fact79 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact79 : TopologyByExample.FiniteFundamentalGroupSpace (sp1) :=
  have _h156 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := condition77
  have _h157 : Nonempty unitInterval := condition51
  propLogic35 _ _ _ Shared03.fact59 Shared00.fact89 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact80 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (sp1)) :=
  have _h160 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := condition77
  have _h161 : Nonempty unitInterval := condition51
  propLogic34 _ _ _ Shared03.fact75 («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact81 : ¬(TopologyByExample.AsphericalSpace (sp1)) :=
  have _h164 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := condition77
  have _h165 : Nonempty unitInterval := condition51
  propLogic34 _ _ _ Shared03.fact43 («conditional_rule.product-aspherical» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact82 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp1)) :=
  propLogic34 _ _ _ Shared03.fact68 («conditional_rule.product-h-space» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact83 : ¬(TopologyByExample.AcyclicSpace (sp1)) :=
  propLogic36 _ _ _ _ _ Shared00.fact77 Shared03.fact41 («conditional_rule.product-acyclic-contractible-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact84 : ¬(TopologyByExample.RationallyAcyclicSpace (sp1)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared03.fact40 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact85 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp1)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared03.fact77 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact86 : ¬(TopologyByExample.TorsionFreeHomologySpace (sp1)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared03.fact76 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact87 : ¬(TopologyByExample.EulerCharacteristicZeroSpace (sp1)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared03.fact56 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact88 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic39 _ _ _ Shared03.fact39 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact89 : ¬(DiscreteTopology (sp1)) :=
  have _h183 : Nonempty unitInterval := condition51
  propLogic40 _ _ Shared03.fact55 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact90 : ¬(Subsingleton (sp1)) :=
  propLogic5 _ _ fact89 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact91 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h187 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := condition77
  have _h188 : Nonempty unitInterval := condition51
  propLogic39 _ _ _ Shared03.fact52 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact92 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := TopologyByExample.SphereManifolds.RealProjectivePlane.cylinder
private theorem fact93 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp1)))
private theorem fact94 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic41 _ _ _ Shared03.fact66 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact95 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  have _h195 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := condition77
  have _h196 : Nonempty unitInterval := condition51
  propLogic39 _ _ _ Shared03.fact70 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact96 : LocallyCompactSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  propLogic11 _ _ _ Shared02.fact111 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact97 : TopologyByExample.CWComplexSpace (sp1) :=
  propLogic42 _ _ _ _ _ Shared03.fact35 Shared02.fact127 fact96 («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact98 : PreconnectedSpace (sp1) :=
  propLogic41 _ _ _ Shared03.fact48 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact99 : CompactSpace (sp1) :=
  propLogic41 _ _ _ Shared03.fact37 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact100 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.asph
private theorem fact101 : ¬(ContractibleSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogic5 _ _ fact100 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem fact102 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.torsion
private theorem fact103 : ¬(SimplyConnectedSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem fact104 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.abelian
private theorem fact105 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.finiteGroup
private theorem fact106 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.hspace
private theorem fact107 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.euler
private theorem fact108 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogic8 _ _ fact107 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem fact109 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem fact110 : TopologyByExample.CWComplexSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.cw
private theorem fact111 : PreconnectedSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.connected
private theorem fact112 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.noFpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nonempty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := by
  have h216 : Nonempty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := inferInstance
  exact h216
private theorem fact114 : ¬(Subsingleton TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  have _h217 : Nonempty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := condition113
  propLogic5 _ _ fact112 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem fact115 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogic17 _ _ _ _ _ _ fact110 fact111 fact104 fact114 fact103 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) (h5 := h5))
private theorem fact116 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogic21 _ _ _ _ _ _ fact110 fact111 fact104 fact114 fact102 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) (h5 := h5))
private theorem fact117 : CompactSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.compact
private theorem fact118 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogic61 _ _ _ _ _ fact110 fact111 fact117 fact100 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem fact119 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.nonhomogeneous
private theorem fact120 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem fact121 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.orbits
private theorem fact122 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.hfpp
-- 0011000000010001010: sphere-cross-rp3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(ContractibleSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(Subsingleton (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) := ⟨fact0, fact1, fact4, fact5, fact6, fact7, fact8, fact11, fact10, fact16, fact17, fact9, fact18, fact15, fact19, fact20, fact21, fact22, fact23⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) = (fun i ↦ (165900 : Nat).testBit i.val) :=
  Core.mk_realises 165900 (dec_false fact0) (dec_false fact1) (dec_true fact4) (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact11) (dec_false fact10) (dec_false fact16) (dec_false fact17) (dec_true fact9) (dec_false fact18) (dec_false fact15) (dec_false fact19) (dec_true fact20) (dec_false fact21) (dec_true fact22) (dec_false fact23)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (165900 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace), inferInstance, ⟨fact12, fact13, fact24⟩, realises74⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact12), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact13), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact24)⟩, Core.mk_realises 165900 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact4)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact21)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact23))⟩
-- 0011000000000000011: sphere-cross-rp2-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(ContractibleSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(Subsingleton TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := ⟨fact26, fact28, fact29, fact30, fact27, fact25, fact31, fact36, fact35, fact40, fact41, fact42, fact34, fact39, fact43, fact44, fact45, fact46, fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) = (fun i ↦ (393228 : Nat).testBit i.val) :=
  Core.mk_realises 393228 (dec_false fact26) (dec_false fact28) (dec_true fact29) (dec_true fact30) (dec_false fact27) (dec_false fact25) (dec_false fact31) (dec_false fact36) (dec_false fact35) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact34) (dec_false fact39) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_true fact46) (dec_true fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (393228 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.SphereManifolds.RealProjectivePlane.Stick), inferInstance, ⟨fact32, fact37, fact33⟩, realises77⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact32), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact37), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact33)⟩, Core.mk_realises 393228 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact29)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact45)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact47))⟩
-- 0011000000010000010: sphere-cross-rp3-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(ContractibleSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.AsphericalSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(Subsingleton ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) := ⟨fact48, fact49, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact64, fact65, fact66, fact67, fact68, fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval) = (fun i ↦ (133132 : Nat).testBit i.val) :=
  Core.mk_realises 133132 (dec_false fact48) (dec_false fact49) (dec_true fact52) (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_true fact61) (dec_false fact62) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_false fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133132 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval), inferInstance, ⟨fact71, fact72, fact73⟩, realises82⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact71), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact72), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact73)⟩, Core.mk_realises 133132 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact52)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact67)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact69))⟩
-- 0011000000000000010: sphere-cross-rp2-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(ContractibleSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AsphericalSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(Subsingleton ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) := ⟨fact74, fact75, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact90, fact91, fact92, fact93, fact94, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval) = (fun i ↦ (131084 : Nat).testBit i.val) :=
  Core.mk_realises 131084 (dec_false fact74) (dec_false fact75) (dec_true fact78) (dec_true fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_true fact94) (dec_false fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131084 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval), inferInstance, ⟨fact97, fact98, fact99⟩, realises83⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact97), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact98), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact99)⟩, Core.mk_realises 131084 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact75)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact78)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact95))⟩
-- 0011000000010000011: sphere-cross-rp3-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(ContractibleSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(Subsingleton TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) := ⟨fact101, fact103, fact104, fact105, fact102, fact100, fact106, fact109, fact108, fact115, fact116, fact107, fact112, fact114, fact118, fact119, fact120, fact121, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) = (fun i ↦ (395276 : Nat).testBit i.val) :=
  Core.mk_realises 395276 (dec_false fact101) (dec_false fact103) (dec_true fact104) (dec_true fact105) (dec_false fact102) (dec_false fact100) (dec_false fact106) (dec_false fact109) (dec_false fact108) (dec_false fact115) (dec_false fact116) (dec_true fact107) (dec_false fact112) (dec_false fact114) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_true fact121) (dec_true fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (395276 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick), inferInstance, ⟨fact110, fact111, fact117⟩, realises84⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact110), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact111), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact117)⟩, Core.mk_realises 395276 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact104)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact120)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact121)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact122))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
