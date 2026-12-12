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
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWSuspendedWild
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsStick
public import TopologyByExample.Spaces.CWThetaProductsSurface
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWTwinCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.UnitInterval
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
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
Generated witness proof shard 15 for explicit study spaces.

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
private theorem fact0 : ¬(SimplyConnectedSpace TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_simplyConnected
private theorem fact1 : ¬(ContractibleSpace TopologyByExample.TorusStick) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.TorusStick)))
private theorem fact2 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_abelianFundamentalGroup
private theorem fact3 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_finiteFundamentalGroup
private theorem fact4 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_torsionFreeFundamentalGroup
private theorem fact5 : TopologyByExample.AsphericalSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_aspherical
private theorem fact6 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.TorusStick := TopologyByExample.torusStick_admitsHSpaceStructure
private theorem fact7 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_trivialFirstHomology
private theorem fact8 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.TorusStick) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.TorusStick)))
private theorem fact9 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_eulerCharacteristicZero
private theorem fact10 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.TorusStick) :=
  propLogic8 _ _ fact9 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.TorusStick)))
private theorem fact11 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.TorusStick := TopologyByExample.torusStick_torsionFreeHomology
private theorem fact12 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_fixedPointProperty
private theorem fact13 : ¬(Subsingleton TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_subsingleton
private theorem fact14 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_dimAtMostOne
private theorem fact15 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_homogeneous
private theorem fact16 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TorusStick := TopologyByExample.torusStick_homeomorphismFixedPointProperty
private theorem fact17 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TorusStick) :=
  propLogic33 _ _ _ fact16 fact13 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.TorusStick)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_finitelyManyOrbits
private theorem fact19 : TopologyByExample.CWComplexSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_cwComplexSpace
private theorem fact20 : PreconnectedSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_preconnectedSpace
private theorem fact21 : CompactSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_compactSpace
private theorem fact22 : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
private theorem fact23 : ¬(SimplyConnectedSpace (Circle × Circle)) :=
  propLogic77 _ _ Shared02.fact47 («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition24 : Nonempty Circle := by
  have h12 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h12
private theorem fact25 : TopologyByExample.AbelianFundamentalGroupSpace (Circle × Circle) :=
  have _h13 : Nonempty Circle := condition24
  have _h14 : Nonempty Circle := condition24
  propLogic48 _ _ Shared02.fact4 Shared02.fact4 («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (Circle)))
private theorem fact26 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × Circle)) :=
  have _h17 : Nonempty Circle := condition24
  have _h18 : Nonempty Circle := condition24
  propLogic77 _ _ Shared02.fact32 («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (Circle)))
private theorem fact27 : TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × Circle) :=
  have _h21 : Nonempty Circle := condition24
  have _h22 : Nonempty Circle := condition24
  propLogic48 _ _ Shared02.fact85 Shared02.fact85 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (Circle)))
private theorem fact28 : TopologyByExample.AsphericalSpace (Circle × Circle) :=
  have _h25 : Nonempty Circle := condition24
  have _h26 : Nonempty Circle := condition24
  propLogic48 _ _ Shared00.fact7 Shared00.fact7 («conditional_rule.product-aspherical» (X := (Circle)) (Y := (Circle)))
private theorem fact29 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
private theorem fact30 : TopologyByExample.AdmitsHSpaceStructure (Circle × Circle) :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (Circle × Circle)))
private theorem fact31 : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × Circle)) := TopologyByExample.CWManifolds.torus_not_trivialFirstHomology
private theorem fact32 : ¬(TopologyByExample.AcyclicSpace (Circle × Circle)) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (Circle × Circle)))
private theorem fact33 : TopologyByExample.EulerCharacteristicZeroSpace (Circle × Circle) := TopologyByExample.CWManifolds.torus_eulerCharacteristicZero
private theorem fact34 : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × Circle)) :=
  propLogic8 _ _ fact33 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (Circle × Circle)))
