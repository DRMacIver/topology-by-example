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
public import TopologyByExample.Spaces.CWKleinProducts
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWSuspendedPlane
public import TopologyByExample.Spaces.CWSuspendedWild
public import TopologyByExample.Spaces.CWTheta
public import TopologyByExample.Spaces.CWThetaProducts
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsStick
public import TopologyByExample.Spaces.CWThetaProductsSurface
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWedgeLandmarks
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
Generated witness proof shard 12 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ThetaGraph × unitInterval
private theorem fact0 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Tadpole) := TopologyByExample.Tadpole.not_trivialFirstHomologySpace
private theorem fact1 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Tadpole) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.Tadpole)))
private theorem fact2 : ¬(ContractibleSpace TopologyByExample.Tadpole) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.Tadpole)))
private theorem fact3 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Tadpole) := TopologyByExample.Tadpole.not_finiteFundamentalGroupSpace
private theorem fact4 : ¬(SimplyConnectedSpace TopologyByExample.Tadpole) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Tadpole)))
private theorem fact5 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Tadpole := inferInstance
private theorem fact6 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Tadpole := TopologyByExample.Tadpole.admitsHSpaceStructure
private theorem fact7 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Tadpole :=
  propLogic1 _ _ _ fact5 fact6 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Tadpole)))
private theorem fact8 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.torsionFreeFundamentalGroupSpace
private theorem fact9 : TopologyByExample.AsphericalSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.asphericalSpace
private theorem fact10 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.eulerCharacteristicZeroSpace
private theorem fact11 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Tadpole) :=
  propLogic8 _ _ fact10 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Tadpole)))
private theorem fact12 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.torsionFreeHomologySpace
private theorem fact13 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Tadpole) := TopologyByExample.Tadpole.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nonempty TopologyByExample.Tadpole := by
  have h12 : Nonempty TopologyByExample.Tadpole := inferInstance
  exact h12
private theorem fact15 : ¬(Subsingleton TopologyByExample.Tadpole) :=
  have _h13 : Nonempty TopologyByExample.Tadpole := condition14
  propLogic5 _ _ fact13 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Tadpole)))
private theorem fact16 : TopologyByExample.DimAtMostOneSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.dimAtMostOneSpace
private theorem fact17 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Tadpole) := TopologyByExample.Tadpole.not_homogeneousSpace
private theorem fact18 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Tadpole) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Tadpole)))
private theorem fact19 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Tadpole) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.Tadpole)))
private theorem fact20 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.finitelyManyOrbitsSpace
private theorem fact21 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Tadpole := TopologyByExample.Tadpole.homeomorphismFixedPointProperty
private theorem fact22 : TopologyByExample.CWComplexSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.cwComplexSpace
private theorem fact23 : PreconnectedSpace TopologyByExample.Tadpole :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Tadpole)))
private theorem fact24 : CompactSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.compactSpace
private theorem fact25 : ¬(ContractibleSpace (sp0)) :=
  propLogic12 _ _ _ Shared03.fact89 («conditional_rule.product-contractible» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem fact26 : ¬(SimplyConnectedSpace (sp0)) :=
  propLogic12 _ _ _ Shared03.fact88 («conditional_rule.product-simply-connected» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition27 : Nonempty TopologyByExample.ThetaGraph := by
  have h26 : Nonempty TopologyByExample.ThetaGraph := inferInstance
  exact h26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition28 : Nonempty unitInterval := by
  have h28 : Nonempty unitInterval := inferInstance
  exact h28
private theorem fact29 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp0) :=
  have _h27 : Nonempty TopologyByExample.ThetaGraph := condition27
  have _h29 : Nonempty unitInterval := condition28
  propLogic9 _ _ _ Shared03.fact92 Shared00.fact92 («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem fact30 : TopologyByExample.AsphericalSpace (sp0) :=
  have _h32 : Nonempty TopologyByExample.ThetaGraph := condition27
  have _h33 : Nonempty unitInterval := condition28
  propLogic9 _ _ _ Shared03.fact87 Shared00.fact81 («conditional_rule.product-aspherical» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem fact31 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp0)) :=
  propLogic12 _ _ _ Shared03.fact96 («conditional_rule.product-h-space» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem fact32 : ¬(TopologyByExample.AcyclicSpace (sp0)) :=
  propLogic43 _ _ _ _ _ Shared00.fact77 Shared03.fact84 («conditional_rule.product-acyclic-contractible-factor» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem fact33 : ¬(TopologyByExample.RationallyAcyclicSpace (sp0)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 Shared03.fact83 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem fact34 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp0)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 Shared03.fact100 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem fact35 : TopologyByExample.TorsionFreeHomologySpace (sp0) :=
  propLogic45 _ _ _ _ _ Shared00.fact77 Shared03.fact99 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem fact36 : ¬(TopologyByExample.EulerCharacteristicZeroSpace (sp0)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 Shared03.fact90 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem fact37 : ¬(DiscreteTopology TopologyByExample.ThetaGraph) :=
  propLogic26 _ _ _ Shared03.fact85 Shared03.fact98 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ThetaGraph)))
private theorem fact38 : ¬(DiscreteTopology (sp0)) :=
  have _h51 : Nonempty unitInterval := condition28
  propLogic15 _ _ fact37 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem fact39 : ¬(Subsingleton (sp0)) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp0)))
