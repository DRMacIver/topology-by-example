/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessCore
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
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane
private theorem fact0 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ThetaGraph) :=
  propLogic71 _ _ _ _ _ _ _ Shared03.fact79 Shared03.fact85 Shared03.fact80 Shared03.fact86 Shared03.fact98 Shared03.fact90 (fun _ _ _ _ _ h6 ↦ «conditional_rule.cw-compact-connected-dim1-homogeneous-implies-euler-zero» (X := (TopologyByExample.ThetaGraph)) (h6 := h6))
private theorem fact1 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThetaGraph) :=
  propLogic2 _ _ Shared03.fact96 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.ThetaGraph)))
private theorem fact2 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphStick.Cylinder) := TopologyByExample.GraphStick.Cylinder.first
private theorem fact3 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphStick.Cylinder) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem fact4 : ¬(ContractibleSpace TopologyByExample.GraphStick.Cylinder) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem fact5 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder) := TopologyByExample.GraphStick.Cylinder.nonabelian
private theorem fact6 : ¬(SimplyConnectedSpace TopologyByExample.GraphStick.Cylinder) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem fact7 : TopologyByExample.CWComplexSpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.cw
private theorem fact8 : PreconnectedSpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.connected
private theorem fact9 : TopologyByExample.PathPreconnectedSpace TopologyByExample.GraphStick.Cylinder :=
  propLogic7 _ _ _ fact7 fact8 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem fact10 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.torsionFree
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition11 : Nonempty TopologyByExample.GraphStick.Cylinder := by
  have h14 : Nonempty TopologyByExample.GraphStick.Cylinder := inferInstance
  exact h14
private theorem fact12 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder) :=
  have _h15 : Nonempty TopologyByExample.GraphStick.Cylinder := condition11
  propLogic23 _ _ _ _ fact9 fact10 fact6 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem fact13 : TopologyByExample.AsphericalSpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.aspherical
private theorem fact14 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphStick.Cylinder) :=
  propLogic18 _ _ _ fact9 fact5 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem fact15 : CompactSpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.compact
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphStick.Cylinder) := TopologyByExample.GraphStick.Cylinder.noFpp
private theorem fact17 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphStick.Cylinder) :=
  propLogic29 _ _ _ _ fact7 fact15 fact16 (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem fact18 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.homology
private theorem fact19 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphStick.Cylinder) := TopologyByExample.GraphStick.Cylinder.euler
private theorem fact20 : ¬(Subsingleton TopologyByExample.GraphStick.Cylinder) :=
  have _h22 : Nonempty TopologyByExample.GraphStick.Cylinder := condition11
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem fact21 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphStick.Cylinder) := TopologyByExample.GraphStick.Cylinder.dimension
private theorem fact22 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphStick.Cylinder) := TopologyByExample.GraphStick.Cylinder.nonhomogeneous
private theorem fact23 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.GraphStick.Cylinder) :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphStick.Cylinder) :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem fact25 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.finitelyManyOrbits
private theorem fact26 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.hfpp
private theorem fact27 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTheta) := TopologyByExample.Wild.WTheta.first
private theorem fact28 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTheta) :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.Wild.WTheta)))
private theorem fact29 : ¬(ContractibleSpace TopologyByExample.Wild.WTheta) :=
  propLogic5 _ _ fact28 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.Wild.WTheta)))
private theorem fact30 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTheta) := TopologyByExample.Wild.WTheta.abelian
private theorem fact31 : ¬(SimplyConnectedSpace TopologyByExample.Wild.WTheta) :=
  propLogic5 _ _ fact30 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WTheta)))
private theorem fact32 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.cw
private theorem fact33 : PreconnectedSpace TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.connected
private theorem fact34 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WTheta :=
  propLogic7 _ _ _ fact32 fact33 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WTheta)))
private theorem fact35 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition36 : Nonempty TopologyByExample.Wild.WTheta := by
  have h37 : Nonempty TopologyByExample.Wild.WTheta := inferInstance
  exact h37
private theorem fact37 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTheta) :=
  have _h38 : Nonempty TopologyByExample.Wild.WTheta := condition36
  propLogic23 _ _ _ _ fact34 fact35 fact31 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.Wild.WTheta)))
