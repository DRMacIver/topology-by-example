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
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.Sphere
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane
private noncomputable abbrev sp1 := TopologyByExample.RealProjectiveThreeSpace × unitInterval
private noncomputable abbrev sp2 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
private theorem fact0 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_aspherical
private theorem fact1 : ¬(ContractibleSpace TopologyByExample.RP3Stick) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.RP3Stick)))
private theorem fact2 : ¬(SimplyConnectedSpace TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_simplyConnected
private theorem fact3 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_abelianFundamentalGroup
private theorem fact4 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_finiteFundamentalGroup
private theorem fact5 : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_cwComplexSpace
private theorem fact6 : PreconnectedSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_preconnectedSpace
private theorem fact7 : ¬(Subsingleton TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_subsingleton
private theorem fact8 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) :=
  propLogic65 _ _ _ _ _ _ fact5 fact6 fact4 fact7 fact2 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-finite-torsion-free-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.RP3Stick)) (h5 := h5))
private theorem fact9 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_admitsHSpaceStructure
private theorem fact10 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_eulerCharacteristicZero
private theorem fact11 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.RP3Stick) :=
  propLogic8 _ _ fact10 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.RP3Stick)))
private theorem fact12 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.RP3Stick) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.RP3Stick)))
private theorem fact13 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RP3Stick) :=
  propLogic17 _ _ _ _ _ _ fact5 fact6 fact3 fact7 fact2 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.RP3Stick)) (h5 := h5))
private theorem fact14 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick) :=
  propLogic21 _ _ _ _ _ _ fact5 fact6 fact3 fact7 fact8 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.RP3Stick)) (h5 := h5))
private theorem fact15 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_fixedPointProperty
private theorem fact16 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_dimAtMostOne
private theorem fact17 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_homogeneous
private theorem fact18 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_homeomorphismFixedPointProperty
private theorem fact19 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RP3Stick) :=
  propLogic33 _ _ _ fact18 fact7 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RP3Stick)))
private theorem fact20 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_finitelyManyOrbits
private theorem fact21 : CompactSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_compactSpace
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition23 : Nonempty (sp2) := by
  have h16 : Nonempty (sp2) := TopologyByExample.Sphere.nonempty
  exact h16
private theorem fact24 : ¬(Subsingleton (sp2)) :=
  have _h17 : Nonempty (sp2) := condition23
  propLogic5 _ _ fact22 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (sp2)))
private theorem fact25 : ¬(SimplyConnectedSpace TopologyByExample.Wild.WRP3) := TopologyByExample.Wild.WRP3.simply
private theorem fact26 : ¬(ContractibleSpace TopologyByExample.Wild.WRP3) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.Wild.WRP3)))
private theorem fact27 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.abelian
private theorem fact28 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.finite
private theorem fact29 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.cw
private theorem fact30 : PreconnectedSpace TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.connected
private theorem fact31 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WRP3 :=
  propLogic7 _ _ _ fact29 fact30 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WRP3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty TopologyByExample.Wild.WRP3 := by
  have h24 : Nonempty TopologyByExample.Wild.WRP3 := inferInstance
  exact h24
private theorem fact33 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WRP3) :=
  have _h25 : Nonempty TopologyByExample.Wild.WRP3 := condition32
  propLogic29 _ _ _ _ fact31 fact28 fact25 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.Wild.WRP3)))
private theorem fact34 : CompactSpace TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.compact
private theorem fact35 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WRP3) :=
  propLogic66 _ _ _ _ _ fact29 fact34 fact30 fact33 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-aspherical-implies-torsion-free-pi1» (X := (TopologyByExample.Wild.WRP3)))
private theorem fact36 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.hspace
private theorem fact37 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.euler
private theorem fact38 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WRP3) :=
  propLogic8 _ _ fact37 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WRP3)))