private theorem fact35 : TopologyByExample.TorsionFreeHomologySpace (Circle × Circle) := TopologyByExample.CWManifolds.torus_torsionFreeHomology
private theorem fact36 : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic78 _ _ Shared02.fact41 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty (Circle × Circle) := by
  have h38 : Nonempty Circle := condition24
  let : Nonempty Circle := h38
  have h39 : Nonempty Circle := condition24
  let : Nonempty Circle := h39
  have h37 : Nonempty (Circle × Circle) := inferInstance
  exact h37
private theorem fact38 : ¬(Subsingleton (Circle × Circle)) :=
  have _h40 : Nonempty (Circle × Circle) := condition37
  propLogic5 _ _ fact22 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle × Circle)))
private theorem fact39 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
private theorem fact40 : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic53 _ _ Shared00.fact23 Shared00.fact23 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
private theorem fact41 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × Circle) :=
  propLogic53 _ _ Shared02.fact35 Shared02.fact35 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (Circle)))
private theorem fact42 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × Circle)) :=
  have _h47 : Nonempty Circle := condition24
  have _h48 : Nonempty Circle := condition24
  propLogic78 _ _ Shared02.fact45 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact43 : TopologyByExample.CWComplexSpace (Circle × Circle) :=
  propLogic52 _ _ _ Shared02.fact23 Shared02.fact23 Shared02.fact25 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact44 : PreconnectedSpace (Circle × Circle) :=
  propLogic53 _ _ Shared02.fact17 Shared02.fact17 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact45 : CompactSpace (Circle × Circle) :=
  propLogic53 _ _ Shared02.fact14 Shared02.fact14 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact46 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
private theorem fact47 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact46 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
private theorem fact48 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
private theorem fact49 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact51 : TopologyByExample.HomeomorphismFixedPointProperty unitInterval :=
  propLogic0 _ _ Shared02.fact123 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (unitInterval)))
private theorem fact52 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.TwinTailedCircle := TopologyByExample.TwinTailedCircle.eulerCharacteristicZeroSpace
private theorem fact53 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.TwinTailedCircle) :=
  propLogic8 _ _ fact52 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact54 : ¬(ContractibleSpace TopologyByExample.TwinTailedCircle) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact55 : TopologyByExample.CWComplexSpace TopologyByExample.TwinTailedCircle := TopologyByExample.TwinTailedCircle.cwComplexSpace
private theorem fact56 : TopologyByExample.PathPreconnectedSpace TopologyByExample.TwinTailedCircle := inferInstance
private theorem fact57 : PreconnectedSpace TopologyByExample.TwinTailedCircle :=
  propLogic3 _ _ fact56 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact58 : CompactSpace TopologyByExample.TwinTailedCircle := inferInstance
private theorem fact59 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TwinTailedCircle := TopologyByExample.TwinTailedCircle.dimAtMostOneSpace
private theorem fact60 : ¬(SimplyConnectedSpace TopologyByExample.TwinTailedCircle) :=
  propLogic79 _ _ _ _ _ _ fact55 fact57 fact58 fact59 fact52 (fun _ _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-euler-zero-implies-not-simply-connected» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact61 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TwinTailedCircle :=
  propLogic80 _ _ _ _ _ _ fact55 fact57 fact58 fact59 fact52 (fun _ _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-euler-zero-implies-abelian-pi1» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact62 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.TwinTailedCircle :=
  propLogic22 _ _ _ _ _ fact55 fact57 fact58 fact59 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-torsion-free-pi1» (X := (TopologyByExample.TwinTailedCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63 : Nonempty TopologyByExample.TwinTailedCircle := by
  have h77 : Nonempty TopologyByExample.TwinTailedCircle := inferInstance
  exact h77
private theorem fact64 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.TwinTailedCircle) :=
  have _h78 : Nonempty TopologyByExample.TwinTailedCircle := condition63
  propLogic23 _ _ _ _ fact56 fact62 fact60 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact65 : TopologyByExample.AsphericalSpace TopologyByExample.TwinTailedCircle :=
  propLogic30 _ _ _ _ _ fact55 fact57 fact58 fact59 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact66 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TwinTailedCircle) := TopologyByExample.TwinTailedCircle.not_homeomorphismFixedPointProperty
private theorem fact67 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.TwinTailedCircle) :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact68 : ¬(Subsingleton TopologyByExample.TwinTailedCircle) :=
  have _h86 : Nonempty TopologyByExample.TwinTailedCircle := condition63
  propLogic5 _ _ fact67 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact69 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.TwinTailedCircle :=
  propLogic81 _ _ _ _ _ _ _ fact55 fact58 fact57 fact65 fact61 fact68 (fun _ _ _ _ _ h6 ↦ «conditional_rule.cw-abelian-aspherical-not-subsingleton-implies-h-space» (X := (TopologyByExample.TwinTailedCircle)) (h6 := h6))
private theorem fact70 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.TwinTailedCircle) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact71 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.TwinTailedCircle) :=
  propLogic17 _ _ _ _ _ _ fact55 fact57 fact61 fact68 fact60 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.TwinTailedCircle)) (h5 := h5))
