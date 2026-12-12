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
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RealProjectivePlane
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev sp0 := (Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval
private noncomputable abbrev sp1 := (Circle × TopologyByExample.RealProjectivePlane) × unitInterval
private theorem fact0 : TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.ThreeSphere) :=
  propLogic11 _ _ _ Shared00.fact23 Shared01.fact100 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact1 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.ThreeSphere) :=
  propLogic11 _ _ _ Shared02.fact2 Shared02.fact79 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact2 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTube3) := TopologyByExample.Wild.WTube3.asph
private theorem fact3 : ¬(ContractibleSpace TopologyByExample.Wild.WTube3) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.WTube3)))
private theorem fact4 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTube3) := TopologyByExample.Wild.WTube3.finite
private theorem fact5 : ¬(SimplyConnectedSpace TopologyByExample.Wild.WTube3) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WTube3)))
private theorem fact6 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.cw
private theorem fact7 : PreconnectedSpace TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.connected
private theorem fact8 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WTube3 :=
  propLogic7 _ _ _ fact6 fact7 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WTube3)))
private theorem fact9 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.hspace
private theorem fact10 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTube3 :=
  propLogic1 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WTube3)))
private theorem fact11 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.torsion
private theorem fact12 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.euler
private theorem fact13 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTube3) :=
  propLogic8 _ _ fact12 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WTube3)))
private theorem fact14 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTube3) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WTube3)))
private theorem fact15 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTube3) := TopologyByExample.Wild.WTube3.fpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition16 : Nonempty TopologyByExample.Wild.WTube3 := by
  have h19 : Nonempty TopologyByExample.Wild.WTube3 := inferInstance
  exact h19
private theorem fact17 : ¬(Subsingleton TopologyByExample.Wild.WTube3) :=
  have _h20 : Nonempty TopologyByExample.Wild.WTube3 := condition16
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTube3)))
private theorem fact18 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTube3) :=
  propLogic17 _ _ _ _ _ _ fact6 fact7 fact10 fact17 fact5 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.WTube3)) (h5 := h5))
private theorem fact19 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.hom
private theorem fact20 : CompactSpace TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.compact
private theorem fact21 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTube3) := TopologyByExample.Wild.WTube3.orbits
private theorem fact22 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTube3) :=
  propLogic25 _ _ _ _ fact6 fact20 fact21 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTube3)))
private theorem fact23 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTube3) :=
  propLogic5 _ _ fact21 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTube3)))
private theorem fact24 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.hfpp
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTube3) :=
  propLogic33 _ _ _ fact24 fact17 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Wild.WTube3)))
