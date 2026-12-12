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
import TopologyByExample.Spaces.CWGraphManifoldSticks
import TopologyByExample.Spaces.CWGraphProducts
import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinAttachments
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.CWKleinProducts
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.CWSphereManifolds
import TopologyByExample.Spaces.CWSuspendedWild
import TopologyByExample.Spaces.CWThetaProductsCircle
import TopologyByExample.Spaces.CWThetaProductsStick
import TopologyByExample.Spaces.CWThetaProductsSurface
import TopologyByExample.Spaces.CWThetaProductsTubes
import TopologyByExample.Spaces.CWWild
import TopologyByExample.Spaces.CWWildCylinder
import TopologyByExample.Spaces.CWWildOrbits
import TopologyByExample.Spaces.CWWildPaired
import TopologyByExample.Spaces.CWWildProfiles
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
import TopologyByExample.Theorems.PolishSpacesCore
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
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.KleinBottle × unitInterval
private theorem fact0 : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
private theorem fact1 : SimplyConnectedSpace Unit :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (Unit)))
private theorem fact2 : Subsingleton Unit := inferInstance
private theorem fact3 : TopologyByExample.AbelianFundamentalGroupSpace Unit :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-fundamental-group» (X := (Unit)))
private theorem fact4 : TopologyByExample.FiniteFundamentalGroupSpace Unit :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.subsingleton-implies-finite-fundamental-group» (X := (Unit)))
private theorem fact5 : TopologyByExample.TorsionFreeFundamentalGroupSpace Unit :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-fundamental-group» (X := (Unit)))
private theorem fact6 : TopologyByExample.AsphericalSpace Unit :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (Unit)))
private theorem fact7 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact8 : TopologyByExample.AdmitsHSpaceStructure Unit :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (Unit)))
private theorem fact9 : TopologyByExample.AcyclicSpace Unit :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (Unit)))
private theorem fact10 : TopologyByExample.RationallyAcyclicSpace Unit :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (Unit)))
private theorem fact11 : TopologyByExample.TrivialFirstHomologySpace Unit :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.subsingleton-implies-trivial-first-homology» (X := (Unit)))
private theorem fact12 : TopologyByExample.TorsionFreeHomologySpace Unit :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (Unit)))
private theorem fact13 : ¬(TopologyByExample.EulerCharacteristicZeroSpace Unit) :=
  propLogic19 _ _ fact10 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (Unit)))
private theorem fact14 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
private theorem fact15 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
private theorem fact16 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
private theorem fact17 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact18 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
private theorem fact19 : TopologyByExample.FinitelyManyOrbitsSpace Unit :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (Unit)))
private theorem fact20 : TopologyByExample.HomeomorphismFixedPointProperty Unit :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (Unit)))
private theorem fact21 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
private theorem fact22 : PreconnectedSpace Unit :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact23 : CompactSpace Unit :=
  propLogic1 _ _ _ fact14 fact15 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
private theorem fact24 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinBottle.Stick) := TopologyByExample.KleinBottle.Stick.homology
private theorem fact25 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.KleinBottle.Stick) :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.KleinBottle.Stick)))
private theorem fact26 : ¬(ContractibleSpace TopologyByExample.KleinBottle.Stick) :=
  propLogic5 _ _ fact25 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.KleinBottle.Stick)))
private theorem fact27 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinBottle.Stick) := TopologyByExample.KleinBottle.Stick.first
private theorem fact28 : ¬(SimplyConnectedSpace TopologyByExample.KleinBottle.Stick) :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.KleinBottle.Stick)))
private theorem fact29 : TopologyByExample.CWComplexSpace TopologyByExample.KleinBottle.Stick := TopologyByExample.KleinBottle.Stick.cw
private theorem fact30 : CompactSpace TopologyByExample.KleinBottle.Stick := TopologyByExample.KleinBottle.Stick.compact
private theorem fact31 : PreconnectedSpace TopologyByExample.KleinBottle.Stick := TopologyByExample.KleinBottle.Stick.connected
private theorem fact32 : TopologyByExample.AsphericalSpace TopologyByExample.KleinBottle.Stick := TopologyByExample.KleinBottle.Stick.asph
private theorem fact33 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinBottle.Stick) :=
  propLogic24 _ _ _ _ _ _ fact29 fact30 fact31 fact32 fact24 (fun _ _ _ _ _ ↦ «conditional_rule.cw-abelian-aspherical-implies-torsion-free-homology» (X := (TopologyByExample.KleinBottle.Stick)))