private theorem fact72 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.TwinTailedCircle :=
  propLogic4 _ _ _ _ fact55 fact58 fact59 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TwinTailedCircle) := TopologyByExample.TwinTailedCircle.not_homogeneousSpace
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TwinTailedCircle) :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact75 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TwinTailedCircle) :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact76 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TwinTailedCircle :=
  propLogic4 _ _ _ _ fact55 fact58 fact59 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact77 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.euler
private theorem fact78 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTorus) :=
  propLogic8 _ _ fact77 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact79 : ¬(ContractibleSpace TopologyByExample.Wild.WTorus) :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact80 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTorus) := TopologyByExample.Wild.WTorus.finite
private theorem fact81 : ¬(SimplyConnectedSpace TopologyByExample.Wild.WTorus) :=
  propLogic5 _ _ fact80 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact82 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.cw
private theorem fact83 : PreconnectedSpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.connected
private theorem fact84 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WTorus :=
  propLogic7 _ _ _ fact82 fact83 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact85 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.hspace
private theorem fact86 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTorus :=
  propLogic1 _ _ _ fact84 fact85 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact87 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.torsion
private theorem fact88 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.asph
private theorem fact89 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTorus) :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact90 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTorus) := TopologyByExample.Wild.WTorus.fpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition91 : Nonempty TopologyByExample.Wild.WTorus := by
  have h115 : Nonempty TopologyByExample.Wild.WTorus := inferInstance
  exact h115
private theorem fact92 : ¬(Subsingleton TopologyByExample.Wild.WTorus) :=
  have _h116 : Nonempty TopologyByExample.Wild.WTorus := condition91
  propLogic5 _ _ fact90 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact93 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTorus) :=
  propLogic17 _ _ _ _ _ _ fact82 fact83 fact86 fact92 fact81 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.WTorus)) (h5 := h5))
private theorem fact94 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.hom
private theorem fact95 : CompactSpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.compact
private theorem fact96 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTorus) := TopologyByExample.Wild.WTorus.orbits
private theorem fact97 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTorus) :=
  propLogic25 _ _ _ _ fact82 fact95 fact96 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact98 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTorus) :=
  propLogic5 _ _ fact96 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact99 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.hfpp
private theorem fact100 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTorus) :=
  propLogic33 _ _ _ fact99 fact92 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact101 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.euler
private theorem fact102 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTorus) :=
  propLogic8 _ _ fact101 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PTorus)))
private theorem fact103 : ¬(ContractibleSpace TopologyByExample.Wild.PTorus) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PTorus)))
private theorem fact104 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTorus) := TopologyByExample.Wild.PTorus.finite
private theorem fact105 : ¬(SimplyConnectedSpace TopologyByExample.Wild.PTorus) :=
  propLogic5 _ _ fact104 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PTorus)))