private theorem fact26 : ¬(ContractibleSpace (sp0)) :=
  propLogic34 _ _ _ Shared01.fact22 («conditional_rule.product-contractible» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact27 : ¬(SimplyConnectedSpace (sp0)) :=
  propLogic34 _ _ _ Shared01.fact49 («conditional_rule.product-simply-connected» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition28 : Nonempty Circle := by
  have h35 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition29 : Nonempty TopologyByExample.RealProjectiveThreeSpace := by
  have h37 : Nonempty TopologyByExample.RealProjectiveThreeSpace := inferInstance
  exact h37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition30 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := by
  have h36 : Nonempty Circle := condition28
  let : Nonempty Circle := h36
  have h38 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition29
  let : Nonempty TopologyByExample.RealProjectiveThreeSpace := h38
  have h34 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := inferInstance
  exact h34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition31 : Nonempty unitInterval := by
  have h40 : Nonempty unitInterval := inferInstance
  exact h40
private theorem fact32 : TopologyByExample.AbelianFundamentalGroupSpace (sp0) :=
  have _h39 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition30
  have _h41 : Nonempty unitInterval := condition31
  propLogic35 _ _ _ Shared01.fact11 Shared00.fact79 («conditional_rule.product-abelian-fundamental-group» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact33 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp0)) :=
  have _h44 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition30
  have _h45 : Nonempty unitInterval := condition31
  propLogic34 _ _ _ Shared01.fact34 («conditional_rule.product-finite-fundamental-group» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact34 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (sp0)) :=
  have _h48 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition30
  have _h49 : Nonempty unitInterval := condition31
  propLogic34 _ _ _ Shared01.fact52 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact35 : ¬(TopologyByExample.AsphericalSpace (sp0)) :=
  have _h52 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition30
  have _h53 : Nonempty unitInterval := condition31
  propLogic34 _ _ _ Shared01.fact15 («conditional_rule.product-aspherical» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact36 : TopologyByExample.AdmitsHSpaceStructure (sp0) :=
  propLogic35 _ _ _ Shared01.fact45 Shared00.fact91 («conditional_rule.product-h-space» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact37 : ¬(TopologyByExample.AcyclicSpace (sp0)) :=
  propLogic36 _ _ _ _ _ Shared00.fact77 Shared01.fact13 («conditional_rule.product-acyclic-contractible-factor» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact38 : ¬(TopologyByExample.RationallyAcyclicSpace (sp0)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared01.fact12 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact39 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp0)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared01.fact54 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact40 : ¬(TopologyByExample.TorsionFreeHomologySpace (sp0)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared01.fact53 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact41 : TopologyByExample.EulerCharacteristicZeroSpace (sp0) :=
  propLogic38 _ _ _ _ _ Shared00.fact77 Shared01.fact32 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact42 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic39 _ _ _ Shared01.fact44 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact43 : ¬(DiscreteTopology (sp0)) :=
  have _h71 : Nonempty unitInterval := condition31
  propLogic40 _ _ Shared01.fact31 («conditional_rule.product-discrete-first-factor» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact44 : ¬(Subsingleton (sp0)) :=
  propLogic5 _ _ fact43 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp0)))
private theorem fact45 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h75 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition30
  have _h76 : Nonempty unitInterval := condition31
  propLogic39 _ _ _ Shared01.fact28 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact46 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := TopologyByExample.Cylinders.realProjectiveThreeSpaceCircle
private theorem fact47 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact49 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic41 _ _ _ Shared01.fact40 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact50 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h85 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := condition30
  have _h86 : Nonempty unitInterval := condition31
  propLogic39 _ _ _ Shared01.fact47 («conditional_rule.product-hfpp-reflects» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact51 : LocallyCompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic11 _ _ _ Shared02.fact25 Shared01.fact80 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact52 : TopologyByExample.CWComplexSpace (sp0) :=
  propLogic42 _ _ _ _ _ Shared01.fact26 Shared02.fact127 fact51 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact53 : PreconnectedSpace (sp0) :=
  propLogic41 _ _ _ Shared01.fact21 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact54 : CompactSpace (sp0) :=
  propLogic41 _ _ _ Shared01.fact18 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact55 : ¬(ContractibleSpace (sp1)) :=
  propLogic34 _ _ _ Shared02.fact22 («conditional_rule.product-contractible» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact56 : ¬(SimplyConnectedSpace (sp1)) :=
  propLogic34 _ _ _ Shared02.fact48 («conditional_rule.product-simply-connected» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h103 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition58 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := by
  have h102 : Nonempty Circle := condition28
  let : Nonempty Circle := h102
  have h104 : Nonempty TopologyByExample.RealProjectivePlane := condition57
  let : Nonempty TopologyByExample.RealProjectivePlane := h104
  have h101 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := inferInstance
  exact h101
private theorem fact59 : TopologyByExample.AbelianFundamentalGroupSpace (sp1) :=
  have _h105 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := condition58
  have _h106 : Nonempty unitInterval := condition31
  propLogic35 _ _ _ Shared02.fact8 Shared00.fact79 («conditional_rule.product-abelian-fundamental-group» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact60 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp1)) :=
  have _h109 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := condition58
  have _h110 : Nonempty unitInterval := condition31
  propLogic34 _ _ _ Shared02.fact33 («conditional_rule.product-finite-fundamental-group» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact61 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (sp1)) :=
  have _h113 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := condition58
  have _h114 : Nonempty unitInterval := condition31
  propLogic34 _ _ _ Shared02.fact51 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact62 : ¬(TopologyByExample.AsphericalSpace (sp1)) :=
  have _h117 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := condition58
  have _h118 : Nonempty unitInterval := condition31
  propLogic34 _ _ _ Shared02.fact13 («conditional_rule.product-aspherical» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact63 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp1)) :=
  propLogic34 _ _ _ Shared02.fact44 («conditional_rule.product-h-space» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact64 : ¬(TopologyByExample.AcyclicSpace (sp1)) :=
  propLogic36 _ _ _ _ _ Shared00.fact77 Shared02.fact11 («conditional_rule.product-acyclic-contractible-factor» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact65 : ¬(TopologyByExample.RationallyAcyclicSpace (sp1)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared02.fact10 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact66 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp1)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared02.fact53 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact67 : ¬(TopologyByExample.TorsionFreeHomologySpace (sp1)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 Shared02.fact52 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact68 : TopologyByExample.EulerCharacteristicZeroSpace (sp1) :=
  propLogic38 _ _ _ _ _ Shared00.fact77 Shared02.fact9 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact69 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic39 _ _ _ Shared02.fact42 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact70 : ¬(DiscreteTopology (sp1)) :=
  have _h136 : Nonempty unitInterval := condition31
  propLogic40 _ _ Shared02.fact31 («conditional_rule.product-discrete-first-factor» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact71 : ¬(Subsingleton (sp1)) :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact72 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h140 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := condition58
  have _h141 : Nonempty unitInterval := condition31
  propLogic39 _ _ _ Shared02.fact28 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := TopologyByExample.Cylinders.realProjectivePlaneCircle
private theorem fact74 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp1)))
private theorem fact75 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic41 _ _ _ Shared02.fact39 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact76 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  have _h148 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := condition58
  have _h149 : Nonempty unitInterval := condition31
  propLogic39 _ _ _ Shared02.fact46 («conditional_rule.product-hfpp-reflects» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact77 : LocallyCompactSpace (Circle × TopologyByExample.RealProjectivePlane) :=
  propLogic11 _ _ _ Shared02.fact25 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact78 : TopologyByExample.CWComplexSpace (sp1) :=
  propLogic42 _ _ _ _ _ Shared02.fact26 Shared02.fact127 fact77 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact79 : PreconnectedSpace (sp1) :=
  propLogic41 _ _ _ Shared02.fact20 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact80 : CompactSpace (sp1) :=
  propLogic41 _ _ _ Shared02.fact16 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact81 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTube3) := TopologyByExample.Wild.PTube3.asph
private theorem fact82 : ¬(ContractibleSpace TopologyByExample.Wild.PTube3) :=
  propLogic5 _ _ fact81 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact83 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTube3) := TopologyByExample.Wild.PTube3.finite
private theorem fact84 : ¬(SimplyConnectedSpace TopologyByExample.Wild.PTube3) :=
  propLogic5 _ _ fact83 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact85 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.cw
private theorem fact86 : PreconnectedSpace TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.connected
private theorem fact87 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PTube3 :=
  propLogic7 _ _ _ fact85 fact86 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact88 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.hspace
private theorem fact89 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTube3 :=
  propLogic1 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact90 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.torsion
private theorem fact91 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.euler
private theorem fact92 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTube3) :=
  propLogic8 _ _ fact91 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact93 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTube3) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact94 : ¬(Subsingleton TopologyByExample.Wild.PTube3) :=
  propLogic5 _ _ fact81 (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact95 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTube3) :=
  propLogic17 _ _ _ _ _ _ fact85 fact86 fact89 fact94 fact84 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.PTube3)) (h5 := h5))
