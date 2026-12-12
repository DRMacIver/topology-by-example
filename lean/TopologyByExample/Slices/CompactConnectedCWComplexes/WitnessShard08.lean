/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessCore
import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessShared01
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
import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
Generated witness proof shard 08 for explicit study spaces.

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
private theorem fact0 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeHomology
private theorem fact1 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact2 : TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_rationallyAcyclic
private theorem fact3 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_trivialFirstHomology
private theorem fact4 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RealProjectivePlane) :=
  propLogic19 _ _ fact2 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact5 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h6 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h6
private theorem fact7 : ¬(Subsingleton TopologyByExample.RealProjectivePlane) :=
  have _h7 : Nonempty TopologyByExample.RealProjectivePlane := condition6
  propLogic5 _ _ Shared03.fact49 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact8 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ Shared03.fact67 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact9 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact10 : ¬(SimplyConnectedSpace TopologyByExample.RP2Stick) := TopologyByExample.RP2Stick.notSimply
private theorem fact11 : ¬(ContractibleSpace TopologyByExample.RP2Stick) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.RP2Stick)))
private theorem fact12 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.abelian
private theorem fact13 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.finite
private theorem fact14 : TopologyByExample.CWComplexSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.cw
private theorem fact15 : PreconnectedSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.connected
private theorem fact16 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RP2Stick :=
  propLogic7 _ _ _ fact14 fact15 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.RP2Stick)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition17 : Nonempty TopologyByExample.RP2Stick := by
  have h18 : Nonempty TopologyByExample.RP2Stick := inferInstance
  exact h18
private theorem fact18 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP2Stick) :=
  have _h19 : Nonempty TopologyByExample.RP2Stick := condition17
  propLogic29 _ _ _ _ fact16 fact13 fact10 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.RP2Stick)))
private theorem fact19 : CompactSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.compact
private theorem fact20 : TopologyByExample.RationallyAcyclicSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.rational
private theorem fact21 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP2Stick) :=
  propLogic19 _ _ fact20 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.RP2Stick)))
private theorem fact22 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RP2Stick) :=
  propLogic62 _ _ _ _ _ _ _ fact14 fact19 fact15 fact12 fact11 fact21 (fun _ _ _ _ _ h6 ↦ «conditional_rule.cw-abelian-aspherical-not-contractible-implies-euler-zero» (X := (TopologyByExample.RP2Stick)) (h6 := h6))
private theorem fact23 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RP2Stick) := TopologyByExample.RP2Stick.noHSpace
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RP2Stick) :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.RP2Stick)))
private theorem fact25 : ¬(Subsingleton TopologyByExample.RP2Stick) :=
  have _h30 : Nonempty TopologyByExample.RP2Stick := condition17
  propLogic5 _ _ fact24 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (TopologyByExample.RP2Stick)))
private theorem fact26 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP2Stick) :=
  propLogic21 _ _ _ _ _ _ fact14 fact15 fact12 fact25 fact18 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.RP2Stick)) (h5 := h5))
private theorem fact27 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.RP2Stick) :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.RP2Stick)))
private theorem fact28 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RP2Stick) :=
  propLogic17 _ _ _ _ _ _ fact14 fact15 fact12 fact25 fact10 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.RP2Stick)) (h5 := h5))
