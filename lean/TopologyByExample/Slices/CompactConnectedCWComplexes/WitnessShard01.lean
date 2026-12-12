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
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp0 := Circle × TopologyByExample.EuclSphere 2
private theorem fact0 : TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic11 _ _ _ Shared00.fact23 Shared01.fact79 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact1 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic11 _ _ _ Shared02.fact2 Shared01.fact6 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact2 : TopologyByExample.HomogeneousSpace (sp0) :=
  propLogic11 _ _ _ Shared00.fact23 Shared03.fact61 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ Shared00.fact56 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp0)))
private theorem fact4 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTube) := TopologyByExample.Wild.WTube.asph
private theorem fact5 : ¬(ContractibleSpace TopologyByExample.Wild.WTube) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.WTube)))
private theorem fact6 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTube) := TopologyByExample.Wild.WTube.finite
private theorem fact7 : ¬(SimplyConnectedSpace TopologyByExample.Wild.WTube) :=
  propLogic5 _ _ fact6 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WTube)))
private theorem fact8 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.abelian
private theorem fact9 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.torsion
private theorem fact10 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTube) := TopologyByExample.Wild.WTube.hspace
private theorem fact11 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.euler
private theorem fact12 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTube) :=
  propLogic8 _ _ fact11 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WTube)))
private theorem fact13 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTube) :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WTube)))
private theorem fact14 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.cw
private theorem fact15 : PreconnectedSpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.connected
private theorem fact16 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTube) := TopologyByExample.Wild.WTube.fpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition17 : Nonempty TopologyByExample.Wild.WTube := by
  have h19 : Nonempty TopologyByExample.Wild.WTube := inferInstance
  exact h19
private theorem fact18 : ¬(Subsingleton TopologyByExample.Wild.WTube) :=
  have _h20 : Nonempty TopologyByExample.Wild.WTube := condition17
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTube)))
private theorem fact19 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTube) :=
  propLogic17 _ _ _ _ _ _ fact14 fact15 fact8 fact18 fact7 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.WTube)) (h5 := h5))
private theorem fact20 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.hom
private theorem fact21 : CompactSpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.compact
private theorem fact22 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTube) := TopologyByExample.Wild.WTube.orbits
private theorem fact23 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTube) :=
  propLogic25 _ _ _ _ fact14 fact21 fact22 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTube)))
private theorem fact24 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTube) :=
  propLogic5 _ _ fact22 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTube)))
private theorem fact25 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTube) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.WTube)))
private theorem fact26 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.hfpp
private theorem fact27 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTubeP3) := TopologyByExample.Wild.WTubeP3.asph
private theorem fact28 : ¬(ContractibleSpace TopologyByExample.Wild.WTubeP3) :=
  propLogic5 _ _ fact27 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem fact29 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTubeP3) := TopologyByExample.Wild.WTubeP3.finite
private theorem fact30 : ¬(SimplyConnectedSpace TopologyByExample.Wild.WTubeP3) :=
  propLogic5 _ _ fact29 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem fact31 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTubeP3 := TopologyByExample.Wild.WTubeP3.cw
private theorem fact32 : PreconnectedSpace TopologyByExample.Wild.WTubeP3 := TopologyByExample.Wild.WTubeP3.connected
private theorem fact33 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WTubeP3 :=
  propLogic7 _ _ _ fact31 fact32 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem fact34 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTubeP3 := TopologyByExample.Wild.WTubeP3.hspace
private theorem fact35 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTubeP3 :=
  propLogic1 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem fact36 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTubeP3) := TopologyByExample.Wild.WTubeP3.torsion
private theorem fact37 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTubeP3 := TopologyByExample.Wild.WTubeP3.euler
private theorem fact38 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTubeP3) :=
  propLogic8 _ _ fact37 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem fact39 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTubeP3) :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem fact40 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTubeP3) := TopologyByExample.Wild.WTubeP3.fpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition41 : Nonempty TopologyByExample.Wild.WTubeP3 := by
  have h43 : Nonempty TopologyByExample.Wild.WTubeP3 := inferInstance
  exact h43