private theorem fact96 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.hom
private theorem fact97 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTube3) := TopologyByExample.Wild.PTube3.hfpp
private theorem fact98 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTube3) :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact99 : CompactSpace TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.compact
private theorem fact100 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTube3) := TopologyByExample.Wild.PTube3.orbits
private theorem fact101 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTube3) :=
  propLogic25 _ _ _ _ fact85 fact99 fact100 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact102 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTube3) :=
  propLogic5 _ _ fact100 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact103 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Wild.PTube3) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact104 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTube3) :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.Wild.PTube3)))
-- 0010101000110001110: circle-cross-three-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(ContractibleSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (¬(SimplyConnectedSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.ThreeSphere))) ∧ (¬(Subsingleton (Circle × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.ThreeSphere))) := ⟨Shared02.fact66, Shared02.fact83, Shared02.fact57, Shared02.fact73, Shared02.fact87, Shared02.fact61, Shared02.fact81, Shared02.fact59, Shared02.fact58, Shared02.fact89, Shared02.fact88, Shared02.fact72, Shared02.fact78, Shared02.fact84, Shared02.fact70, fact0, fact1, Shared02.fact77, Shared02.fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow (Circle × TopologyByExample.ThreeSphere) = (fun i ↦ (232532 : Nat).testBit i.val) :=
  Core.mk_realises 232532 (dec_false Shared02.fact66) (dec_false Shared02.fact83) (dec_true Shared02.fact57) (dec_false Shared02.fact73) (dec_true Shared02.fact87) (dec_false Shared02.fact61) (dec_true Shared02.fact81) (dec_false Shared02.fact59) (dec_false Shared02.fact58) (dec_false Shared02.fact89) (dec_true Shared02.fact88) (dec_true Shared02.fact72) (dec_false Shared02.fact78) (dec_false Shared02.fact84) (dec_false Shared02.fact70) (dec_true fact0) (dec_true fact1) (dec_true Shared02.fact77) (dec_false Shared02.fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (232532 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × TopologyByExample.ThreeSphere), inferInstance, ⟨Shared02.fact68, Shared02.fact65, Shared02.fact63⟩, realises2⟩
  | let smallEquiv := (equivShrink.{0} (Circle × TopologyByExample.ThreeSphere)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × TopologyByExample.ThreeSphere), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared02.fact68), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared02.fact65), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact63)⟩, Core.mk_realises 232532 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact83)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared02.fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact73)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared02.fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact61)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr Shared02.fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared02.fact89)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr Shared02.fact88)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr Shared02.fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared02.fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr Shared02.fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact70)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact0)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr fact1)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared02.fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared02.fact82))⟩