private theorem fact40 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) := TopologyByExample.CWComplexes.theta_interval_not_dimAtMostOne
private theorem fact41 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := TopologyByExample.CWComplexes.theta_interval_not_homogeneous
private theorem fact42 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp0)))
private theorem fact43 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereStick) := TopologyByExample.SphereStick.notRational
private theorem fact44 : ¬(ContractibleSpace TopologyByExample.SphereStick) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.SphereStick)))
private theorem fact45 : SimplyConnectedSpace TopologyByExample.SphereStick := TopologyByExample.SphereStick.simply
private theorem fact46 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereStick :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.SphereStick)))
private theorem fact47 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereStick :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.SphereStick)))
private theorem fact48 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereStick :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.SphereStick)))
private theorem fact49 : TopologyByExample.CWComplexSpace TopologyByExample.SphereStick := TopologyByExample.SphereStick.cw
private theorem fact50 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereStick) :=
  propLogic67 _ _ _ _ fact49 fact45 fact44 (fun _ _ _ ↦ «conditional_rule.cw-simply-connected-aspherical-implies-contractible» (X := (TopologyByExample.SphereStick)))
private theorem fact51 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereStick) := TopologyByExample.SphereStick.noHSpace
private theorem fact52 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereStick) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.SphereStick)))
private theorem fact53 : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereStick :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.SphereStick)))
private theorem fact54 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereStick := TopologyByExample.SphereStick.torsionFree
private theorem fact55 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereStick) := TopologyByExample.SphereStick.euler
private theorem fact56 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereStick) := TopologyByExample.SphereStick.noFpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty TopologyByExample.SphereStick := by
  have h71 : Nonempty TopologyByExample.SphereStick := inferInstance
  exact h71
private theorem fact58 : ¬(Subsingleton TopologyByExample.SphereStick) :=
  have _h72 : Nonempty TopologyByExample.SphereStick := condition57
  propLogic5 _ _ fact56 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.SphereStick)))
private theorem fact59 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereStick) := TopologyByExample.SphereStick.dimension
private theorem fact60 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereStick) := TopologyByExample.SphereStick.nonhomogeneous
private theorem fact61 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereStick) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.SphereStick)))
private theorem fact62 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereStick := TopologyByExample.SphereStick.finitelyManyOrbits
private theorem fact63 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereStick := TopologyByExample.SphereStick.hfpp
private theorem fact64 : PreconnectedSpace TopologyByExample.SphereStick := TopologyByExample.SphereStick.connected
private theorem fact65 : CompactSpace TopologyByExample.SphereStick := TopologyByExample.SphereStick.compact
private theorem fact66 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SuspendedPlane) := TopologyByExample.SuspendedPlane.torsion
private theorem fact67 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.SuspendedPlane) :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact68 : ¬(ContractibleSpace TopologyByExample.SuspendedPlane) :=
  propLogic5 _ _ fact67 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact69 : SimplyConnectedSpace TopologyByExample.SuspendedPlane := TopologyByExample.SuspendedPlane.simply