private theorem fact106 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.cw
private theorem fact107 : PreconnectedSpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.connected
private theorem fact108 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PTorus :=
  propLogic7 _ _ _ fact106 fact107 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PTorus)))
private theorem fact109 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.hspace
private theorem fact110 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTorus :=
  propLogic1 _ _ _ fact108 fact109 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PTorus)))
private theorem fact111 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.torsion
private theorem fact112 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.asph
private theorem fact113 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTorus) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PTorus)))
private theorem fact114 : ¬(Subsingleton TopologyByExample.Wild.PTorus) :=
  propLogic5 _ _ fact104 (fun _ ↦ «conditional_rule.subsingleton-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PTorus)))
private theorem fact115 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTorus) :=
  propLogic17 _ _ _ _ _ _ fact106 fact107 fact110 fact114 fact105 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.PTorus)) (h5 := h5))
private theorem fact116 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.hom
private theorem fact117 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTorus) := TopologyByExample.Wild.PTorus.hfpp
private theorem fact118 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTorus) :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PTorus)))
private theorem fact119 : CompactSpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.compact
private theorem fact120 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTorus) := TopologyByExample.Wild.PTorus.orbits
private theorem fact121 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTorus) :=
  propLogic25 _ _ _ _ fact106 fact119 fact120 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTorus)))
private theorem fact122 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTorus) :=
  propLogic5 _ _ fact120 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTorus)))
private theorem fact123 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Wild.PTorus) :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Wild.PTorus)))
private theorem fact124 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTorus) :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.Wild.PTorus)))
-- 0010111000110000011: torus-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(ContractibleSpace TopologyByExample.TorusStick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.TorusStick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TorusStick) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.TorusStick)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.TorusStick) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.TorusStick) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.TorusStick) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.TorusStick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.TorusStick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.TorusStick)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.TorusStick) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.TorusStick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.TorusStick)) ∧ (¬(Subsingleton TopologyByExample.TorusStick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.TorusStick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TorusStick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TorusStick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TorusStick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TorusStick) := ⟨fact1, fact0, fact2, fact3, fact4, fact5, fact6, fact8, fact10, fact7, fact11, fact9, fact12, fact13, fact14, fact15, fact17, fact18, fact16⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow (TopologyByExample.TorusStick) = (fun i ↦ (396404 : Nat).testBit i.val) :=
  Core.mk_realises 396404 (dec_false fact1) (dec_false fact0) (dec_true fact2) (dec_false fact3) (dec_true fact4) (dec_true fact5) (dec_true fact6) (dec_false fact8) (dec_false fact10) (dec_false fact7) (dec_true fact11) (dec_true fact9) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact17) (dec_true fact18) (dec_true fact16)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (396404 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.TorusStick), inferInstance, ⟨fact19, fact20, fact21⟩, realises4⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.TorusStick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.TorusStick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact19), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact20), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact21)⟩, Core.mk_realises 396404 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact0)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact3)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact4)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact17)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact16))⟩
-- 0010111000110001110: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(SimplyConnectedSpace (Circle × Circle))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Circle × Circle)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × Circle))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × Circle)) ∧ (TopologyByExample.AsphericalSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsHSpaceStructure (Circle × Circle)) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × Circle))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × Circle))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × Circle))) ∧ (TopologyByExample.TorsionFreeHomologySpace (Circle × Circle)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × Circle)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (¬(Subsingleton (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × Circle)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × Circle))) := ⟨fact22, fact23, fact25, fact26, fact27, fact28, fact30, fact32, fact34, fact31, fact35, fact33, fact36, fact38, fact39, fact40, fact29, fact41, fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (Circle × Circle) = (fun i ↦ (232564 : Nat).testBit i.val) :=
  Core.mk_realises 232564 (dec_false fact22) (dec_false fact23) (dec_true fact25) (dec_false fact26) (dec_true fact27) (dec_true fact28) (dec_true fact30) (dec_false fact32) (dec_false fact34) (dec_false fact31) (dec_true fact35) (dec_true fact33) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_true fact40) (dec_true fact29) (dec_true fact41) (dec_false fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (232564 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × Circle), inferInstance, ⟨fact43, fact44, fact45⟩, realises5⟩
  | let smallEquiv := (equivShrink.{0} (Circle × Circle)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × Circle), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact43), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact44), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact45)⟩, Core.mk_realises 232564 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact23)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact27)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact31)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact39)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact40)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr fact29)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact42))⟩