private theorem fact29 : TopologyByExample.FixedPointProperty TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.fpp
private theorem fact30 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RP2Stick) := TopologyByExample.RP2Stick.dimension
private theorem fact31 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RP2Stick) := TopologyByExample.RP2Stick.nonhomogeneous
private theorem fact32 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.finitelyManyOrbits
private theorem fact33 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RP2Stick :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RP2Stick)))
private theorem fact34 : ContractibleSpace TopologyByExample.OscillatingCylinder := TopologyByExample.OscillatingCylinder.contractible
private theorem fact35 : SimplyConnectedSpace TopologyByExample.OscillatingCylinder :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact36 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.OscillatingCylinder :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact37 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.OscillatingCylinder :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact38 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.OscillatingCylinder :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact39 : TopologyByExample.AsphericalSpace TopologyByExample.OscillatingCylinder :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact40 : TopologyByExample.CWComplexSpace TopologyByExample.OscillatingCylinder := TopologyByExample.OscillatingCylinder.cw
private theorem fact41 : CompactSpace TopologyByExample.OscillatingCylinder := TopologyByExample.OscillatingCylinder.compact
private theorem fact42 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OscillatingCylinder :=
  propLogic63 _ _ _ _ fact40 fact41 fact34 (fun _ _ _ ↦ «conditional_rule.cw-compact-contractible-implies-h-space» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact43 : TopologyByExample.AcyclicSpace TopologyByExample.OscillatingCylinder :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact44 : TopologyByExample.RationallyAcyclicSpace TopologyByExample.OscillatingCylinder :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact45 : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.OscillatingCylinder :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact46 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.OscillatingCylinder :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact47 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.OscillatingCylinder) :=
  propLogic19 _ _ fact44 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact48 : TopologyByExample.FixedPointProperty TopologyByExample.OscillatingCylinder :=
  propLogic64 _ _ _ _ fact40 fact41 fact44 (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact49 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OscillatingCylinder) := TopologyByExample.OscillatingCylinder.infinite_orbits
private theorem fact50 : ¬(Subsingleton TopologyByExample.OscillatingCylinder) :=
  propLogic5 _ _ fact49 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact51 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.OscillatingCylinder) :=
  propLogic25 _ _ _ _ fact40 fact41 fact49 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact52 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OscillatingCylinder) :=
  propLogic5 _ _ fact49 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact53 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OscillatingCylinder) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact54 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OscillatingCylinder) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact55 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OscillatingCylinder :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact56 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OscillatingCylinder :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact57 : PreconnectedSpace TopologyByExample.OscillatingCylinder :=
  propLogic3 _ _ fact56 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact58 : ¬(SimplyConnectedSpace TopologyByExample.Wild.WRP2) := TopologyByExample.Wild.WRP2.simply
private theorem fact59 : ¬(ContractibleSpace TopologyByExample.Wild.WRP2) :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact60 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.abelian
private theorem fact61 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.finite
private theorem fact62 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.cw
private theorem fact63 : PreconnectedSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.connected
private theorem fact64 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WRP2 :=
  propLogic7 _ _ _ fact62 fact63 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WRP2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition65 : Nonempty TopologyByExample.Wild.WRP2 := by
  have h83 : Nonempty TopologyByExample.Wild.WRP2 := inferInstance
  exact h83
private theorem fact66 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WRP2) :=
  have _h84 : Nonempty TopologyByExample.Wild.WRP2 := condition65
  propLogic29 _ _ _ _ fact64 fact61 fact58 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact67 : CompactSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.compact
private theorem fact68 : TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.rat
private theorem fact69 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WRP2) :=
  propLogic19 _ _ fact68 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact70 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WRP2) :=
  propLogic62 _ _ _ _ _ _ _ fact62 fact67 fact63 fact60 fact59 fact69 (fun _ _ _ _ _ h6 ↦ «conditional_rule.cw-abelian-aspherical-not-contractible-implies-euler-zero» (X := (TopologyByExample.Wild.WRP2)) (h6 := h6))
private theorem fact71 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP2) := TopologyByExample.Wild.WRP2.hspace
private theorem fact72 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WRP2) := TopologyByExample.Wild.WRP2.orbits
private theorem fact73 : ¬(Subsingleton TopologyByExample.Wild.WRP2) :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact74 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WRP2) :=
  propLogic17 _ _ _ _ _ _ fact62 fact63 fact60 fact73 fact58 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.WRP2)) (h5 := h5))
private theorem fact75 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WRP2) :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact76 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WRP2) :=
  propLogic21 _ _ _ _ _ _ fact62 fact63 fact60 fact73 fact66 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.Wild.WRP2)) (h5 := h5))