private theorem fact38 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.asph
private theorem fact39 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTheta) :=
  propLogic18 _ _ _ fact34 fact30 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WTheta)))
private theorem fact40 : CompactSpace TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.compact
private theorem fact41 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTheta) := TopologyByExample.Wild.WTheta.fpp
private theorem fact42 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTheta) :=
  propLogic29 _ _ _ _ fact32 fact40 fact41 (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTheta)))
private theorem fact43 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.hom
private theorem fact44 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTheta) := TopologyByExample.Wild.WTheta.euler
private theorem fact45 : ¬(Subsingleton TopologyByExample.Wild.WTheta) :=
  have _h45 : Nonempty TopologyByExample.Wild.WTheta := condition36
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTheta)))
private theorem fact46 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTheta) := TopologyByExample.Wild.WTheta.orbits
private theorem fact47 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTheta) :=
  propLogic25 _ _ _ _ fact32 fact40 fact46 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTheta)))
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTheta) :=
  propLogic5 _ _ fact46 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTheta)))
private theorem fact49 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.hfpp
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTheta) :=
  propLogic33 _ _ _ fact49 fact45 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Wild.WTheta)))
private theorem fact51 : ¬(ContractibleSpace (sp0)) :=
  propLogic72 _ _ _ Shared03.fact49 («conditional_rule.product-contractible» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact52 : ¬(SimplyConnectedSpace (sp0)) :=
  propLogic72 _ _ _ Shared03.fact72 («conditional_rule.product-simply-connected» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition53 : Nonempty TopologyByExample.ThetaGraph := by
  have h59 : Nonempty TopologyByExample.ThetaGraph := inferInstance
  exact h59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition54 : Nonempty unitInterval := by
  have h61 : Nonempty unitInterval := inferInstance
  exact h61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := by
  have h60 : Nonempty TopologyByExample.ThetaGraph := condition53
  let : Nonempty TopologyByExample.ThetaGraph := h60
  have h62 : Nonempty unitInterval := condition54
  let : Nonempty unitInterval := h62
  have h58 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := inferInstance
  exact h58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h64 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h64
private theorem fact57 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (sp0)) :=
  have _h63 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := condition55
  have _h65 : Nonempty TopologyByExample.RealProjectivePlane := condition56
  propLogic73 _ _ _ Shared02.fact118 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact58 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp0)) :=
  have _h68 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := condition55
  have _h69 : Nonempty TopologyByExample.RealProjectivePlane := condition56
  propLogic73 _ _ _ Shared02.fact135 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact59 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (sp0)) :=
  have _h72 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := condition55
  have _h73 : Nonempty TopologyByExample.RealProjectivePlane := condition56
  propLogic72 _ _ _ Shared03.fact71 («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact60 : ¬(TopologyByExample.AsphericalSpace (sp0)) :=
  have _h76 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := condition55
  have _h77 : Nonempty TopologyByExample.RealProjectivePlane := condition56
  propLogic72 _ _ _ Shared03.fact42 («conditional_rule.product-aspherical» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact61 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp0)) :=
  propLogic72 _ _ _ Shared03.fact67 («conditional_rule.product-h-space» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact62 : ¬(TopologyByExample.TorsionFreeHomologySpace (sp0)) := TopologyByExample.GraphProducts.RealProjectivePlane.homology
private theorem fact63 : ¬(TopologyByExample.AcyclicSpace (sp0)) :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (sp0)))
private theorem fact64 : TopologyByExample.CWComplexSpace (sp0) :=
  propLogic74 _ _ _ _ _ Shared02.fact129 Shared03.fact32 Shared03.fact34 («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact65 : CompactSpace (sp0) :=
  propLogic1 _ _ _ Shared02.fact121 Shared03.fact33 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact66 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic75 _ _ _ Shared02.fact141 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact67 : ¬(TopologyByExample.RationallyAcyclicSpace (sp0)) :=
  propLogic29 _ _ _ _ fact64 fact65 fact66 (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (sp0)))