private theorem fact34 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KleinBottle.Stick :=
  propLogic7 _ _ _ fact29 fact31 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.KleinBottle.Stick)))
private theorem fact35 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinBottle.Stick :=
  propLogic27 _ _ _ _ _ fact29 fact30 fact31 fact32 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-aspherical-implies-torsion-free-pi1» (X := (TopologyByExample.KleinBottle.Stick)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition36 : Nonempty TopologyByExample.KleinBottle.Stick := by
  have h50 : Nonempty TopologyByExample.KleinBottle.Stick := inferInstance
  exact h50
private theorem fact37 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.KleinBottle.Stick) :=
  have _h51 : Nonempty TopologyByExample.KleinBottle.Stick := condition36
  propLogic23 _ _ _ _ fact34 fact35 fact28 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.KleinBottle.Stick)))
private theorem fact38 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.KleinBottle.Stick) :=
  propLogic18 _ _ _ fact34 fact33 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.KleinBottle.Stick)))
private theorem fact39 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinBottle.Stick := TopologyByExample.KleinBottle.Stick.eulerZero
private theorem fact40 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.KleinBottle.Stick) :=
  propLogic8 _ _ fact39 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.KleinBottle.Stick)))
private theorem fact41 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinBottle.Stick) := TopologyByExample.KleinBottle.Stick.fpp
private theorem fact42 : ¬(Subsingleton TopologyByExample.KleinBottle.Stick) :=
  have _h58 : Nonempty TopologyByExample.KleinBottle.Stick := condition36
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.KleinBottle.Stick)))
private theorem fact43 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.KleinBottle.Stick) :=
  propLogic25 _ _ _ _ fact29 fact30 fact24 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.KleinBottle.Stick)))
private theorem fact44 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.KleinBottle.Stick) := TopologyByExample.KleinBottle.Stick.not_homogeneous
private theorem fact45 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.KleinBottle.Stick) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.KleinBottle.Stick)))
private theorem fact46 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.KleinBottle.Stick) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.KleinBottle.Stick)))
private theorem fact47 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinBottle.Stick := TopologyByExample.KleinBottle.Stick.orbits
private theorem fact48 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinBottle.Stick := TopologyByExample.KleinBottle.Stick.hfpp
private theorem fact49 : ¬(ContractibleSpace (sp0)) :=
  propLogic12 _ _ _ Shared03.fact7 («conditional_rule.product-contractible» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact50 : ¬(SimplyConnectedSpace (sp0)) :=
  propLogic12 _ _ _ Shared03.fact15 («conditional_rule.product-simply-connected» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty TopologyByExample.KleinBottle := by
  have h71 : Nonempty TopologyByExample.KleinBottle := TopologyByExample.KleinBottle.nonempty
  exact h71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty unitInterval := by
  have h73 : Nonempty unitInterval := inferInstance
  exact h73
private theorem fact53 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (sp0)) :=
  have _h72 : Nonempty TopologyByExample.KleinBottle := condition51
  have _h74 : Nonempty unitInterval := condition52
  propLogic12 _ _ _ Shared03.fact5 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact54 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp0)) :=
  have _h77 : Nonempty TopologyByExample.KleinBottle := condition51
  have _h78 : Nonempty unitInterval := condition52
  propLogic12 _ _ _ Shared03.fact17 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact55 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp0) :=
  have _h81 : Nonempty TopologyByExample.KleinBottle := condition51
  have _h82 : Nonempty unitInterval := condition52
  propLogic9 _ _ _ Shared03.fact13 Shared00.fact92 («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact56 : TopologyByExample.AsphericalSpace (sp0) :=
  have _h85 : Nonempty TopologyByExample.KleinBottle := condition51
  have _h86 : Nonempty unitInterval := condition52
  propLogic9 _ _ _ Shared03.fact3 Shared00.fact81 («conditional_rule.product-aspherical» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact57 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp0)) :=
  propLogic12 _ _ _ Shared03.fact22 («conditional_rule.product-h-space» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact58 : ¬(TopologyByExample.AcyclicSpace (sp0)) :=
  propLogic43 _ _ _ _ _ Shared00.fact77 Shared03.fact6 («conditional_rule.product-acyclic-contractible-factor» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact59 : ¬(TopologyByExample.RationallyAcyclicSpace (sp0)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 Shared03.fact24 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact60 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp0)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 Shared03.fact14 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact61 : ¬(TopologyByExample.TorsionFreeHomologySpace (sp0)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 Shared03.fact4 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact62 : TopologyByExample.EulerCharacteristicZeroSpace (sp0) :=
  propLogic45 _ _ _ _ _ Shared00.fact77 Shared03.fact11 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact63 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic16 _ _ _ Shared03.fact21 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact64 : ¬(DiscreteTopology (sp0)) :=
  have _h104 : Nonempty unitInterval := condition52
  propLogic15 _ _ Shared03.fact10 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact65 : ¬(Subsingleton (sp0)) :=
  propLogic5 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp0)))
