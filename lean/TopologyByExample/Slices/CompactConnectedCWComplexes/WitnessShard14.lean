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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ThreeSphere × unitInterval
private theorem fact0 : ¬(ContractibleSpace TopologyByExample.ThreeSphereStick) := TopologyByExample.threeSphereStick_not_contractible
private theorem fact1 : SimplyConnectedSpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_simplyConnected
private theorem fact2 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThreeSphereStick :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.ThreeSphereStick)))
private theorem fact3 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.ThreeSphereStick :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.ThreeSphereStick)))
private theorem fact4 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThreeSphereStick :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.ThreeSphereStick)))
private theorem fact5 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.ThreeSphereStick) := TopologyByExample.threeSphereStick_not_aspherical
private theorem fact6 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_admitsHSpaceStructure
private theorem fact7 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.ThreeSphereStick) :=
  propLogic68 _ _ _ fact1 fact5 (fun _ _ ↦ «conditional_rule.acyclic-simply-connected-implies-aspherical» (X := (TopologyByExample.ThreeSphereStick)))
private theorem fact8 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_eulerCharacteristicZero
private theorem fact9 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.ThreeSphereStick) :=
  propLogic8 _ _ fact8 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.ThreeSphereStick)))
private theorem fact10 : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.ThreeSphereStick :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.ThreeSphereStick)))
private theorem fact11 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_torsionFreeHomology
private theorem fact12 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ThreeSphereStick) := TopologyByExample.threeSphereStick_not_fixedPointProperty
private theorem fact13 : ¬(Subsingleton TopologyByExample.ThreeSphereStick) := TopologyByExample.threeSphereStick_not_subsingleton
private theorem fact14 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ThreeSphereStick) := TopologyByExample.threeSphereStick_not_dimAtMostOne
private theorem fact15 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ThreeSphereStick) := TopologyByExample.threeSphereStick_not_homogeneous
private theorem fact16 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_homeomorphismFixedPointProperty
private theorem fact17 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreeSphereStick) :=
  propLogic33 _ _ _ fact16 fact13 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.ThreeSphereStick)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_finitelyManyOrbits
private theorem fact19 : TopologyByExample.CWComplexSpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_cwComplexSpace
private theorem fact20 : PreconnectedSpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_preconnectedSpace
private theorem fact21 : CompactSpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_compactSpace
private theorem fact22 : ¬(ContractibleSpace TopologyByExample.ThreeSphere) :=
  propLogic5 _ _ Shared02.fact60 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.ThreeSphere)))
private theorem fact23 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.ThreeSphere) :=
  propLogic68 _ _ _ Shared02.fact54 Shared02.fact60 (fun _ _ ↦ «conditional_rule.acyclic-simply-connected-implies-aspherical» (X := (TopologyByExample.ThreeSphere)))
private theorem fact24 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_eulerCharacteristicZero
private theorem fact25 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.ThreeSphere) :=
  propLogic8 _ _ fact24 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.ThreeSphere)))
private theorem fact26 : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.ThreeSphere :=
  propLogic0 _ _ Shared02.fact54 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.ThreeSphere)))
private theorem fact27 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_torsionFreeHomology
private theorem fact28 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ThreeSphere) :=
  propLogic2 _ _ Shared01.fact99 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ThreeSphere)))
private theorem fact29 : ¬(Subsingleton TopologyByExample.ThreeSphere) :=
  propLogic5 _ _ Shared02.fact60 (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (TopologyByExample.ThreeSphere)))
private theorem fact30 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.euler
private theorem fact31 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WThree) :=
  propLogic8 _ _ fact30 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WThree)))
private theorem fact32 : ¬(ContractibleSpace TopologyByExample.Wild.WThree) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WThree)))
private theorem fact33 : SimplyConnectedSpace TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.simply
private theorem fact34 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WThree :=
  propLogic3 _ _ fact33 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WThree)))
private theorem fact35 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WThree :=
  propLogic3 _ _ fact33 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WThree)))
private theorem fact36 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WThree :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.WThree)))
private theorem fact37 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.cw
private theorem fact38 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WThree) :=
  propLogic67 _ _ _ _ fact37 fact33 fact32 (fun _ _ _ ↦ «conditional_rule.cw-simply-connected-aspherical-implies-contractible» (X := (TopologyByExample.Wild.WThree)))
private theorem fact39 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.hspace
private theorem fact40 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WThree) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WThree)))
private theorem fact41 : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WThree :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.Wild.WThree)))
private theorem fact42 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.hom
private theorem fact43 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WThree) := TopologyByExample.Wild.WThree.fpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition44 : Nonempty TopologyByExample.Wild.WThree := by
  have h44 : Nonempty TopologyByExample.Wild.WThree := inferInstance
  exact h44