private theorem fact39 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WRP3) :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WRP3)))
private theorem fact40 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WRP3) := TopologyByExample.Wild.WRP3.fpp
private theorem fact41 : ¬(Subsingleton TopologyByExample.Wild.WRP3) :=
  have _h35 : Nonempty TopologyByExample.Wild.WRP3 := condition32
  propLogic5 _ _ fact40 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WRP3)))
private theorem fact42 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WRP3) :=
  propLogic17 _ _ _ _ _ _ fact29 fact30 fact27 fact41 fact25 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.WRP3)) (h5 := h5))
private theorem fact43 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WRP3) :=
  propLogic21 _ _ _ _ _ _ fact29 fact30 fact27 fact41 fact33 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.Wild.WRP3)) (h5 := h5))
private theorem fact44 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WRP3) := TopologyByExample.Wild.WRP3.orbits
private theorem fact45 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WRP3) :=
  propLogic25 _ _ _ _ fact29 fact34 fact44 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP3)))
private theorem fact46 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WRP3) :=
  propLogic5 _ _ fact44 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP3)))
private theorem fact47 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.hfpp
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WRP3) :=
  propLogic33 _ _ _ fact47 fact41 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Wild.WRP3)))
private theorem fact49 : ¬(ContractibleSpace (sp1)) :=
  propLogic12 _ _ _ Shared01.fact74 («conditional_rule.product-contractible» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact50 : ¬(SimplyConnectedSpace (sp1)) :=
  propLogic12 _ _ _ Shared01.fact82 («conditional_rule.product-simply-connected» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty TopologyByExample.RealProjectiveThreeSpace := by
  have h51 : Nonempty TopologyByExample.RealProjectiveThreeSpace := inferInstance
  exact h51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty unitInterval := by
  have h53 : Nonempty unitInterval := inferInstance
  exact h53
private theorem fact53 : TopologyByExample.AbelianFundamentalGroupSpace (sp1) :=
  have _h52 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition51
  have _h54 : Nonempty unitInterval := condition52
  propLogic9 _ _ _ Shared01.fact8 Shared00.fact79 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact54 : TopologyByExample.FiniteFundamentalGroupSpace (sp1) :=
  have _h57 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition51
  have _h58 : Nonempty unitInterval := condition52
  propLogic9 _ _ _ Shared01.fact76 Shared00.fact89 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact55 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (sp1)) :=
  have _h61 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition51
  have _h62 : Nonempty unitInterval := condition52
  propLogic12 _ _ _ Shared01.fact51 («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact56 : ¬(TopologyByExample.AsphericalSpace (sp1)) :=
  have _h65 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition51
  have _h66 : Nonempty unitInterval := condition52
  propLogic12 _ _ _ Shared01.fact14 («conditional_rule.product-aspherical» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact57 : TopologyByExample.AdmitsHSpaceStructure (sp1) :=
  propLogic9 _ _ _ Shared01.fact7 Shared00.fact91 («conditional_rule.product-h-space» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact58 : ¬(TopologyByExample.AcyclicSpace (sp1)) :=
  propLogic43 _ _ _ _ _ Shared00.fact77 Shared01.fact72 («conditional_rule.product-acyclic-contractible-factor» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact59 : ¬(TopologyByExample.RationallyAcyclicSpace (sp1)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 Shared01.fact81 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact60 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp1)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 Shared01.fact84 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact61 : ¬(TopologyByExample.TorsionFreeHomologySpace (sp1)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 Shared01.fact71 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact62 : TopologyByExample.EulerCharacteristicZeroSpace (sp1) :=
  propLogic45 _ _ _ _ _ Shared00.fact77 Shared01.fact75 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact63 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic16 _ _ _ Shared01.fact78 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact64 : ¬(DiscreteTopology TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic26 _ _ _ Shared01.fact20 Shared01.fact83 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact65 : ¬(DiscreteTopology (sp1)) :=
  have _h86 : Nonempty unitInterval := condition52
  propLogic15 _ _ fact64 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact66 : ¬(Subsingleton (sp1)) :=
  propLogic5 _ _ fact65 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact67 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h90 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition51
  have _h91 : Nonempty unitInterval := condition52
  propLogic16 _ _ _ Shared01.fact27 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact68 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := TopologyByExample.Cylinders.realProjectiveThreeSpace
private theorem fact69 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact70 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact71 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic11 _ _ _ Shared01.fact39 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact72 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  have _h100 : Nonempty TopologyByExample.RealProjectiveThreeSpace := condition51
  have _h101 : Nonempty unitInterval := condition52
  propLogic16 _ _ _ Shared01.fact77 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact73 : TopologyByExample.CWComplexSpace (sp1) :=
  propLogic13 _ _ _ _ _ Shared01.fact24 Shared02.fact127 Shared01.fact80 («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact74 : PreconnectedSpace (sp1) :=
  propLogic11 _ _ _ Shared01.fact20 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact75 : CompactSpace (sp1) :=
  propLogic11 _ _ _ Shared01.fact17 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact76 : ¬(SimplyConnectedSpace TopologyByExample.Wild.PRP3) := TopologyByExample.Wild.PRP3.simply
private theorem fact77 : ¬(ContractibleSpace TopologyByExample.Wild.PRP3) :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact78 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.abelian
private theorem fact79 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.finite
private theorem fact80 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.cw
private theorem fact81 : PreconnectedSpace TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.connected
private theorem fact82 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PRP3 :=
  propLogic7 _ _ _ fact80 fact81 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PRP3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty TopologyByExample.Wild.PRP3 := by
  have h114 : Nonempty TopologyByExample.Wild.PRP3 := inferInstance
  exact h114
private theorem fact84 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PRP3) :=
  have _h115 : Nonempty TopologyByExample.Wild.PRP3 := condition83
  propLogic29 _ _ _ _ fact82 fact79 fact76 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact85 : CompactSpace TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.compact
private theorem fact86 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PRP3) :=
  propLogic66 _ _ _ _ _ fact80 fact85 fact81 fact84 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-aspherical-implies-torsion-free-pi1» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact87 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.hspace
private theorem fact88 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.euler
private theorem fact89 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PRP3) :=
  propLogic8 _ _ fact88 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact90 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PRP3) :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact91 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PRP3) := TopologyByExample.Wild.PRP3.orbits
private theorem fact92 : ¬(Subsingleton TopologyByExample.Wild.PRP3) :=
  propLogic5 _ _ fact91 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact93 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PRP3) :=
  propLogic17 _ _ _ _ _ _ fact80 fact81 fact78 fact92 fact76 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.PRP3)) (h5 := h5))