private theorem fact66 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h108 : Nonempty TopologyByExample.KleinBottle := condition51
  have _h109 : Nonempty unitInterval := condition52
  propLogic16 _ _ _ Shared03.fact8 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact67 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := TopologyByExample.KleinBottle.cylinder_not_homogeneous
private theorem fact68 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp0)))
private theorem fact69 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic11 _ _ _ Shared03.fact19 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact70 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h116 : Nonempty TopologyByExample.KleinBottle := condition51
  have _h117 : Nonempty unitInterval := condition52
  propLogic16 _ _ _ Shared03.fact20 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact71 : TopologyByExample.CWComplexSpace (sp0) :=
  propLogic13 _ _ _ _ _ Shared03.fact0 Shared02.fact127 Shared03.fact23 («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact72 : PreconnectedSpace (sp0) :=
  propLogic11 _ _ _ Shared03.fact2 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact73 : CompactSpace (sp0) :=
  propLogic11 _ _ _ Shared03.fact1 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.KleinBottle)) (Y := (unitInterval)))
private theorem fact74 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinBottle.Single) := TopologyByExample.KleinBottle.Single.homology
private theorem fact75 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.KleinBottle.Single) :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.KleinBottle.Single)))
private theorem fact76 : ¬(ContractibleSpace TopologyByExample.KleinBottle.Single) :=
  propLogic5 _ _ fact75 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.KleinBottle.Single)))
private theorem fact77 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinBottle.Single) := TopologyByExample.KleinBottle.Single.first
private theorem fact78 : ¬(SimplyConnectedSpace TopologyByExample.KleinBottle.Single) :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.KleinBottle.Single)))
private theorem fact79 : TopologyByExample.CWComplexSpace TopologyByExample.KleinBottle.Single := TopologyByExample.KleinBottle.Single.cw
private theorem fact80 : CompactSpace TopologyByExample.KleinBottle.Single := TopologyByExample.KleinBottle.Single.compact
private theorem fact81 : PreconnectedSpace TopologyByExample.KleinBottle.Single := TopologyByExample.KleinBottle.Single.connected
private theorem fact82 : TopologyByExample.AsphericalSpace TopologyByExample.KleinBottle.Single := TopologyByExample.KleinBottle.Single.asph
private theorem fact83 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinBottle.Single) :=
  propLogic24 _ _ _ _ _ _ fact79 fact80 fact81 fact82 fact74 (fun _ _ _ _ _ ↦ «conditional_rule.cw-abelian-aspherical-implies-torsion-free-homology» (X := (TopologyByExample.KleinBottle.Single)))
private theorem fact84 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KleinBottle.Single :=
  propLogic7 _ _ _ fact79 fact81 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.KleinBottle.Single)))
private theorem fact85 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinBottle.Single :=
  propLogic27 _ _ _ _ _ fact79 fact80 fact81 fact82 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-aspherical-implies-torsion-free-pi1» (X := (TopologyByExample.KleinBottle.Single)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition86 : Nonempty TopologyByExample.KleinBottle.Single := by
  have h138 : Nonempty TopologyByExample.KleinBottle.Single := inferInstance
  exact h138
private theorem fact87 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.KleinBottle.Single) :=
  have _h139 : Nonempty TopologyByExample.KleinBottle.Single := condition86
  propLogic23 _ _ _ _ fact84 fact85 fact78 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.KleinBottle.Single)))
private theorem fact88 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.KleinBottle.Single) :=
  propLogic18 _ _ _ fact84 fact83 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.KleinBottle.Single)))
private theorem fact89 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinBottle.Single := TopologyByExample.KleinBottle.Single.eulerZero
private theorem fact90 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.KleinBottle.Single) :=
  propLogic8 _ _ fact89 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.KleinBottle.Single)))