-- 1111111111101010011: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (ContractibleSpace unitInterval) ∧ (SimplyConnectedSpace unitInterval) ∧ (TopologyByExample.AbelianFundamentalGroupSpace unitInterval) ∧ (TopologyByExample.FiniteFundamentalGroupSpace unitInterval) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace unitInterval) ∧ (TopologyByExample.AsphericalSpace unitInterval) ∧ (TopologyByExample.AdmitsHSpaceStructure unitInterval) ∧ (TopologyByExample.AcyclicSpace unitInterval) ∧ (TopologyByExample.RationallyAcyclicSpace unitInterval) ∧ (TopologyByExample.TrivialFirstHomologySpace unitInterval) ∧ (TopologyByExample.TorsionFreeHomologySpace unitInterval) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace unitInterval)) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (¬(Subsingleton unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace unitInterval) ∧ (TopologyByExample.HomeomorphismFixedPointProperty unitInterval) := ⟨Shared00.fact77, Shared00.fact78, Shared00.fact79, Shared00.fact89, Shared00.fact92, Shared00.fact81, Shared00.fact91, Shared00.fact80, Shared00.fact87, Shared00.fact94, Shared00.fact93, Shared00.fact88, Shared02.fact123, fact47, Shared00.fact86, fact48, fact50, Shared02.fact137, fact51⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (unitInterval) = (fun i ↦ (415743 : Nat).testBit i.val) :=
  Core.mk_realises 415743 (dec_true Shared00.fact77) (dec_true Shared00.fact78) (dec_true Shared00.fact79) (dec_true Shared00.fact89) (dec_true Shared00.fact92) (dec_true Shared00.fact81) (dec_true Shared00.fact91) (dec_true Shared00.fact80) (dec_true Shared00.fact87) (dec_true Shared00.fact94) (dec_true Shared00.fact93) (dec_false Shared00.fact88) (dec_true Shared02.fact123) (dec_false fact47) (dec_true Shared00.fact86) (dec_false fact48) (dec_false fact50) (dec_true Shared02.fact137) (dec_true fact51)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (415743 : Nat).testBit i.val) := by
  first
  | exact ⟨(unitInterval), inferInstance, ⟨Shared02.fact127, Shared02.fact124, Shared02.fact120⟩, realises14⟩
  | let smallEquiv := (equivShrink.{0} (unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared02.fact127), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared02.fact124), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact120)⟩, Core.mk_realises 415743 (dec_true ((TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph).mpr Shared00.fact77)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr Shared00.fact78)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.fact79)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.fact89)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.fact92)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr Shared00.fact81)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr Shared00.fact91)) (dec_true ((TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph).mpr Shared00.fact80)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr Shared00.fact87)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr Shared00.fact94)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr Shared00.fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact88)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr Shared02.fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact47)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr Shared00.fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared02.fact137)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact51))⟩