private theorem fact42 : ¬(Subsingleton TopologyByExample.Wild.WTubeP3) :=
  have _h44 : Nonempty TopologyByExample.Wild.WTubeP3 := condition41
  propLogic5 _ _ fact40 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem fact43 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTubeP3) :=
  propLogic17 _ _ _ _ _ _ fact31 fact32 fact35 fact42 fact30 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.WTubeP3)) (h5 := h5))
private theorem fact44 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTubeP3) :=
  propLogic21 _ _ _ _ _ _ fact31 fact32 fact35 fact42 fact36 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.Wild.WTubeP3)) (h5 := h5))
private theorem fact45 : CompactSpace TopologyByExample.Wild.WTubeP3 := TopologyByExample.Wild.WTubeP3.compact
private theorem fact46 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTubeP3) := TopologyByExample.Wild.WTubeP3.orbits
private theorem fact47 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTubeP3) :=
  propLogic25 _ _ _ _ fact31 fact45 fact46 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTubeP3) :=
  propLogic5 _ _ fact46 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem fact49 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTubeP3 := TopologyByExample.Wild.WTubeP3.hfpp
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTubeP3) :=
  propLogic33 _ _ _ fact49 fact42 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem fact51 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTubeP3) := TopologyByExample.Wild.PTubeP3.asph
private theorem fact52 : ¬(ContractibleSpace TopologyByExample.Wild.PTubeP3) :=
  propLogic5 _ _ fact51 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem fact53 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTubeP3) := TopologyByExample.Wild.PTubeP3.finite
private theorem fact54 : ¬(SimplyConnectedSpace TopologyByExample.Wild.PTubeP3) :=
  propLogic5 _ _ fact53 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem fact55 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTubeP3 := TopologyByExample.Wild.PTubeP3.cw
private theorem fact56 : PreconnectedSpace TopologyByExample.Wild.PTubeP3 := TopologyByExample.Wild.PTubeP3.connected
private theorem fact57 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PTubeP3 :=
  propLogic7 _ _ _ fact55 fact56 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem fact58 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTubeP3 := TopologyByExample.Wild.PTubeP3.hspace
private theorem fact59 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTubeP3 :=
  propLogic1 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem fact60 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTubeP3) := TopologyByExample.Wild.PTubeP3.torsion
private theorem fact61 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTubeP3 := TopologyByExample.Wild.PTubeP3.euler
private theorem fact62 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTubeP3) :=
  propLogic8 _ _ fact61 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem fact63 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTubeP3) :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem fact64 : ¬(Subsingleton TopologyByExample.Wild.PTubeP3) :=
  propLogic5 _ _ fact51 (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem fact65 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTubeP3) :=
  propLogic17 _ _ _ _ _ _ fact55 fact56 fact59 fact64 fact54 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.PTubeP3)) (h5 := h5))
private theorem fact66 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTubeP3) :=
  propLogic21 _ _ _ _ _ _ fact55 fact56 fact59 fact64 fact60 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.Wild.PTubeP3)) (h5 := h5))
private theorem fact67 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTubeP3) := TopologyByExample.Wild.PTubeP3.hfpp
private theorem fact68 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTubeP3) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem fact69 : CompactSpace TopologyByExample.Wild.PTubeP3 := TopologyByExample.Wild.PTubeP3.compact
private theorem fact70 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTubeP3) := TopologyByExample.Wild.PTubeP3.orbits
private theorem fact71 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTubeP3) :=
  propLogic25 _ _ _ _ fact55 fact69 fact70 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem fact72 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTubeP3) :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem fact73 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Wild.PTubeP3) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem fact74 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTubeP3) :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.Wild.PTubeP3)))