private theorem fact91 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinBottle.Single) := TopologyByExample.KleinBottle.Single.fpp
private theorem fact92 : ¬(Subsingleton TopologyByExample.KleinBottle.Single) :=
  have _h146 : Nonempty TopologyByExample.KleinBottle.Single := condition86
  propLogic5 _ _ fact91 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.KleinBottle.Single)))
private theorem fact93 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinBottle.Single) := TopologyByExample.KleinBottle.Single.orbits
private theorem fact94 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.KleinBottle.Single) :=
  propLogic25 _ _ _ _ fact79 fact80 fact93 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.KleinBottle.Single)))
private theorem fact95 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.KleinBottle.Single) :=
  propLogic5 _ _ fact93 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.KleinBottle.Single)))
private theorem fact96 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinBottle.Single := TopologyByExample.KleinBottle.Single.hfpp
private theorem fact97 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.KleinBottle.Single) :=
  propLogic33 _ _ _ fact96 fact92 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.KleinBottle.Single)))
private theorem fact98 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinBottle.Double) := TopologyByExample.KleinBottle.Double.homology
private theorem fact99 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.KleinBottle.Double) :=
  propLogic2 _ _ fact98 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.KleinBottle.Double)))
private theorem fact100 : ¬(ContractibleSpace TopologyByExample.KleinBottle.Double) :=
  propLogic5 _ _ fact99 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.KleinBottle.Double)))
private theorem fact101 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinBottle.Double) := TopologyByExample.KleinBottle.Double.first
private theorem fact102 : ¬(SimplyConnectedSpace TopologyByExample.KleinBottle.Double) :=
  propLogic2 _ _ fact101 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.KleinBottle.Double)))
private theorem fact103 : TopologyByExample.CWComplexSpace TopologyByExample.KleinBottle.Double := TopologyByExample.KleinBottle.Double.cw
private theorem fact104 : CompactSpace TopologyByExample.KleinBottle.Double := TopologyByExample.KleinBottle.Double.compact
private theorem fact105 : PreconnectedSpace TopologyByExample.KleinBottle.Double := TopologyByExample.KleinBottle.Double.connected
private theorem fact106 : TopologyByExample.AsphericalSpace TopologyByExample.KleinBottle.Double := TopologyByExample.KleinBottle.Double.asph
private theorem fact107 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinBottle.Double) :=
  propLogic24 _ _ _ _ _ _ fact103 fact104 fact105 fact106 fact98 (fun _ _ _ _ _ ↦ «conditional_rule.cw-abelian-aspherical-implies-torsion-free-homology» (X := (TopologyByExample.KleinBottle.Double)))
private theorem fact108 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KleinBottle.Double :=
  propLogic7 _ _ _ fact103 fact105 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.KleinBottle.Double)))
private theorem fact109 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinBottle.Double :=
  propLogic27 _ _ _ _ _ fact103 fact104 fact105 fact106 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-aspherical-implies-torsion-free-pi1» (X := (TopologyByExample.KleinBottle.Double)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition110 : Nonempty TopologyByExample.KleinBottle.Double := by
  have h167 : Nonempty TopologyByExample.KleinBottle.Double := inferInstance
  exact h167
private theorem fact111 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.KleinBottle.Double) :=
  have _h168 : Nonempty TopologyByExample.KleinBottle.Double := condition110
  propLogic23 _ _ _ _ fact108 fact109 fact102 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.KleinBottle.Double)))
private theorem fact112 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.KleinBottle.Double) :=
  propLogic18 _ _ _ fact108 fact107 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.KleinBottle.Double)))
private theorem fact113 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinBottle.Double := TopologyByExample.KleinBottle.Double.eulerZero
private theorem fact114 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.KleinBottle.Double) :=
  propLogic8 _ _ fact113 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.KleinBottle.Double)))
private theorem fact115 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinBottle.Double) := TopologyByExample.KleinBottle.Double.hfpp
private theorem fact116 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinBottle.Double) :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.KleinBottle.Double)))
private theorem fact117 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinBottle.Double) := TopologyByExample.KleinBottle.Double.orbits
private theorem fact118 : ¬(Subsingleton TopologyByExample.KleinBottle.Double) :=
  propLogic5 _ _ fact117 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.KleinBottle.Double)))
private theorem fact119 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.KleinBottle.Double) :=
  propLogic25 _ _ _ _ fact103 fact104 fact117 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.KleinBottle.Double)))