private theorem fact70 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SuspendedPlane :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact71 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SuspendedPlane :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact72 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SuspendedPlane :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact73 : TopologyByExample.CWComplexSpace TopologyByExample.SuspendedPlane := TopologyByExample.SuspendedPlane.cwComplexSpace
private theorem fact74 : CompactSpace TopologyByExample.SuspendedPlane := TopologyByExample.SuspendedPlane.compact
private theorem fact75 : TopologyByExample.RationallyAcyclicSpace TopologyByExample.SuspendedPlane := TopologyByExample.SuspendedPlane.rational
private theorem fact76 : PreconnectedSpace TopologyByExample.SuspendedPlane :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-connected» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact77 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SuspendedPlane) :=
  propLogic69 _ _ _ _ _ _ fact73 fact74 fact76 fact70 fact66 (fun _ _ _ _ _ ↦ «conditional_rule.cw-abelian-aspherical-implies-torsion-free-homology» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact78 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SuspendedPlane) :=
  propLogic19 _ _ fact75 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact79 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SuspendedPlane) :=
  propLogic70 _ _ _ _ _ _ fact73 fact74 fact76 fact68 fact78 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-compact-connected-h-space-not-contractible-implies-euler-zero» (X := (TopologyByExample.SuspendedPlane)) (h5 := h5))
private theorem fact80 : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SuspendedPlane :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact81 : TopologyByExample.FixedPointProperty TopologyByExample.SuspendedPlane :=
  propLogic64 _ _ _ _ fact73 fact74 fact75 (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact82 : ¬(Subsingleton TopologyByExample.SuspendedPlane) :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact83 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SuspendedPlane) :=
  propLogic25 _ _ _ _ fact73 fact74 fact66 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact84 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SuspendedPlane) := TopologyByExample.SuspendedPlane.nonhomogeneous
private theorem fact85 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SuspendedPlane) :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact86 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SuspendedPlane) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact87 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SuspendedPlane := TopologyByExample.SuspendedPlane.orbits
private theorem fact88 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SuspendedPlane :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact89 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WSuspendedPlane) := TopologyByExample.Wild.WSuspendedPlane.torsion
private theorem fact90 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WSuspendedPlane) :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact91 : ¬(ContractibleSpace TopologyByExample.Wild.WSuspendedPlane) :=
  propLogic5 _ _ fact90 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact92 : SimplyConnectedSpace TopologyByExample.Wild.WSuspendedPlane := TopologyByExample.Wild.WSuspendedPlane.simply
private theorem fact93 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WSuspendedPlane :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact94 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WSuspendedPlane :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact95 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WSuspendedPlane :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact96 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WSuspendedPlane := TopologyByExample.Wild.WSuspendedPlane.cw
private theorem fact97 : CompactSpace TopologyByExample.Wild.WSuspendedPlane := TopologyByExample.Wild.WSuspendedPlane.compact
private theorem fact98 : TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WSuspendedPlane := TopologyByExample.Wild.WSuspendedPlane.rational
private theorem fact99 : PreconnectedSpace TopologyByExample.Wild.WSuspendedPlane :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-connected» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact100 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WSuspendedPlane) :=
  propLogic69 _ _ _ _ _ _ fact96 fact97 fact99 fact93 fact89 (fun _ _ _ _ _ ↦ «conditional_rule.cw-abelian-aspherical-implies-torsion-free-homology» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact101 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WSuspendedPlane) :=
  propLogic19 _ _ fact98 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact102 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WSuspendedPlane) :=
  propLogic70 _ _ _ _ _ _ fact96 fact97 fact99 fact91 fact101 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-compact-connected-h-space-not-contractible-implies-euler-zero» (X := (TopologyByExample.Wild.WSuspendedPlane)) (h5 := h5))