private theorem fact68 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp0)) := TopologyByExample.GraphProducts.RealProjectivePlane.firstHomology
private theorem fact69 : ¬(TopologyByExample.EulerCharacteristicZeroSpace (sp0)) := TopologyByExample.GraphProducts.RealProjectivePlane.euler
private theorem fact70 : ¬(Subsingleton (sp0)) :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (sp0)))
private theorem fact71 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h94 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := condition55
  have _h95 : Nonempty TopologyByExample.RealProjectivePlane := condition56
  propLogic76 _ _ _ Shared03.fact51 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact72 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := TopologyByExample.GraphProducts.RealProjectivePlane.nonhomogeneous
private theorem fact73 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp0)))
private theorem fact74 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic1 _ _ _ Shared02.fact138 Shared03.fact65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact75 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h102 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := condition55
  have _h103 : Nonempty TopologyByExample.RealProjectivePlane := condition56
  propLogic75 _ _ _ Shared02.fact142 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact76 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ Shared02.fact125 Shared03.fact47 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact77 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTheta) := TopologyByExample.Wild.PTheta.first
private theorem fact78 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTheta) :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact79 : ¬(ContractibleSpace TopologyByExample.Wild.PTheta) :=
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact80 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTheta) := TopologyByExample.Wild.PTheta.abelian
private theorem fact81 : ¬(SimplyConnectedSpace TopologyByExample.Wild.PTheta) :=
  propLogic5 _ _ fact80 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact82 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTheta := TopologyByExample.Wild.PTheta.cw
private theorem fact83 : PreconnectedSpace TopologyByExample.Wild.PTheta := TopologyByExample.Wild.PTheta.connected
private theorem fact84 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PTheta :=
  propLogic7 _ _ _ fact82 fact83 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact85 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTheta := TopologyByExample.Wild.PTheta.torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition86 : Nonempty TopologyByExample.Wild.PTheta := by
  have h116 : Nonempty TopologyByExample.Wild.PTheta := inferInstance
  exact h116
private theorem fact87 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTheta) :=
  have _h117 : Nonempty TopologyByExample.Wild.PTheta := condition86
  propLogic23 _ _ _ _ fact84 fact85 fact81 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact88 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTheta := TopologyByExample.Wild.PTheta.asph
private theorem fact89 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTheta) :=
  propLogic18 _ _ _ fact84 fact80 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact90 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTheta := TopologyByExample.Wild.PTheta.hom
private theorem fact91 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTheta) :=
  propLogic57 _ _ _ fact90 fact78 (fun _ _ ↦ «conditional_rule.rationally-acyclic-torsion-free-homology-implies-acyclic» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact92 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTheta) := TopologyByExample.Wild.PTheta.euler
private theorem fact93 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTheta) := TopologyByExample.Wild.PTheta.hfpp
private theorem fact94 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTheta) :=
  propLogic2 _ _ fact93 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact95 : ¬(Subsingleton TopologyByExample.Wild.PTheta) :=
  propLogic5 _ _ fact80 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact96 : CompactSpace TopologyByExample.Wild.PTheta := TopologyByExample.Wild.PTheta.compact
private theorem fact97 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTheta) := TopologyByExample.Wild.PTheta.orbits
private theorem fact98 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTheta) :=
  propLogic25 _ _ _ _ fact82 fact96 fact97 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact99 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTheta) :=
  propLogic5 _ _ fact97 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact100 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTheta) :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact101 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.asph
private theorem fact102 : ¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogic5 _ _ fact101 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem fact103 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.nonabelian
private theorem fact104 : ¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogic5 _ _ fact103 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem fact105 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.infiniteGroup
private theorem fact106 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.torsion
private theorem fact107 : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.cw
private theorem fact108 : PreconnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.connected
private theorem fact109 : TopologyByExample.PathPreconnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
  propLogic7 _ _ _ fact107 fact108 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem fact110 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogic18 _ _ _ fact109 fact103 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem fact111 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.homology