private theorem fact77 : TopologyByExample.FixedPointProperty TopologyByExample.Wild.WRP2 :=
  propLogic64 _ _ _ _ fact62 fact67 fact68 (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact78 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WRP2) :=
  propLogic25 _ _ _ _ fact62 fact67 fact72 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact79 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WRP2) :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact80 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WRP2) :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact81 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WRP2 :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.WRP2)))
-- 0011001000010001110: real-projective-three-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(ContractibleSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(SimplyConnectedSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectiveThreeSpace) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RealProjectiveThreeSpace) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(Subsingleton TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectiveThreeSpace) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectiveThreeSpace) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectiveThreeSpace) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectiveThreeSpace)) := ⟨Shared01.fact74, Shared01.fact82, Shared01.fact8, Shared01.fact76, Shared01.fact51, Shared01.fact14, Shared01.fact7, Shared01.fact72, Shared01.fact81, Shared01.fact84, Shared01.fact71, Shared01.fact75, Shared01.fact78, Shared01.fact83, Shared01.fact27, Shared01.fact79, Shared01.fact6, Shared01.fact39, Shared01.fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow (TopologyByExample.RealProjectiveThreeSpace) = (fun i ↦ (231500 : Nat).testBit i.val) :=
  Core.mk_realises 231500 (dec_false Shared01.fact74) (dec_false Shared01.fact82) (dec_true Shared01.fact8) (dec_true Shared01.fact76) (dec_false Shared01.fact51) (dec_false Shared01.fact14) (dec_true Shared01.fact7) (dec_false Shared01.fact72) (dec_false Shared01.fact81) (dec_false Shared01.fact84) (dec_false Shared01.fact71) (dec_true Shared01.fact75) (dec_false Shared01.fact78) (dec_false Shared01.fact83) (dec_false Shared01.fact27) (dec_true Shared01.fact79) (dec_true Shared01.fact6) (dec_true Shared01.fact39) (dec_false Shared01.fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (231500 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.RealProjectiveThreeSpace), inferInstance, ⟨Shared01.fact24, Shared01.fact20, Shared01.fact17⟩, realises9⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.RealProjectiveThreeSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.RealProjectiveThreeSpace), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared01.fact24), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared01.fact20), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact17)⟩, Core.mk_realises 231500 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact82)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared01.fact8)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared01.fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact14)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr Shared01.fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared01.fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr Shared01.fact71)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr Shared01.fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared01.fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr Shared01.fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact27)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr Shared01.fact79)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr Shared01.fact6)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared01.fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared01.fact77))⟩
-- 0011000010001001011: real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(ContractibleSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(SimplyConnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (¬(Subsingleton TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane) := ⟨Shared03.fact49, Shared03.fact72, Shared03.fact27, Shared03.fact58, Shared03.fact71, Shared03.fact42, Shared03.fact67, fact1, fact2, fact3, fact0, fact4, fact5, fact7, Shared03.fact51, Shared03.fact64, fact8, Shared03.fact65, fact9⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (430348 : Nat).testBit i.val) :=
  Core.mk_realises 430348 (dec_false Shared03.fact49) (dec_false Shared03.fact72) (dec_true Shared03.fact27) (dec_true Shared03.fact58) (dec_false Shared03.fact71) (dec_false Shared03.fact42) (dec_false Shared03.fact67) (dec_false fact1) (dec_true fact2) (dec_false fact3) (dec_false fact0) (dec_false fact4) (dec_true fact5) (dec_false fact7) (dec_false Shared03.fact51) (dec_true Shared03.fact64) (dec_false fact8) (dec_true Shared03.fact65) (dec_true fact9)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (430348 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.RealProjectivePlane), inferInstance, ⟨Shared03.fact32, Shared03.fact47, Shared03.fact33⟩, realises22⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.RealProjectivePlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.RealProjectivePlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared03.fact32), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared03.fact47), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact33)⟩, Core.mk_realises 430348 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact72)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared03.fact27)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared03.fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr Shared03.fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact51)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr Shared03.fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact8)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared03.fact65)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact9))⟩