private theorem fact94 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PRP3) :=
  propLogic21 _ _ _ _ _ _ fact80 fact81 fact78 fact92 fact84 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.Wild.PRP3)) (h5 := h5))
private theorem fact95 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PRP3) := TopologyByExample.Wild.PRP3.hfpp
private theorem fact96 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PRP3) :=
  propLogic2 _ _ fact95 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact97 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PRP3) :=
  propLogic25 _ _ _ _ fact80 fact85 fact91 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact98 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PRP3) :=
  propLogic5 _ _ fact91 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact99 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Wild.PRP3) :=
  propLogic2 _ _ fact98 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact100 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PRP3) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact101 : TopologyByExample.HomogeneousSpace (sp0) :=
  propLogic11 _ _ _ Shared03.fact61 Shared03.fact64 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (sp2)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact102 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ Shared03.fact68 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp0)))
-- 0011001000010000011: rp3-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(ContractibleSpace TopologyByExample.RP3Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.RP3Stick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.RP3Stick)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RP3Stick) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP3Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RP3Stick)) ∧ (¬(Subsingleton TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RP3Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RP3Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RP3Stick) := ⟨fact1, fact2, fact3, fact4, fact8, fact0, fact9, fact12, fact11, fact13, fact14, fact10, fact15, fact7, fact16, fact17, fact19, fact20, fact18⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (TopologyByExample.RP3Stick) = (fun i ↦ (395340 : Nat).testBit i.val) :=
  Core.mk_realises 395340 (dec_false fact1) (dec_false fact2) (dec_true fact3) (dec_true fact4) (dec_false fact8) (dec_false fact0) (dec_true fact9) (dec_false fact12) (dec_false fact11) (dec_false fact13) (dec_false fact14) (dec_true fact10) (dec_false fact15) (dec_false fact7) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_true fact20) (dec_true fact18)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (395340 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.RP3Stick), inferInstance, ⟨fact5, fact6, fact21⟩, realises8⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.RP3Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.RP3Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact5), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact6), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact21)⟩, Core.mk_realises 395340 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact3)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact0)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact14)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact18))⟩