private theorem fact120 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.KleinBottle.Double) :=
  propLogic5 _ _ fact117 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.KleinBottle.Double)))
private theorem fact121 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.KleinBottle.Double) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.KleinBottle.Double)))
-- 1111111111101111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (ContractibleSpace Unit) ∧ (SimplyConnectedSpace Unit) ∧ (TopologyByExample.AbelianFundamentalGroupSpace Unit) ∧ (TopologyByExample.FiniteFundamentalGroupSpace Unit) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace Unit) ∧ (TopologyByExample.AsphericalSpace Unit) ∧ (TopologyByExample.AdmitsHSpaceStructure Unit) ∧ (TopologyByExample.AcyclicSpace Unit) ∧ (TopologyByExample.RationallyAcyclicSpace Unit) ∧ (TopologyByExample.TrivialFirstHomologySpace Unit) ∧ (TopologyByExample.TorsionFreeHomologySpace Unit) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace Unit)) ∧ (TopologyByExample.FixedPointProperty Unit) ∧ (Subsingleton Unit) ∧ (TopologyByExample.DimAtMostOneSpace Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Unit) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Unit) := ⟨fact0, fact1, fact3, fact4, fact5, fact6, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact2, fact16, fact18, fact7, fact19, fact20⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow (Unit) = (fun i ↦ (522239 : Nat).testBit i.val) :=
  Core.mk_realises 522239 (dec_true fact0) (dec_true fact1) (dec_true fact3) (dec_true fact4) (dec_true fact5) (dec_true fact6) (dec_true fact8) (dec_true fact9) (dec_true fact10) (dec_true fact11) (dec_true fact12) (dec_false fact13) (dec_true fact14) (dec_true fact2) (dec_true fact16) (dec_true fact18) (dec_true fact7) (dec_true fact19) (dec_true fact20)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (522239 : Nat).testBit i.val) := by
  first
  | exact ⟨(Unit), inferInstance, ⟨fact21, fact22, fact23⟩, realises15⟩
  | let smallEquiv := (equivShrink.{0} (Unit)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Unit), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact21), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact22), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact23)⟩, Core.mk_realises 522239 (dec_true ((TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph).mpr fact0)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact1)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact3)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact4)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact6)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact8)) (dec_true ((TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph).mpr fact9)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact13)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr fact14)) (dec_true ((TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph).mpr fact2)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr fact16)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr fact7)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact19)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact20))⟩
-- 0000110000010000011: klein-bottle-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(ContractibleSpace TopologyByExample.KleinBottle.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.KleinBottle.Stick)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinBottle.Stick)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.KleinBottle.Stick)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinBottle.Stick) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.KleinBottle.Stick) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.KleinBottle.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.KleinBottle.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.KleinBottle.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinBottle.Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinBottle.Stick)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinBottle.Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinBottle.Stick)) ∧ (¬(Subsingleton TopologyByExample.KleinBottle.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.KleinBottle.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.KleinBottle.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.KleinBottle.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinBottle.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinBottle.Stick) := ⟨fact26, fact28, fact33, fact37, fact35, fact32, fact38, fact25, fact40, fact27, fact24, fact39, fact41, fact42, fact43, fact44, fact46, fact47, fact48⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (TopologyByExample.KleinBottle.Stick) = (fun i ↦ (395312 : Nat).testBit i.val) :=
  Core.mk_realises 395312 (dec_false fact26) (dec_false fact28) (dec_false fact33) (dec_false fact37) (dec_true fact35) (dec_true fact32) (dec_false fact38) (dec_false fact25) (dec_false fact40) (dec_false fact27) (dec_false fact24) (dec_true fact39) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_true fact47) (dec_true fact48)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (395312 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.KleinBottle.Stick), inferInstance, ⟨fact29, fact31, fact30⟩, realises46⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.KleinBottle.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.KleinBottle.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact29), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact31), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact30)⟩, Core.mk_realises 395312 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact46)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact47)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact48))⟩