-- 0011000010001000011: real-projective-plane-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(ContractibleSpace TopologyByExample.RP2Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.RP2Stick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP2Stick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP2Stick) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.RP2Stick)) ∧ (TopologyByExample.RationallyAcyclicSpace TopologyByExample.RP2Stick) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP2Stick)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RP2Stick) ∧ (¬(Subsingleton TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RP2Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RP2Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RP2Stick) := ⟨fact11, fact10, fact12, fact13, fact18, fact22, fact23, fact27, fact20, fact28, fact26, fact21, fact29, fact25, fact30, fact31, fact24, fact32, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (TopologyByExample.RP2Stick) = (fun i ↦ (397580 : Nat).testBit i.val) :=
  Core.mk_realises 397580 (dec_false fact11) (dec_false fact10) (dec_true fact12) (dec_true fact13) (dec_false fact18) (dec_false fact22) (dec_false fact23) (dec_false fact27) (dec_true fact20) (dec_false fact28) (dec_false fact26) (dec_false fact21) (dec_true fact29) (dec_false fact25) (dec_false fact30) (dec_false fact31) (dec_false fact24) (dec_true fact32) (dec_true fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (397580 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.RP2Stick), inferInstance, ⟨fact14, fact15, fact19⟩, realises25⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.RP2Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.RP2Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact14), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact15), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact19)⟩, Core.mk_realises 397580 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact12)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact33))⟩
-- 1111111111101000001: oscillating-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (ContractibleSpace TopologyByExample.OscillatingCylinder) ∧ (SimplyConnectedSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.AcyclicSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.RationallyAcyclicSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.OscillatingCylinder) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.OscillatingCylinder)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.OscillatingCylinder) ∧ (¬(Subsingleton TopologyByExample.OscillatingCylinder)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.OscillatingCylinder)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OscillatingCylinder)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OscillatingCylinder)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OscillatingCylinder)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OscillatingCylinder) := ⟨fact34, fact35, fact36, fact37, fact38, fact39, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact50, fact51, fact52, fact54, fact49, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (TopologyByExample.OscillatingCylinder) = (fun i ↦ (268287 : Nat).testBit i.val) :=
  Core.mk_realises 268287 (dec_true fact34) (dec_true fact35) (dec_true fact36) (dec_true fact37) (dec_true fact38) (dec_true fact39) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_true fact45) (dec_true fact46) (dec_false fact47) (dec_true fact48) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact54) (dec_false fact49) (dec_true fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (268287 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OscillatingCylinder), inferInstance, ⟨fact40, fact57, fact41⟩, realises30⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OscillatingCylinder)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OscillatingCylinder), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact40), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact57), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact41)⟩, Core.mk_realises 268287 (dec_true ((TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact37)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact38)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr fact44)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact45)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact55))⟩
-- 0011000010001000001: real-projective-plane-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(ContractibleSpace TopologyByExample.Wild.WRP2)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WRP2)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WRP2) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WRP2) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WRP2)) ∧ (TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WRP2) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WRP2)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.Wild.WRP2) ∧ (¬(Subsingleton TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WRP2)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WRP2) := ⟨fact59, fact58, fact60, fact61, fact66, fact70, fact71, fact75, fact68, fact74, fact76, fact69, fact77, fact73, fact78, fact79, fact80, fact72, fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (TopologyByExample.Wild.WRP2) = (fun i ↦ (266508 : Nat).testBit i.val) :=
  Core.mk_realises 266508 (dec_false fact59) (dec_false fact58) (dec_true fact60) (dec_true fact61) (dec_false fact66) (dec_false fact70) (dec_false fact71) (dec_false fact75) (dec_true fact68) (dec_false fact74) (dec_false fact76) (dec_false fact69) (dec_true fact77) (dec_false fact73) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact72) (dec_true fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266508 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WRP2), inferInstance, ⟨fact62, fact63, fact67⟩, realises32⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WRP2)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WRP2), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact62), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact63), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact67)⟩, Core.mk_realises 266508 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact60)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact75)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact81))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