private theorem fact112 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogic2 _ _ fact111 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem fact113 : CompactSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.compact
private theorem fact114 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.noFpp
private theorem fact115 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogic29 _ _ _ _ fact107 fact113 fact114 (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem fact116 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.first
private theorem fact117 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.euler
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition118 : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := by
  have h146 : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := inferInstance
  exact h146
private theorem fact119 : ¬(Subsingleton TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  have _h147 : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := condition118
  propLogic5 _ _ fact114 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem fact120 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogic25 _ _ _ _ fact107 fact113 fact111 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem fact121 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.nonhomogeneous
private theorem fact122 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem fact124 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.orbits
private theorem fact125 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.hfpp
-- 0000110000100010010: theta-graph
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(ContractibleSpace TopologyByExample.ThetaGraph)) ∧ (¬(SimplyConnectedSpace TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.ThetaGraph)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThetaGraph) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.ThetaGraph) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.ThetaGraph)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThetaGraph) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ThetaGraph)) ∧ (¬(Subsingleton TopologyByExample.ThetaGraph)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ThetaGraph) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThetaGraph)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThetaGraph) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThetaGraph)) := ⟨Shared03.fact89, Shared03.fact88, Shared03.fact78, Shared03.fact94, Shared03.fact92, Shared03.fact87, Shared03.fact96, Shared03.fact84, Shared03.fact83, Shared03.fact100, Shared03.fact99, Shared03.fact90, Shared03.fact82, Shared03.fact98, Shared03.fact86, fact0, fact1, Shared03.fact95, Shared03.fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.ThetaGraph) = (fun i ↦ (148528 : Nat).testBit i.val) :=
  Core.mk_realises 148528 (dec_false Shared03.fact89) (dec_false Shared03.fact88) (dec_false Shared03.fact78) (dec_false Shared03.fact94) (dec_true Shared03.fact92) (dec_true Shared03.fact87) (dec_false Shared03.fact96) (dec_false Shared03.fact84) (dec_false Shared03.fact83) (dec_false Shared03.fact100) (dec_true Shared03.fact99) (dec_false Shared03.fact90) (dec_false Shared03.fact82) (dec_false Shared03.fact98) (dec_true Shared03.fact86) (dec_false fact0) (dec_false fact1) (dec_true Shared03.fact95) (dec_false Shared03.fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (148528 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ThetaGraph), inferInstance, ⟨Shared03.fact79, Shared03.fact85, Shared03.fact80⟩, realises16⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ThetaGraph)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ThetaGraph), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared03.fact79), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared03.fact85), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact80)⟩, Core.mk_realises 148528 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact94)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared03.fact92)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr Shared03.fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr Shared03.fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared03.fact100)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr Shared03.fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared03.fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr Shared03.fact98)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr Shared03.fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact1)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared03.fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared03.fact81))⟩
-- 0000110000100000011: theta-cylinder-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(ContractibleSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(SimplyConnectedSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.GraphStick.Cylinder) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphStick.Cylinder)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphStick.Cylinder) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphStick.Cylinder)) ∧ (¬(Subsingleton TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphStick.Cylinder)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphStick.Cylinder) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphStick.Cylinder) := ⟨fact4, fact6, fact5, fact12, fact10, fact13, fact14, fact3, fact17, fact2, fact18, fact19, fact16, fact20, fact21, fact22, fact24, fact25, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (TopologyByExample.GraphStick.Cylinder) = (fun i ↦ (394288 : Nat).testBit i.val) :=
  Core.mk_realises 394288 (dec_false fact4) (dec_false fact6) (dec_false fact5) (dec_false fact12) (dec_true fact10) (dec_true fact13) (dec_false fact14) (dec_false fact3) (dec_false fact17) (dec_false fact2) (dec_true fact18) (dec_false fact19) (dec_false fact16) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact24) (dec_true fact25) (dec_true fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (394288 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.GraphStick.Cylinder), inferInstance, ⟨fact7, fact8, fact15⟩, realises19⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.GraphStick.Cylinder)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.GraphStick.Cylinder), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact7), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact8), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact15)⟩, Core.mk_realises 394288 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact25)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact26))⟩