-- 0010101000110000001: circle-cross-three-sphere-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(ContractibleSpace TopologyByExample.Wild.WTube3)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WTube3)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTube3) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTube3)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTube3) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTube3)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTube3) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTube3)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTube3)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTube3)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTube3) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTube3) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTube3)) ∧ (¬(Subsingleton TopologyByExample.Wild.WTube3)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTube3)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTube3)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTube3)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTube3)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTube3) := ⟨fact3, fact5, fact10, fact4, fact11, fact2, fact9, fact14, fact13, fact18, fact19, fact12, fact15, fact17, fact22, fact23, fact25, fact21, fact24⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.Wild.WTube3) = (fun i ↦ (265300 : Nat).testBit i.val) :=
  Core.mk_realises 265300 (dec_false fact3) (dec_false fact5) (dec_true fact10) (dec_false fact4) (dec_true fact11) (dec_false fact2) (dec_true fact9) (dec_false fact14) (dec_false fact13) (dec_false fact18) (dec_true fact19) (dec_true fact12) (dec_false fact15) (dec_false fact17) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_false fact21) (dec_true fact24)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (265300 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WTube3), inferInstance, ⟨fact6, fact7, fact20⟩, realises38⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WTube3)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WTube3), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact6), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact7), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact20)⟩, Core.mk_realises 265300 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact24))⟩
-- 0010001000010000010: circle-rp3-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(ContractibleSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.AsphericalSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.AdmitsHSpaceStructure ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.AcyclicSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(Subsingleton ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) := ⟨fact26, fact27, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact44, fact45, fact46, fact48, fact49, fact50⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval) = (fun i ↦ (133188 : Nat).testBit i.val) :=
  Core.mk_realises 133188 (dec_false fact26) (dec_false fact27) (dec_true fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_true fact41) (dec_false fact42) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_true fact49) (dec_false fact50)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133188 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval), inferInstance, ⟨fact52, fact53, fact54⟩, realises53⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact52), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact53), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact54)⟩, Core.mk_realises 133188 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact48)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact50))⟩
-- 0010000000010000010: circle-rp2-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(ContractibleSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AsphericalSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(Subsingleton ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) := ⟨fact55, fact56, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact71, fact72, fact73, fact74, fact75, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval) = (fun i ↦ (133124 : Nat).testBit i.val) :=
  Core.mk_realises 133124 (dec_false fact55) (dec_false fact56) (dec_true fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_false fact69) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_true fact75) (dec_false fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133124 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × TopologyByExample.RealProjectivePlane) × unitInterval), inferInstance, ⟨fact78, fact79, fact80⟩, realises54⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact78), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact79), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact80)⟩, Core.mk_realises 133124 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact74)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact76))⟩
-- 0010101000110000000: circle-cross-three-sphere-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(ContractibleSpace TopologyByExample.Wild.PTube3)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PTube3)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTube3) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTube3)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTube3) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTube3)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTube3) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTube3)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTube3) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTube3) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTube3)) ∧ (¬(Subsingleton TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTube3)) := ⟨fact82, fact84, fact89, fact83, fact90, fact81, fact88, fact93, fact92, fact95, fact96, fact91, fact98, fact94, fact101, fact102, fact104, fact100, fact97⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow (TopologyByExample.Wild.PTube3) = (fun i ↦ (3156 : Nat).testBit i.val) :=
  Core.mk_realises 3156 (dec_false fact82) (dec_false fact84) (dec_true fact89) (dec_false fact83) (dec_true fact90) (dec_false fact81) (dec_true fact88) (dec_false fact93) (dec_false fact92) (dec_false fact95) (dec_true fact96) (dec_true fact91) (dec_false fact98) (dec_false fact94) (dec_false fact101) (dec_false fact102) (dec_false fact104) (dec_false fact100) (dec_false fact97)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3156 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PTube3), inferInstance, ⟨fact85, fact86, fact99⟩, realises65⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PTube3)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PTube3), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact85), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact86), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact99)⟩, Core.mk_realises 3156 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact96)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact97))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