private theorem fact45 : ¬(Subsingleton TopologyByExample.Wild.WThree) :=
  have _h45 : Nonempty TopologyByExample.Wild.WThree := condition44
  propLogic5 _ _ fact43 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WThree)))
private theorem fact46 : CompactSpace TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.compact
private theorem fact47 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WThree) := TopologyByExample.Wild.WThree.orbits
private theorem fact48 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WThree) :=
  propLogic25 _ _ _ _ fact37 fact46 fact47 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WThree)))
private theorem fact49 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WThree) :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WThree)))
private theorem fact50 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.hfpp
private theorem fact51 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WThree) :=
  propLogic33 _ _ _ fact50 fact45 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Wild.WThree)))
private theorem fact52 : PreconnectedSpace TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.connected
private theorem fact53 : ¬(ContractibleSpace (sp0)) :=
  propLogic12 _ _ _ fact22 («conditional_rule.product-contractible» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact54 : SimplyConnectedSpace (sp0) :=
  propLogic9 _ _ _ Shared02.fact54 Shared00.fact78 («conditional_rule.product-simply-connected» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nonempty TopologyByExample.ThreeSphere := by
  have h58 : Nonempty TopologyByExample.ThreeSphere := inferInstance
  exact h58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty unitInterval := by
  have h60 : Nonempty unitInterval := inferInstance
  exact h60
private theorem fact57 : TopologyByExample.AbelianFundamentalGroupSpace (sp0) :=
  have _h59 : Nonempty TopologyByExample.ThreeSphere := condition55
  have _h61 : Nonempty unitInterval := condition56
  propLogic9 _ _ _ Shared02.fact55 Shared00.fact79 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact58 : TopologyByExample.FiniteFundamentalGroupSpace (sp0) :=
  have _h64 : Nonempty TopologyByExample.ThreeSphere := condition55
  have _h65 : Nonempty unitInterval := condition56
  propLogic9 _ _ _ Shared01.fact94 Shared00.fact89 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact59 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp0) :=
  have _h68 : Nonempty TopologyByExample.ThreeSphere := condition55
  have _h69 : Nonempty unitInterval := condition56
  propLogic9 _ _ _ Shared02.fact86 Shared00.fact92 («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact60 : ¬(TopologyByExample.AsphericalSpace (sp0)) :=
  have _h72 : Nonempty TopologyByExample.ThreeSphere := condition55
  have _h73 : Nonempty unitInterval := condition56
  propLogic12 _ _ _ Shared02.fact60 («conditional_rule.product-aspherical» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact61 : TopologyByExample.AdmitsHSpaceStructure (sp0) :=
  propLogic9 _ _ _ Shared02.fact80 Shared00.fact91 («conditional_rule.product-h-space» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact62 : ¬(TopologyByExample.AcyclicSpace (sp0)) :=
  propLogic43 _ _ _ _ _ Shared00.fact77 fact23 («conditional_rule.product-acyclic-contractible-factor» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact63 : ¬(TopologyByExample.RationallyAcyclicSpace (sp0)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 fact25 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact64 : TopologyByExample.TrivialFirstHomologySpace (sp0) :=
  propLogic45 _ _ _ _ _ Shared00.fact77 fact26 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact65 : TopologyByExample.TorsionFreeHomologySpace (sp0) :=
  propLogic45 _ _ _ _ _ Shared00.fact77 fact27 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact66 : TopologyByExample.EulerCharacteristicZeroSpace (sp0) :=
  propLogic45 _ _ _ _ _ Shared00.fact77 fact24 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact67 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic16 _ _ _ fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact68 : ¬(DiscreteTopology TopologyByExample.ThreeSphere) :=
  propLogic26 _ _ _ Shared02.fact64 fact29 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ThreeSphere)))
private theorem fact69 : ¬(DiscreteTopology (sp0)) :=
  have _h93 : Nonempty unitInterval := condition56
  propLogic15 _ _ fact68 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact70 : ¬(Subsingleton (sp0)) :=
  propLogic5 _ _ fact69 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp0)))
private theorem fact71 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h97 : Nonempty TopologyByExample.ThreeSphere := condition55
  have _h98 : Nonempty unitInterval := condition56
  propLogic16 _ _ _ Shared02.fact69 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact72 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := TopologyByExample.Cylinders.threeSphere
private theorem fact73 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact74 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact75 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic11 _ _ _ Shared02.fact76 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact76 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h107 : Nonempty TopologyByExample.ThreeSphere := condition55
  have _h108 : Nonempty unitInterval := condition56
  propLogic16 _ _ _ Shared01.fact99 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact77 : TopologyByExample.CWComplexSpace (sp0) :=
  propLogic13 _ _ _ _ _ Shared02.fact67 Shared02.fact127 Shared01.fact101 («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact78 : PreconnectedSpace (sp0) :=
  propLogic11 _ _ _ Shared02.fact64 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact79 : CompactSpace (sp0) :=
  propLogic11 _ _ _ Shared02.fact62 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact80 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.euler
private theorem fact81 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PThree) :=
  propLogic8 _ _ fact80 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PThree)))