-- 0010001000010001110: circle-cross-rp3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(ContractibleSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(SimplyConnectedSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(Subsingleton (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.RealProjectiveThreeSpace))) := ⟨Shared01.fact22, Shared01.fact49, Shared01.fact11, Shared01.fact34, Shared01.fact52, Shared01.fact15, Shared01.fact45, Shared01.fact13, Shared01.fact12, Shared01.fact54, Shared01.fact53, Shared01.fact32, Shared01.fact44, Shared01.fact50, Shared01.fact28, fact0, fact1, Shared01.fact40, Shared01.fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow (Circle × TopologyByExample.RealProjectiveThreeSpace) = (fun i ↦ (231492 : Nat).testBit i.val) :=
  Core.mk_realises 231492 (dec_false Shared01.fact22) (dec_false Shared01.fact49) (dec_true Shared01.fact11) (dec_false Shared01.fact34) (dec_false Shared01.fact52) (dec_false Shared01.fact15) (dec_true Shared01.fact45) (dec_false Shared01.fact13) (dec_false Shared01.fact12) (dec_false Shared01.fact54) (dec_false Shared01.fact53) (dec_true Shared01.fact32) (dec_false Shared01.fact44) (dec_false Shared01.fact50) (dec_false Shared01.fact28) (dec_true fact0) (dec_true fact1) (dec_true Shared01.fact40) (dec_false Shared01.fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (231492 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × TopologyByExample.RealProjectiveThreeSpace), inferInstance, ⟨Shared01.fact26, Shared01.fact21, Shared01.fact18⟩, realises1⟩
  | let smallEquiv := (equivShrink.{0} (Circle × TopologyByExample.RealProjectiveThreeSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × TopologyByExample.RealProjectiveThreeSpace), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared01.fact26), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared01.fact21), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact18)⟩, Core.mk_realises 231492 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact49)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared01.fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact15)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr Shared01.fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared01.fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr Shared01.fact53)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr Shared01.fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared01.fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr Shared01.fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact28)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact0)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr fact1)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared01.fact47))⟩
-- 0010100000110001010: circle-cross-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(ContractibleSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(SimplyConnectedSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.EuclSphere 2)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(Subsingleton (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.EuclSphere 2))) := ⟨Shared00.fact43, Shared00.fact58, Shared00.fact32, Shared00.fact49, Shared00.fact61, Shared00.fact37, Shared00.fact56, Shared00.fact35, Shared00.fact34, Shared00.fact63, Shared00.fact62, Shared00.fact33, Shared00.fact54, Shared00.fact59, Shared00.fact47, fact2, fact3, Shared00.fact53, Shared00.fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (Circle × TopologyByExample.EuclSphere 2) = (fun i ↦ (166932 : Nat).testBit i.val) :=
  Core.mk_realises 166932 (dec_false Shared00.fact43) (dec_false Shared00.fact58) (dec_true Shared00.fact32) (dec_false Shared00.fact49) (dec_true Shared00.fact61) (dec_false Shared00.fact37) (dec_false Shared00.fact56) (dec_false Shared00.fact35) (dec_false Shared00.fact34) (dec_false Shared00.fact63) (dec_true Shared00.fact62) (dec_true Shared00.fact33) (dec_false Shared00.fact54) (dec_false Shared00.fact59) (dec_false Shared00.fact47) (dec_true fact2) (dec_false fact3) (dec_true Shared00.fact53) (dec_false Shared00.fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (166932 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × TopologyByExample.EuclSphere 2), inferInstance, ⟨Shared00.fact45, Shared00.fact42, Shared00.fact39⟩, realises28⟩
  | let smallEquiv := (equivShrink.{0} (Circle × TopologyByExample.EuclSphere 2)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × TopologyByExample.EuclSphere 2), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared00.fact45), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared00.fact42), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact39)⟩, Core.mk_realises 166932 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact58)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact49)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr Shared00.fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared00.fact63)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr Shared00.fact62)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr Shared00.fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr Shared00.fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact47)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact3)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.fact57))⟩