-- 0000110000010000010: klein-bottle-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(ContractibleSpace (TopologyByExample.KleinBottle × unitInterval))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.KleinBottle × unitInterval))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.KleinBottle × unitInterval))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.KleinBottle × unitInterval))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.KleinBottle × unitInterval)) ∧ (TopologyByExample.AsphericalSpace (TopologyByExample.KleinBottle × unitInterval)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.KleinBottle × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.KleinBottle × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.KleinBottle × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.KleinBottle × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.KleinBottle × unitInterval))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.KleinBottle × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.KleinBottle × unitInterval))) ∧ (¬(Subsingleton (TopologyByExample.KleinBottle × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.KleinBottle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.KleinBottle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.KleinBottle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.KleinBottle × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.KleinBottle × unitInterval))) := ⟨fact49, fact50, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (TopologyByExample.KleinBottle × unitInterval) = (fun i ↦ (133168 : Nat).testBit i.val) :=
  Core.mk_realises 133168 (dec_false fact49) (dec_false fact50) (dec_false fact53) (dec_false fact54) (dec_true fact55) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133168 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.KleinBottle × unitInterval), inferInstance, ⟨fact71, fact72, fact73⟩, realises47⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.KleinBottle × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.KleinBottle × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact71), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact72), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact73)⟩, Core.mk_realises 133168 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact54)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact55)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact58)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact68)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact70))⟩
-- 0000110000010000001: klein-bottle-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(ContractibleSpace TopologyByExample.KleinBottle.Single)) ∧ (¬(SimplyConnectedSpace TopologyByExample.KleinBottle.Single)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinBottle.Single)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.KleinBottle.Single)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinBottle.Single) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.KleinBottle.Single) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.KleinBottle.Single)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.KleinBottle.Single)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.KleinBottle.Single)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinBottle.Single)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinBottle.Single)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinBottle.Single) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinBottle.Single)) ∧ (¬(Subsingleton TopologyByExample.KleinBottle.Single)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.KleinBottle.Single)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.KleinBottle.Single)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.KleinBottle.Single)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinBottle.Single)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinBottle.Single) := ⟨fact76, fact78, fact83, fact87, fact85, fact82, fact88, fact75, fact90, fact77, fact74, fact89, fact91, fact92, fact94, fact95, fact97, fact93, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow (TopologyByExample.KleinBottle.Single) = (fun i ↦ (264240 : Nat).testBit i.val) :=
  Core.mk_realises 264240 (dec_false fact76) (dec_false fact78) (dec_false fact83) (dec_false fact87) (dec_true fact85) (dec_true fact82) (dec_false fact88) (dec_false fact75) (dec_false fact90) (dec_false fact77) (dec_false fact74) (dec_true fact89) (dec_false fact91) (dec_false fact92) (dec_false fact94) (dec_false fact95) (dec_false fact97) (dec_false fact93) (dec_true fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (264240 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.KleinBottle.Single), inferInstance, ⟨fact79, fact81, fact80⟩, realises50⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.KleinBottle.Single)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.KleinBottle.Single), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact79), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact81), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact80)⟩, Core.mk_realises 264240 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact87)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact85)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact90)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact91)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact92)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact97)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact96))⟩
-- 0000110000010000000: klein-bottle-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(ContractibleSpace TopologyByExample.KleinBottle.Double)) ∧ (¬(SimplyConnectedSpace TopologyByExample.KleinBottle.Double)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinBottle.Double)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.KleinBottle.Double)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinBottle.Double) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.KleinBottle.Double) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.KleinBottle.Double)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.KleinBottle.Double)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.KleinBottle.Double)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinBottle.Double)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinBottle.Double)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinBottle.Double) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinBottle.Double)) ∧ (¬(Subsingleton TopologyByExample.KleinBottle.Double)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.KleinBottle.Double)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.KleinBottle.Double)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.KleinBottle.Double)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinBottle.Double)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinBottle.Double)) := ⟨fact100, fact102, fact107, fact111, fact109, fact106, fact112, fact99, fact114, fact101, fact98, fact113, fact116, fact118, fact119, fact120, fact121, fact117, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow (TopologyByExample.KleinBottle.Double) = (fun i ↦ (2096 : Nat).testBit i.val) :=
  Core.mk_realises 2096 (dec_false fact100) (dec_false fact102) (dec_false fact107) (dec_false fact111) (dec_true fact109) (dec_true fact106) (dec_false fact112) (dec_false fact99) (dec_false fact114) (dec_false fact101) (dec_false fact98) (dec_true fact113) (dec_false fact116) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact117) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2096 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.KleinBottle.Double), inferInstance, ⟨fact103, fact105, fact104⟩, realises66⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.KleinBottle.Double)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.KleinBottle.Double), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact103), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact105), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact104)⟩, Core.mk_realises 2096 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact100)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact98)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact116)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact121)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact117)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact115))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