private theorem fact82 : ¬(ContractibleSpace TopologyByExample.Wild.PThree) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PThree)))
private theorem fact83 : SimplyConnectedSpace TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.simply
private theorem fact84 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PThree :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PThree)))
private theorem fact85 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PThree :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PThree)))
private theorem fact86 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PThree :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.PThree)))
private theorem fact87 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.cw
private theorem fact88 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PThree) :=
  propLogic67 _ _ _ _ fact87 fact83 fact82 (fun _ _ _ ↦ «conditional_rule.cw-simply-connected-aspherical-implies-contractible» (X := (TopologyByExample.Wild.PThree)))
private theorem fact89 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.hspace
private theorem fact90 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PThree) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PThree)))
private theorem fact91 : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PThree :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.Wild.PThree)))
private theorem fact92 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.hom
private theorem fact93 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PThree) := TopologyByExample.Wild.PThree.hfpp
private theorem fact94 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PThree) :=
  propLogic2 _ _ fact93 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PThree)))
private theorem fact95 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PThree) := TopologyByExample.Wild.PThree.orbits
private theorem fact96 : ¬(Subsingleton TopologyByExample.Wild.PThree) :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PThree)))
private theorem fact97 : CompactSpace TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.compact
private theorem fact98 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PThree) :=
  propLogic25 _ _ _ _ fact87 fact97 fact95 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PThree)))
private theorem fact99 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PThree) :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PThree)))
private theorem fact100 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Wild.PThree) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Wild.PThree)))
private theorem fact101 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PThree) :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.Wild.PThree)))
private theorem fact102 : PreconnectedSpace TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.connected
-- 0111101001110000011: three-sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(ContractibleSpace TopologyByExample.ThreeSphereStick)) ∧ (SimplyConnectedSpace TopologyByExample.ThreeSphereStick) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThreeSphereStick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.ThreeSphereStick) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThreeSphereStick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.ThreeSphereStick)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThreeSphereStick) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.ThreeSphereStick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.ThreeSphereStick)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.ThreeSphereStick) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThreeSphereStick) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThreeSphereStick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ThreeSphereStick)) ∧ (¬(Subsingleton TopologyByExample.ThreeSphereStick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ThreeSphereStick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ThreeSphereStick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreeSphereStick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreeSphereStick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreeSphereStick) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact9, fact10, fact11, fact8, fact12, fact13, fact14, fact15, fact17, fact18, fact16⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.ThreeSphereStick) = (fun i ↦ (396894 : Nat).testBit i.val) :=
  Core.mk_realises 396894 (dec_false fact0) (dec_true fact1) (dec_true fact2) (dec_true fact3) (dec_true fact4) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact9) (dec_true fact10) (dec_true fact11) (dec_true fact8) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact17) (dec_true fact18) (dec_true fact16)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (396894 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ThreeSphereStick), inferInstance, ⟨fact19, fact20, fact21⟩, realises11⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ThreeSphereStick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ThreeSphereStick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact19), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact20), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact21)⟩, Core.mk_realises 396894 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact0)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact1)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact2)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact3)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact17)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact16))⟩
-- 0111101001110001110: three-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(ContractibleSpace TopologyByExample.ThreeSphere)) ∧ (SimplyConnectedSpace TopologyByExample.ThreeSphere) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThreeSphere) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.ThreeSphere) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThreeSphere) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThreeSphere) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.ThreeSphere) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThreeSphere) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThreeSphere) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ThreeSphere)) ∧ (¬(Subsingleton TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.ThreeSphere) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreeSphere) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreeSphere) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreeSphere)) := ⟨fact22, Shared02.fact54, Shared02.fact55, Shared01.fact94, Shared02.fact86, Shared02.fact60, Shared02.fact80, fact23, fact25, fact26, fact27, fact24, fact28, fact29, Shared02.fact69, Shared01.fact100, Shared02.fact79, Shared02.fact76, Shared01.fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (TopologyByExample.ThreeSphere) = (fun i ↦ (233054 : Nat).testBit i.val) :=
  Core.mk_realises 233054 (dec_false fact22) (dec_true Shared02.fact54) (dec_true Shared02.fact55) (dec_true Shared01.fact94) (dec_true Shared02.fact86) (dec_false Shared02.fact60) (dec_true Shared02.fact80) (dec_false fact23) (dec_false fact25) (dec_true fact26) (dec_true fact27) (dec_true fact24) (dec_false fact28) (dec_false fact29) (dec_false Shared02.fact69) (dec_true Shared01.fact100) (dec_true Shared02.fact79) (dec_true Shared02.fact76) (dec_false Shared01.fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (233054 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ThreeSphere), inferInstance, ⟨Shared02.fact67, Shared02.fact64, Shared02.fact62⟩, realises12⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ThreeSphere)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ThreeSphere), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared02.fact67), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared02.fact64), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact62)⟩, Core.mk_realises 233054 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr Shared02.fact54)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared02.fact55)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared01.fact94)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared02.fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact60)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr Shared02.fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact26)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact27)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact69)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr Shared01.fact100)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr Shared02.fact79)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared02.fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared01.fact99))⟩