-- 0000110000100000001: theta-cylinder-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(ContractibleSpace TopologyByExample.Wild.WTheta)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTheta)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTheta) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTheta) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTheta)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTheta) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTheta)) ∧ (¬(Subsingleton TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTheta)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTheta) := ⟨fact29, fact31, fact30, fact37, fact35, fact38, fact39, fact28, fact42, fact27, fact43, fact44, fact41, fact45, fact47, fact48, fact50, fact46, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.Wild.WTheta) = (fun i ↦ (263216 : Nat).testBit i.val) :=
  Core.mk_realises 263216 (dec_false fact29) (dec_false fact31) (dec_false fact30) (dec_false fact37) (dec_true fact35) (dec_true fact38) (dec_false fact39) (dec_false fact28) (dec_false fact42) (dec_false fact27) (dec_true fact43) (dec_false fact44) (dec_false fact41) (dec_false fact45) (dec_false fact47) (dec_false fact48) (dec_false fact50) (dec_false fact46) (dec_true fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (263216 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WTheta), inferInstance, ⟨fact32, fact33, fact40⟩, realises40⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WTheta)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WTheta), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact32), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact33), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact40)⟩, Core.mk_realises 263216 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact49))⟩
-- 0000000000000000010: theta-cylinder-cross-rp2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(ContractibleSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(SimplyConnectedSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AsphericalSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AcyclicSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(Subsingleton ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) := ⟨fact51, fact52, fact57, fact58, fact59, fact60, fact61, fact63, fact67, fact68, fact62, fact69, fact66, fact70, fact71, fact72, fact73, fact74, fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane) = (fun i ↦ (131072 : Nat).testBit i.val) :=
  Core.mk_realises 131072 (dec_false fact51) (dec_false fact52) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact63) (dec_false fact67) (dec_false fact68) (dec_false fact62) (dec_false fact69) (dec_false fact66) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact74) (dec_false fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131072 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane), inferInstance, ⟨fact64, fact76, fact65⟩, realises55⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact64), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact76), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact65)⟩, Core.mk_realises 131072 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact75))⟩
-- 0000110000100000000: theta-cylinder-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(ContractibleSpace TopologyByExample.Wild.PTheta)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTheta)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTheta) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTheta) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTheta)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTheta) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTheta)) ∧ (¬(Subsingleton TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTheta)) := ⟨fact79, fact81, fact80, fact87, fact85, fact88, fact89, fact78, fact91, fact77, fact90, fact92, fact94, fact95, fact98, fact99, fact100, fact97, fact93⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow (TopologyByExample.Wild.PTheta) = (fun i ↦ (1072 : Nat).testBit i.val) :=
  Core.mk_realises 1072 (dec_false fact79) (dec_false fact81) (dec_false fact80) (dec_false fact87) (dec_true fact85) (dec_true fact88) (dec_false fact89) (dec_false fact78) (dec_false fact91) (dec_false fact77) (dec_true fact90) (dec_false fact92) (dec_false fact94) (dec_false fact95) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact97) (dec_false fact93)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1072 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PTheta), inferInstance, ⟨fact82, fact83, fact96⟩, realises64⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PTheta)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PTheta), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact82), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact83), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact96)⟩, Core.mk_realises 1072 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact87)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact93))⟩
-- 0000000000000000011: theta-cylinder-cross-rp2-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(Subsingleton TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := ⟨fact102, fact104, fact103, fact105, fact106, fact101, fact110, fact112, fact115, fact116, fact111, fact117, fact114, fact119, fact120, fact121, fact123, fact124, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) = (fun i ↦ (393216 : Nat).testBit i.val) :=
  Core.mk_realises 393216 (dec_false fact102) (dec_false fact104) (dec_false fact103) (dec_false fact105) (dec_false fact106) (dec_false fact101) (dec_false fact110) (dec_false fact112) (dec_false fact115) (dec_false fact116) (dec_false fact111) (dec_false fact117) (dec_false fact114) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact123) (dec_true fact124) (dec_true fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (393216 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick), inferInstance, ⟨fact107, fact108, fact113⟩, realises71⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact107), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact108), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact113)⟩, Core.mk_realises 393216 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact123)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact125))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