-- 0111100001100001010: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (SimplyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AsphericalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.AcyclicSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.TrivialFirstHomologySpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.TorsionFreeHomologySpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(Subsingleton (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) := ⟨Shared02.fact99, Shared03.fact25, Shared03.fact26, Shared03.fact57, Shared02.fact112, Shared02.fact94, Shared02.fact109, Shared02.fact93, Shared02.fact92, Shared02.fact114, Shared02.fact113, Shared02.fact104, Shared03.fact38, fact24, Shared02.fact101, Shared03.fact61, fact22, Shared03.fact62, Shared03.fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (165406 : Nat).testBit i.val) :=
  Core.mk_realises 165406 (dec_false Shared02.fact99) (dec_true Shared03.fact25) (dec_true Shared03.fact26) (dec_true Shared03.fact57) (dec_true Shared02.fact112) (dec_false Shared02.fact94) (dec_false Shared02.fact109) (dec_false Shared02.fact93) (dec_false Shared02.fact92) (dec_true Shared02.fact114) (dec_true Shared02.fact113) (dec_false Shared02.fact104) (dec_false Shared03.fact38) (dec_false fact24) (dec_false Shared02.fact101) (dec_true Shared03.fact61) (dec_false fact22) (dec_true Shared03.fact62) (dec_false Shared03.fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (165406 : Nat).testBit i.val) := by
  first
  | exact ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, ⟨Shared03.fact31, Shared03.fact45, Shared03.fact36⟩, realises23⟩
  | let smallEquiv := (equivShrink.{0} (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared03.fact31), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared03.fact45), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact36)⟩, Core.mk_realises 165406 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact99)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr Shared03.fact25)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared03.fact26)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared03.fact57)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared02.fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr Shared02.fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact92)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr Shared02.fact114)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr Shared02.fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared03.fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact101)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr Shared03.fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared03.fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared03.fact69))⟩
-- 0011001000010000001: real-projective-three-space-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(ContractibleSpace TopologyByExample.Wild.WRP3)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WRP3)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WRP3) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WRP3) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WRP3)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP3) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WRP3)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WRP3) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WRP3)) ∧ (¬(Subsingleton TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WRP3)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WRP3) := ⟨fact26, fact25, fact27, fact28, fact33, fact35, fact36, fact39, fact38, fact42, fact43, fact37, fact40, fact41, fact45, fact46, fact48, fact44, fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow (TopologyByExample.Wild.WRP3) = (fun i ↦ (264268 : Nat).testBit i.val) :=
  Core.mk_realises 264268 (dec_false fact26) (dec_false fact25) (dec_true fact27) (dec_true fact28) (dec_false fact33) (dec_false fact35) (dec_true fact36) (dec_false fact39) (dec_false fact38) (dec_false fact42) (dec_false fact43) (dec_true fact37) (dec_false fact40) (dec_false fact41) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_false fact44) (dec_true fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (264268 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WRP3), inferInstance, ⟨fact29, fact30, fact34⟩, realises34⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WRP3)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WRP3), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact29), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact30), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact34)⟩, Core.mk_realises 264268 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact27)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact47))⟩