-- 0111101001110000001: three-sphere-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(ContractibleSpace TopologyByExample.Wild.WThree)) ∧ (SimplyConnectedSpace TopologyByExample.Wild.WThree) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WThree) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WThree) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WThree) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WThree)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WThree) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WThree)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WThree)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WThree) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WThree) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WThree) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WThree)) ∧ (¬(Subsingleton TopologyByExample.Wild.WThree)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WThree)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WThree)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WThree)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WThree)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WThree) := ⟨fact32, fact33, fact34, fact35, fact36, fact38, fact39, fact40, fact31, fact41, fact42, fact30, fact43, fact45, fact48, fact49, fact51, fact47, fact50⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow (TopologyByExample.Wild.WThree) = (fun i ↦ (265822 : Nat).testBit i.val) :=
  Core.mk_realises 265822 (dec_false fact32) (dec_true fact33) (dec_true fact34) (dec_true fact35) (dec_true fact36) (dec_false fact38) (dec_true fact39) (dec_false fact40) (dec_false fact31) (dec_true fact41) (dec_true fact42) (dec_true fact30) (dec_false fact43) (dec_false fact45) (dec_false fact48) (dec_false fact49) (dec_false fact51) (dec_false fact47) (dec_true fact50)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (265822 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WThree), inferInstance, ⟨fact37, fact52, fact46⟩, realises33⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WThree)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WThree), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact37), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact52), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact46)⟩, Core.mk_realises 265822 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact33)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact41)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact47)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact50))⟩
-- 0111101001110000010: three-sphere-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(ContractibleSpace (TopologyByExample.ThreeSphere × unitInterval))) ∧ (SimplyConnectedSpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.ThreeSphere × unitInterval))) ∧ (TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.ThreeSphere × unitInterval)) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.ThreeSphere × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.ThreeSphere × unitInterval))) ∧ (TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ThreeSphere × unitInterval))) ∧ (¬(Subsingleton (TopologyByExample.ThreeSphere × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.ThreeSphere × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ThreeSphere × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ThreeSphere × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ThreeSphere × unitInterval))) := ⟨fact53, fact54, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact70, fact71, fact72, fact74, fact75, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (TopologyByExample.ThreeSphere × unitInterval) = (fun i ↦ (134750 : Nat).testBit i.val) :=
  Core.mk_realises 134750 (dec_false fact53) (dec_true fact54) (dec_true fact57) (dec_true fact58) (dec_true fact59) (dec_false fact60) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_true fact64) (dec_true fact65) (dec_true fact66) (dec_false fact67) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact74) (dec_true fact75) (dec_false fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134750 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ThreeSphere × unitInterval), inferInstance, ⟨fact77, fact78, fact79⟩, realises43⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ThreeSphere × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ThreeSphere × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact77), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact78), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact79)⟩, Core.mk_realises 134750 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact57)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact64)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact74)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact76))⟩
-- 0111101001110000000: three-sphere-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(ContractibleSpace TopologyByExample.Wild.PThree)) ∧ (SimplyConnectedSpace TopologyByExample.Wild.PThree) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PThree) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PThree) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PThree) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PThree)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PThree) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PThree)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PThree)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PThree) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PThree) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PThree) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PThree)) ∧ (¬(Subsingleton TopologyByExample.Wild.PThree)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PThree)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PThree)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PThree)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PThree)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PThree)) := ⟨fact82, fact83, fact84, fact85, fact86, fact88, fact89, fact90, fact81, fact91, fact92, fact80, fact94, fact96, fact98, fact99, fact101, fact95, fact93⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (TopologyByExample.Wild.PThree) = (fun i ↦ (3678 : Nat).testBit i.val) :=
  Core.mk_realises 3678 (dec_false fact82) (dec_true fact83) (dec_true fact84) (dec_true fact85) (dec_true fact86) (dec_false fact88) (dec_true fact89) (dec_false fact90) (dec_false fact81) (dec_true fact91) (dec_true fact92) (dec_true fact80) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact99) (dec_false fact101) (dec_false fact95) (dec_false fact93)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3678 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PThree), inferInstance, ⟨fact87, fact102, fact97⟩, realises57⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PThree)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PThree), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact87), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact102), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact97)⟩, Core.mk_realises 3678 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact83)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact84)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact91)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact92)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact93))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