private theorem fact103 : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WSuspendedPlane :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact104 : TopologyByExample.FixedPointProperty TopologyByExample.Wild.WSuspendedPlane :=
  propLogic64 _ _ _ _ fact96 fact97 fact98 (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact105 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WSuspendedPlane) := TopologyByExample.Wild.WSuspendedPlane.orbits
private theorem fact106 : ¬(Subsingleton TopologyByExample.Wild.WSuspendedPlane) :=
  propLogic5 _ _ fact105 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact107 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WSuspendedPlane) :=
  propLogic25 _ _ _ _ fact96 fact97 fact105 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact108 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WSuspendedPlane) :=
  propLogic5 _ _ fact105 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact109 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WSuspendedPlane) :=
  propLogic33 _ _ _ fact104 fact106 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact110 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WSuspendedPlane :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.WSuspendedPlane)))
-- 0010111000110010011: tadpole
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(ContractibleSpace TopologyByExample.Tadpole)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Tadpole)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Tadpole) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Tadpole)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Tadpole) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Tadpole) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Tadpole) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Tadpole)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Tadpole)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Tadpole)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Tadpole) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Tadpole) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Tadpole)) ∧ (¬(Subsingleton TopologyByExample.Tadpole)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.Tadpole) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Tadpole)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Tadpole)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Tadpole) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Tadpole) := ⟨fact2, fact4, fact7, fact3, fact8, fact9, fact6, fact1, fact11, fact0, fact12, fact10, fact13, fact15, fact16, fact17, fact19, fact20, fact21⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow (TopologyByExample.Tadpole) = (fun i ↦ (412788 : Nat).testBit i.val) :=
  Core.mk_realises 412788 (dec_false fact2) (dec_false fact4) (dec_true fact7) (dec_false fact3) (dec_true fact8) (dec_true fact9) (dec_true fact6) (dec_false fact1) (dec_false fact11) (dec_false fact0) (dec_true fact12) (dec_true fact10) (dec_false fact13) (dec_false fact15) (dec_true fact16) (dec_false fact17) (dec_false fact19) (dec_true fact20) (dec_true fact21)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (412788 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Tadpole), inferInstance, ⟨fact22, fact23, fact24⟩, realises6⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Tadpole)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Tadpole), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact22), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact23), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact24)⟩, Core.mk_realises 412788 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact3)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact8)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact9)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact0)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact12)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact15)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact21))⟩
-- 0000110000100000010: theta-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(ContractibleSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.ThetaGraph × unitInterval)) ∧ (TopologyByExample.AsphericalSpace (TopologyByExample.ThetaGraph × unitInterval)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.ThetaGraph × unitInterval)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(Subsingleton (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ThetaGraph × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ThetaGraph × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ThetaGraph × unitInterval))) := ⟨fact25, fact26, Shared02.fact118, Shared02.fact135, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, Shared02.fact141, fact39, fact40, fact41, fact42, Shared02.fact138, Shared02.fact142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow (TopologyByExample.ThetaGraph × unitInterval) = (fun i ↦ (132144 : Nat).testBit i.val) :=
  Core.mk_realises 132144 (dec_false fact25) (dec_false fact26) (dec_false Shared02.fact118) (dec_false Shared02.fact135) (dec_true fact29) (dec_true fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true fact35) (dec_false fact36) (dec_false Shared02.fact141) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_true Shared02.fact138) (dec_false Shared02.fact142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (132144 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ThetaGraph × unitInterval), inferInstance, ⟨Shared02.fact129, Shared02.fact125, Shared02.fact121⟩, realises18⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ThetaGraph × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ThetaGraph × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared02.fact129), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared02.fact125), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact121)⟩, Core.mk_realises 132144 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact135)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact29)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared02.fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared02.fact138)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared02.fact142))⟩