-- 0011001000010000010: rp3-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(ContractibleSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.RealProjectiveThreeSpace × unitInterval)) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(Subsingleton (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) := ⟨fact49, fact50, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact66, fact67, fact68, fact70, fact71, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow (TopologyByExample.RealProjectiveThreeSpace × unitInterval) = (fun i ↦ (133196 : Nat).testBit i.val) :=
  Core.mk_realises 133196 (dec_false fact49) (dec_false fact50) (dec_true fact53) (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact70) (dec_true fact71) (dec_false fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133196 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.RealProjectiveThreeSpace × unitInterval), inferInstance, ⟨fact73, fact74, fact75⟩, realises52⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.RealProjectiveThreeSpace × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.RealProjectiveThreeSpace × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact73), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact74), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact75)⟩, Core.mk_realises 133196 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact53)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact70)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact72))⟩
-- 0011001000010000000: real-projective-three-space-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(ContractibleSpace TopologyByExample.Wild.PRP3)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PRP3)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PRP3) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PRP3) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PRP3)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PRP3) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PRP3)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PRP3) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PRP3)) ∧ (¬(Subsingleton TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PRP3)) := ⟨fact77, fact76, fact78, fact79, fact84, fact86, fact87, fact90, fact89, fact93, fact94, fact88, fact96, fact92, fact97, fact98, fact100, fact91, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow (TopologyByExample.Wild.PRP3) = (fun i ↦ (2124 : Nat).testBit i.val) :=
  Core.mk_realises 2124 (dec_false fact77) (dec_false fact76) (dec_true fact78) (dec_true fact79) (dec_false fact84) (dec_false fact86) (dec_true fact87) (dec_false fact90) (dec_false fact89) (dec_false fact93) (dec_false fact94) (dec_true fact88) (dec_false fact96) (dec_false fact92) (dec_false fact97) (dec_false fact98) (dec_false fact100) (dec_false fact91) (dec_false fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2124 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PRP3), inferInstance, ⟨fact80, fact81, fact85⟩, realises62⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PRP3)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PRP3), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact80), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact81), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact85)⟩, Core.mk_realises 2124 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact78)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact87)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact95))⟩
-- 0011000000000001010: sphere-cross-rp2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(ContractibleSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(Subsingleton (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) := ⟨Shared03.fact50, Shared03.fact73, Shared03.fact30, Shared03.fact59, Shared03.fact75, Shared03.fact43, Shared03.fact68, Shared03.fact41, Shared03.fact40, Shared03.fact77, Shared03.fact76, Shared03.fact56, Shared03.fact39, Shared03.fact74, Shared03.fact52, fact101, fact102, Shared03.fact66, Shared03.fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) = (fun i ↦ (163852 : Nat).testBit i.val) :=
  Core.mk_realises 163852 (dec_false Shared03.fact50) (dec_false Shared03.fact73) (dec_true Shared03.fact30) (dec_true Shared03.fact59) (dec_false Shared03.fact75) (dec_false Shared03.fact43) (dec_false Shared03.fact68) (dec_false Shared03.fact41) (dec_false Shared03.fact40) (dec_false Shared03.fact77) (dec_false Shared03.fact76) (dec_false Shared03.fact56) (dec_false Shared03.fact39) (dec_false Shared03.fact74) (dec_false Shared03.fact52) (dec_true fact101) (dec_false fact102) (dec_true Shared03.fact66) (dec_false Shared03.fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (163852 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane), inferInstance, ⟨Shared03.fact35, Shared03.fact48, Shared03.fact37⟩, realises73⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared03.fact35), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared03.fact48), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared03.fact37)⟩, Core.mk_realises 163852 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact73)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared03.fact30)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared03.fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr Shared03.fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared03.fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr Shared03.fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared03.fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr Shared03.fact74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared03.fact52)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared03.fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared03.fact70))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