-- 0010111000110010010: twin-tailed-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(ContractibleSpace TopologyByExample.TwinTailedCircle)) ∧ (¬(SimplyConnectedSpace TopologyByExample.TwinTailedCircle)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TwinTailedCircle) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.TwinTailedCircle)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.TwinTailedCircle) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.TwinTailedCircle) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.TwinTailedCircle) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.TwinTailedCircle)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.TwinTailedCircle)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.TwinTailedCircle)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.TwinTailedCircle) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.TwinTailedCircle) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.TwinTailedCircle)) ∧ (¬(Subsingleton TopologyByExample.TwinTailedCircle)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.TwinTailedCircle) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TwinTailedCircle)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TwinTailedCircle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TwinTailedCircle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TwinTailedCircle)) := ⟨fact54, fact60, fact61, fact64, fact62, fact65, fact69, fact70, fact53, fact71, fact72, fact52, fact67, fact68, fact59, fact73, fact75, fact76, fact66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow (TopologyByExample.TwinTailedCircle) = (fun i ↦ (150644 : Nat).testBit i.val) :=
  Core.mk_realises 150644 (dec_false fact54) (dec_false fact60) (dec_true fact61) (dec_false fact64) (dec_true fact62) (dec_true fact65) (dec_true fact69) (dec_false fact70) (dec_false fact53) (dec_false fact71) (dec_true fact72) (dec_true fact52) (dec_false fact67) (dec_false fact68) (dec_true fact59) (dec_false fact73) (dec_false fact75) (dec_true fact76) (dec_false fact66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (150644 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.TwinTailedCircle), inferInstance, ⟨fact55, fact57, fact58⟩, realises17⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.TwinTailedCircle)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.TwinTailedCircle), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact55), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact57), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact58)⟩, Core.mk_realises 150644 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact64)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact62)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact65)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact72)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact75)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact66))⟩
-- 0010111000110000001: torus-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(ContractibleSpace TopologyByExample.Wild.WTorus)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WTorus)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTorus) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTorus)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTorus) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTorus) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTorus) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTorus)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTorus)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTorus)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTorus) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTorus) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTorus)) ∧ (¬(Subsingleton TopologyByExample.Wild.WTorus)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTorus)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTorus)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTorus)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTorus)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTorus) := ⟨fact79, fact81, fact86, fact80, fact87, fact88, fact85, fact89, fact78, fact93, fact94, fact77, fact90, fact92, fact97, fact98, fact100, fact96, fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow (TopologyByExample.Wild.WTorus) = (fun i ↦ (265332 : Nat).testBit i.val) :=
  Core.mk_realises 265332 (dec_false fact79) (dec_false fact81) (dec_true fact86) (dec_false fact80) (dec_true fact87) (dec_true fact88) (dec_true fact85) (dec_false fact89) (dec_false fact78) (dec_false fact93) (dec_true fact94) (dec_true fact77) (dec_false fact90) (dec_false fact92) (dec_false fact97) (dec_false fact98) (dec_false fact100) (dec_false fact96) (dec_true fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (265332 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WTorus), inferInstance, ⟨fact82, fact83, fact95⟩, realises35⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WTorus)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WTorus), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact82), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact83), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact95)⟩, Core.mk_realises 265332 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact81)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact80)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact87)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact88)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact94)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact99))⟩
-- 0010111000110000000: torus-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(ContractibleSpace TopologyByExample.Wild.PTorus)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PTorus)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTorus) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTorus)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTorus) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTorus) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTorus) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTorus)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTorus) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTorus) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTorus)) ∧ (¬(Subsingleton TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTorus)) := ⟨fact103, fact105, fact110, fact104, fact111, fact112, fact109, fact113, fact102, fact115, fact116, fact101, fact118, fact114, fact121, fact122, fact124, fact120, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow (TopologyByExample.Wild.PTorus) = (fun i ↦ (3188 : Nat).testBit i.val) :=
  Core.mk_realises 3188 (dec_false fact103) (dec_false fact105) (dec_true fact110) (dec_false fact104) (dec_true fact111) (dec_true fact112) (dec_true fact109) (dec_false fact113) (dec_false fact102) (dec_false fact115) (dec_true fact116) (dec_true fact101) (dec_false fact118) (dec_false fact114) (dec_false fact121) (dec_false fact122) (dec_false fact124) (dec_false fact120) (dec_false fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PTorus), inferInstance, ⟨fact106, fact107, fact119⟩, realises60⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PTorus)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PTorus), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact106), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact107), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact119)⟩, Core.mk_realises 3188 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact104)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact111)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact112)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact117))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