-- 0010100000110000001: circle-cross-sphere-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(ContractibleSpace TopologyByExample.Wild.WTube)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WTube)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTube) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTube)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTube) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTube)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTube) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTube) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTube)) ∧ (¬(Subsingleton TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTube)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTube) := ⟨fact5, fact7, fact8, fact6, fact9, fact4, fact10, fact13, fact12, fact19, fact20, fact11, fact16, fact18, fact23, fact24, fact25, fact22, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow (TopologyByExample.Wild.WTube) = (fun i ↦ (265236 : Nat).testBit i.val) :=
  Core.mk_realises 265236 (dec_false fact5) (dec_false fact7) (dec_true fact8) (dec_false fact6) (dec_true fact9) (dec_false fact4) (dec_false fact10) (dec_false fact13) (dec_false fact12) (dec_false fact19) (dec_true fact20) (dec_true fact11) (dec_false fact16) (dec_false fact18) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact22) (dec_true fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (265236 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WTube), inferInstance, ⟨fact14, fact15, fact21⟩, realises36⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WTube)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WTube), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact14), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact15), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact21)⟩, Core.mk_realises 265236 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact26))⟩
-- 0010001000010000001: circle-cross-rp3-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(ContractibleSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WTubeP3)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTubeP3) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTubeP3)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTubeP3) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTubeP3)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTubeP3) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTubeP3)) ∧ (¬(Subsingleton TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTubeP3)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTubeP3) := ⟨fact28, fact30, fact35, fact29, fact36, fact27, fact34, fact39, fact38, fact43, fact44, fact37, fact40, fact42, fact47, fact48, fact50, fact46, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow (TopologyByExample.Wild.WTubeP3) = (fun i ↦ (264260 : Nat).testBit i.val) :=
  Core.mk_realises 264260 (dec_false fact28) (dec_false fact30) (dec_true fact35) (dec_false fact29) (dec_false fact36) (dec_false fact27) (dec_true fact34) (dec_false fact39) (dec_false fact38) (dec_false fact43) (dec_false fact44) (dec_true fact37) (dec_false fact40) (dec_false fact42) (dec_false fact47) (dec_false fact48) (dec_false fact50) (dec_false fact46) (dec_true fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (264260 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WTubeP3), inferInstance, ⟨fact31, fact32, fact45⟩, realises39⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WTubeP3)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WTubeP3), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact31), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact32), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact45)⟩, Core.mk_realises 264260 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact49))⟩
-- 0010001000010000000: circle-cross-rp3-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(ContractibleSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PTubeP3)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTubeP3) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTubeP3)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTubeP3) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTubeP3)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTubeP3) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTubeP3)) ∧ (¬(Subsingleton TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTubeP3)) := ⟨fact52, fact54, fact59, fact53, fact60, fact51, fact58, fact63, fact62, fact65, fact66, fact61, fact68, fact64, fact71, fact72, fact74, fact70, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow (TopologyByExample.Wild.PTubeP3) = (fun i ↦ (2116 : Nat).testBit i.val) :=
  Core.mk_realises 2116 (dec_false fact52) (dec_false fact54) (dec_true fact59) (dec_false fact53) (dec_false fact60) (dec_false fact51) (dec_true fact58) (dec_false fact63) (dec_false fact62) (dec_false fact65) (dec_false fact66) (dec_true fact61) (dec_false fact68) (dec_false fact64) (dec_false fact71) (dec_false fact72) (dec_false fact74) (dec_false fact70) (dec_false fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2116 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PTubeP3), inferInstance, ⟨fact55, fact56, fact69⟩, realises59⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PTubeP3)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PTubeP3), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact55), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact56), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact69)⟩, Core.mk_realises 2116 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact67))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