-- 0111100001100000011: sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(ContractibleSpace TopologyByExample.SphereStick)) ∧ (SimplyConnectedSpace TopologyByExample.SphereStick) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereStick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereStick) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereStick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereStick)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereStick) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereStick) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereStick)) ∧ (¬(Subsingleton TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereStick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereStick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereStick) := ⟨fact44, fact45, fact46, fact47, fact48, fact50, fact51, fact52, fact43, fact53, fact54, fact55, fact56, fact58, fact59, fact60, fact61, fact62, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (TopologyByExample.SphereStick) = (fun i ↦ (394782 : Nat).testBit i.val) :=
  Core.mk_realises 394782 (dec_false fact44) (dec_true fact45) (dec_true fact46) (dec_true fact47) (dec_true fact48) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact43) (dec_true fact53) (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_true fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (394782 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.SphereStick), inferInstance, ⟨fact49, fact64, fact65⟩, realises24⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.SphereStick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.SphereStick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact49), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact64), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact65)⟩, Core.mk_realises 394782 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact45)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact47)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact53)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact61)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact62)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact63))⟩
-- 0111100011001000011: suspended-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(ContractibleSpace TopologyByExample.SuspendedPlane)) ∧ (SimplyConnectedSpace TopologyByExample.SuspendedPlane) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SuspendedPlane) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SuspendedPlane) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SuspendedPlane) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.SuspendedPlane)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SuspendedPlane)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.SuspendedPlane)) ∧ (TopologyByExample.RationallyAcyclicSpace TopologyByExample.SuspendedPlane) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SuspendedPlane) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SuspendedPlane)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SuspendedPlane)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.SuspendedPlane) ∧ (¬(Subsingleton TopologyByExample.SuspendedPlane)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SuspendedPlane)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SuspendedPlane)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SuspendedPlane)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SuspendedPlane) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SuspendedPlane) := ⟨fact68, fact69, fact70, fact71, fact72, fact77, fact79, fact67, fact75, fact80, fact66, fact78, fact81, fact82, fact83, fact84, fact86, fact87, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow (TopologyByExample.SuspendedPlane) = (fun i ↦ (398110 : Nat).testBit i.val) :=
  Core.mk_realises 398110 (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_true fact72) (dec_false fact77) (dec_false fact79) (dec_false fact67) (dec_true fact75) (dec_true fact80) (dec_false fact66) (dec_false fact78) (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact86) (dec_true fact87) (dec_true fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (398110 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.SuspendedPlane), inferInstance, ⟨fact73, fact76, fact74⟩, realises70⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.SuspendedPlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.SuspendedPlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact73), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact76), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact74)⟩, Core.mk_realises 398110 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact69)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact70)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact71)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr fact75)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact80)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr fact81)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact86)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact87)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact88))⟩
-- 0111100011001000001: suspended-projective-plane-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(ContractibleSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (SimplyConnectedSpace TopologyByExample.Wild.WSuspendedPlane) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WSuspendedPlane) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WSuspendedPlane) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WSuspendedPlane) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WSuspendedPlane) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WSuspendedPlane) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.Wild.WSuspendedPlane) ∧ (¬(Subsingleton TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WSuspendedPlane) := ⟨fact91, fact92, fact93, fact94, fact95, fact100, fact102, fact90, fact98, fact103, fact89, fact101, fact104, fact106, fact107, fact108, fact109, fact105, fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (TopologyByExample.Wild.WSuspendedPlane) = (fun i ↦ (267038 : Nat).testBit i.val) :=
  Core.mk_realises 267038 (dec_false fact91) (dec_true fact92) (dec_true fact93) (dec_true fact94) (dec_true fact95) (dec_false fact100) (dec_false fact102) (dec_false fact90) (dec_true fact98) (dec_true fact103) (dec_false fact89) (dec_false fact101) (dec_true fact104) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact105) (dec_true fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (267038 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WSuspendedPlane), inferInstance, ⟨fact96, fact99, fact97⟩, realises86⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WSuspendedPlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WSuspendedPlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact96), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact99), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact97)⟩, Core.mk_realises 267038 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact91)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact92)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact94)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr fact98)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact110))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
