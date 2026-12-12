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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval
private noncomputable abbrev sp1 := TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere
private noncomputable abbrev sp2 := TopologyByExample.EuclSphere 2 × unitInterval
private theorem fact0 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WSphere) := TopologyByExample.Wild.WSphere.rat
private theorem fact1 : ¬(ContractibleSpace TopologyByExample.Wild.WSphere) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact2 : SimplyConnectedSpace TopologyByExample.Wild.WSphere := TopologyByExample.Wild.WSphere.simply
private theorem fact3 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WSphere :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact4 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WSphere :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact5 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WSphere :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact6 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WSphere := TopologyByExample.Wild.WSphere.cw
private theorem fact7 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WSphere) :=
  propLogic67 _ _ _ _ fact6 fact2 fact1 (fun _ _ _ ↦ «conditional_rule.cw-simply-connected-aspherical-implies-contractible» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact8 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WSphere) := TopologyByExample.Wild.WSphere.hspace
private theorem fact9 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WSphere) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact10 : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WSphere :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact11 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WSphere := TopologyByExample.Wild.WSphere.hom
private theorem fact12 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WSphere) := TopologyByExample.Wild.WSphere.euler
private theorem fact13 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WSphere) := TopologyByExample.Wild.WSphere.fpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nonempty TopologyByExample.Wild.WSphere := by
  have h16 : Nonempty TopologyByExample.Wild.WSphere := inferInstance
  exact h16
private theorem fact15 : ¬(Subsingleton TopologyByExample.Wild.WSphere) :=
  have _h17 : Nonempty TopologyByExample.Wild.WSphere := condition14
  propLogic5 _ _ fact13 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact16 : CompactSpace TopologyByExample.Wild.WSphere := TopologyByExample.Wild.WSphere.compact
private theorem fact17 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WSphere) := TopologyByExample.Wild.WSphere.orbits
private theorem fact18 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WSphere) :=
  propLogic25 _ _ _ _ fact6 fact16 fact17 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact19 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WSphere) :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WSphere) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact21 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WSphere := TopologyByExample.Wild.WSphere.hfpp
private theorem fact22 : PreconnectedSpace TopologyByExample.Wild.WSphere := TopologyByExample.Wild.WSphere.connected
private theorem fact23 : ¬(ContractibleSpace (sp2)) :=
  propLogic12 _ _ _ Shared02.fact99 («conditional_rule.product-contractible» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact24 : SimplyConnectedSpace (sp2) :=
  propLogic9 _ _ _ Shared03.fact25 Shared00.fact78 («conditional_rule.product-simply-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition25 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h30 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition26 : Nonempty unitInterval := by
  have h32 : Nonempty unitInterval := inferInstance
  exact h32
private theorem fact27 : TopologyByExample.AbelianFundamentalGroupSpace (sp2) :=
  have _h31 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition25
  have _h33 : Nonempty unitInterval := condition26
  propLogic9 _ _ _ Shared03.fact26 Shared00.fact79 («conditional_rule.product-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact28 : TopologyByExample.FiniteFundamentalGroupSpace (sp2) :=
  have _h36 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition25
  have _h37 : Nonempty unitInterval := condition26
  propLogic9 _ _ _ Shared03.fact57 Shared00.fact89 («conditional_rule.product-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact29 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp2) :=
  have _h40 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition25
  have _h41 : Nonempty unitInterval := condition26
  propLogic9 _ _ _ Shared02.fact112 Shared00.fact92 («conditional_rule.product-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact30 : ¬(TopologyByExample.AsphericalSpace (sp2)) :=
  have _h44 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition25
  have _h45 : Nonempty unitInterval := condition26
  propLogic12 _ _ _ Shared02.fact94 («conditional_rule.product-aspherical» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact31 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp2)) :=
  propLogic12 _ _ _ Shared02.fact109 («conditional_rule.product-h-space» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact32 : ¬(TopologyByExample.AcyclicSpace (sp2)) :=
  propLogic43 _ _ _ _ _ Shared00.fact77 Shared02.fact93 («conditional_rule.product-acyclic-contractible-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact33 : ¬(TopologyByExample.RationallyAcyclicSpace (sp2)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 Shared02.fact92 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact34 : TopologyByExample.TrivialFirstHomologySpace (sp2) :=
  propLogic45 _ _ _ _ _ Shared00.fact77 Shared02.fact114 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact35 : TopologyByExample.TorsionFreeHomologySpace (sp2) :=
  propLogic45 _ _ _ _ _ Shared00.fact77 Shared02.fact113 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact36 : ¬(TopologyByExample.EulerCharacteristicZeroSpace (sp2)) :=
  propLogic44 _ _ _ _ _ Shared00.fact77 Shared02.fact104 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact37 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic16 _ _ _ Shared03.fact38 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact38 : ¬(DiscreteTopology (sp2)) :=
  have _h63 : Nonempty unitInterval := condition26
  propLogic15 _ _ Shared03.fact54 («conditional_rule.product-discrete-first-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact39 : ¬(Subsingleton (sp2)) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact40 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  have _h67 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition25
  have _h68 : Nonempty unitInterval := condition26
  propLogic16 _ _ _ Shared02.fact101 («conditional_rule.product-dim-at-most-one-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact41 : ¬(TopologyByExample.HomogeneousSpace (sp2)) := TopologyByExample.Cylinders.sphere
private theorem fact42 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp2)))
private theorem fact43 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic11 _ _ _ Shared03.fact62 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact44 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  have _h75 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition25
  have _h76 : Nonempty unitInterval := condition26
  propLogic16 _ _ _ Shared03.fact69 («conditional_rule.product-hfpp-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact45 : TopologyByExample.CWComplexSpace (sp2) :=
  propLogic13 _ _ _ _ _ Shared03.fact31 Shared02.fact127 Shared02.fact111 («conditional_rule.product-cw-complex-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact46 : PreconnectedSpace (sp2) :=
  propLogic11 _ _ _ Shared03.fact45 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact47 : CompactSpace (sp2) :=
  propLogic11 _ _ _ Shared03.fact36 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact48 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PSphere) := TopologyByExample.Wild.PSphere.rat
private theorem fact49 : ¬(ContractibleSpace TopologyByExample.Wild.PSphere) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PSphere)))
private theorem fact50 : SimplyConnectedSpace TopologyByExample.Wild.PSphere := TopologyByExample.Wild.PSphere.simply
private theorem fact51 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PSphere :=
  propLogic3 _ _ fact50 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PSphere)))
private theorem fact52 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PSphere :=
  propLogic3 _ _ fact50 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PSphere)))
private theorem fact53 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PSphere :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.PSphere)))
private theorem fact54 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PSphere := TopologyByExample.Wild.PSphere.cw
private theorem fact55 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PSphere) :=
  propLogic67 _ _ _ _ fact54 fact50 fact49 (fun _ _ _ ↦ «conditional_rule.cw-simply-connected-aspherical-implies-contractible» (X := (TopologyByExample.Wild.PSphere)))
private theorem fact56 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PSphere) := TopologyByExample.Wild.PSphere.hspace
private theorem fact57 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PSphere) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PSphere)))
private theorem fact58 : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PSphere :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.Wild.PSphere)))
private theorem fact59 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PSphere := TopologyByExample.Wild.PSphere.hom
private theorem fact60 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PSphere) := TopologyByExample.Wild.PSphere.euler
private theorem fact61 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PSphere) := TopologyByExample.Wild.PSphere.hfpp
private theorem fact62 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PSphere) :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PSphere)))
private theorem fact63 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PSphere) := TopologyByExample.Wild.PSphere.orbits
private theorem fact64 : ¬(Subsingleton TopologyByExample.Wild.PSphere) :=
  propLogic5 _ _ fact63 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PSphere)))
private theorem fact65 : CompactSpace TopologyByExample.Wild.PSphere := TopologyByExample.Wild.PSphere.compact
private theorem fact66 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PSphere) :=
  propLogic25 _ _ _ _ fact54 fact65 fact63 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PSphere)))
private theorem fact67 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PSphere) :=
  propLogic5 _ _ fact63 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PSphere)))
private theorem fact68 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PSphere) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.PSphere)))
private theorem fact69 : PreconnectedSpace TopologyByExample.Wild.PSphere := TopologyByExample.Wild.PSphere.connected
private theorem fact70 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) := TopologyByExample.SphereManifolds.ThreeSphere.asph
private theorem fact71 : ¬(ContractibleSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact72 : SimplyConnectedSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.simply
private theorem fact73 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact74 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact75 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact76 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.ThreeSphere.Stick) := TopologyByExample.SphereManifolds.ThreeSphere.hspace
private theorem fact77 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
  propLogic68 _ _ _ fact72 fact70 (fun _ _ ↦ «conditional_rule.acyclic-simply-connected-implies-aspherical» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact78 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.euler
private theorem fact79 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
  propLogic8 _ _ fact78 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact80 : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact81 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.homology
private theorem fact82 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.ThreeSphere.Stick) := TopologyByExample.SphereManifolds.ThreeSphere.noFpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty TopologyByExample.SphereManifolds.ThreeSphere.Stick := by
  have h123 : Nonempty TopologyByExample.SphereManifolds.ThreeSphere.Stick := inferInstance
  exact h123
private theorem fact84 : ¬(Subsingleton TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
  have _h124 : Nonempty TopologyByExample.SphereManifolds.ThreeSphere.Stick := condition83
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact85 : TopologyByExample.CWComplexSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.cw
private theorem fact86 : PreconnectedSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.connected
private theorem fact87 : CompactSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.compact
private theorem fact88 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
  propLogic61 _ _ _ _ _ fact85 fact86 fact87 fact70 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact89 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) := TopologyByExample.SphereManifolds.ThreeSphere.nonhomogeneous
private theorem fact90 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact91 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.orbits
private theorem fact92 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.hfpp
private theorem fact93 : ¬(ContractibleSpace (sp1)) :=
  propLogic12 _ _ _ Shared02.fact99 («conditional_rule.product-contractible» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact94 : ¬(ContractibleSpace (sp0)) :=
  propLogic34 _ _ _ fact93 («conditional_rule.product-contractible» (X := (sp1)) (Y := (unitInterval)))
private theorem fact95 : SimplyConnectedSpace (sp1) :=
  propLogic9 _ _ _ Shared03.fact25 Shared02.fact54 («conditional_rule.product-simply-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact96 : SimplyConnectedSpace (sp0) :=
  propLogic35 _ _ _ fact95 Shared00.fact78 («conditional_rule.product-simply-connected» (X := (sp1)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition97 : Nonempty TopologyByExample.ThreeSphere := by
  have h141 : Nonempty TopologyByExample.ThreeSphere := inferInstance
  exact h141
private theorem fact98 : TopologyByExample.AbelianFundamentalGroupSpace (sp1) :=
  have _h140 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition25
  have _h142 : Nonempty TopologyByExample.ThreeSphere := condition97
  propLogic9 _ _ _ Shared03.fact26 Shared02.fact55 («conditional_rule.product-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition99 : Nonempty (sp1) := by
  have h145 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition25
  let : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h145
  have h146 : Nonempty TopologyByExample.ThreeSphere := condition97
  let : Nonempty TopologyByExample.ThreeSphere := h146
  have h144 : Nonempty (sp1) := inferInstance
  exact h144
private theorem fact100 : TopologyByExample.AbelianFundamentalGroupSpace (sp0) :=
  have _h147 : Nonempty (sp1) := condition99
  have _h148 : Nonempty unitInterval := condition26
  propLogic35 _ _ _ fact98 Shared00.fact79 («conditional_rule.product-abelian-fundamental-group» (X := (sp1)) (Y := (unitInterval)))
private theorem fact101 : TopologyByExample.FiniteFundamentalGroupSpace (sp1) :=
  have _h152 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition25
  have _h153 : Nonempty TopologyByExample.ThreeSphere := condition97
  propLogic9 _ _ _ Shared03.fact57 Shared01.fact94 («conditional_rule.product-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact102 : TopologyByExample.FiniteFundamentalGroupSpace (sp0) :=
  have _h155 : Nonempty (sp1) := condition99
  have _h156 : Nonempty unitInterval := condition26
  propLogic35 _ _ _ fact101 Shared00.fact89 («conditional_rule.product-finite-fundamental-group» (X := (sp1)) (Y := (unitInterval)))
private theorem fact103 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp1) :=
  have _h160 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition25
  have _h161 : Nonempty TopologyByExample.ThreeSphere := condition97
  propLogic9 _ _ _ Shared02.fact112 Shared02.fact86 («conditional_rule.product-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact104 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp0) :=
  have _h163 : Nonempty (sp1) := condition99
  have _h164 : Nonempty unitInterval := condition26
  propLogic35 _ _ _ fact103 Shared00.fact92 («conditional_rule.product-torsion-free-fundamental-group» (X := (sp1)) (Y := (unitInterval)))
private theorem fact105 : ¬(TopologyByExample.AsphericalSpace (sp1)) :=
  have _h168 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition25
  have _h169 : Nonempty TopologyByExample.ThreeSphere := condition97
  propLogic12 _ _ _ Shared02.fact94 («conditional_rule.product-aspherical» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact106 : ¬(TopologyByExample.AsphericalSpace (sp0)) :=
  have _h171 : Nonempty (sp1) := condition99
  have _h172 : Nonempty unitInterval := condition26
  propLogic34 _ _ _ fact105 («conditional_rule.product-aspherical» (X := (sp1)) (Y := (unitInterval)))
private theorem fact107 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp1)) :=
  propLogic12 _ _ _ Shared02.fact109 («conditional_rule.product-h-space» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact108 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp0)) :=
  propLogic34 _ _ _ fact107 («conditional_rule.product-h-space» (X := (sp1)) (Y := (unitInterval)))
private theorem fact109 : TopologyByExample.EulerCharacteristicZeroSpace (sp1) := TopologyByExample.SphereManifolds.ThreeSphere.eulerProduct
private theorem fact110 : ¬(TopologyByExample.RationallyAcyclicSpace (sp1)) :=
  propLogic8 _ _ fact109 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (sp1)))
private theorem fact111 : ¬(TopologyByExample.AcyclicSpace (sp1)) :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (sp1)))
private theorem fact112 : ¬(TopologyByExample.AcyclicSpace (sp0)) :=
  propLogic36 _ _ _ _ _ Shared00.fact77 fact111 («conditional_rule.product-acyclic-contractible-factor» (X := (sp1)) (Y := (unitInterval)))
private theorem fact113 : ¬(TopologyByExample.RationallyAcyclicSpace (sp0)) :=
  propLogic37 _ _ _ _ _ Shared00.fact77 fact110 («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (sp1)) (Y := (unitInterval)))
private theorem fact114 : TopologyByExample.TrivialFirstHomologySpace (sp1) :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (sp1)))
private theorem fact115 : TopologyByExample.TrivialFirstHomologySpace (sp0) :=
  propLogic38 _ _ _ _ _ Shared00.fact77 fact114 («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (sp1)) (Y := (unitInterval)))
private theorem fact116 : TopologyByExample.TorsionFreeHomologySpace (sp1) := TopologyByExample.SphereManifolds.ThreeSphere.productHomology
private theorem fact117 : TopologyByExample.TorsionFreeHomologySpace (sp0) :=
  propLogic38 _ _ _ _ _ Shared00.fact77 fact116 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (sp1)) (Y := (unitInterval)))
private theorem fact118 : TopologyByExample.EulerCharacteristicZeroSpace (sp0) :=
  propLogic38 _ _ _ _ _ Shared00.fact77 fact109 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (sp1)) (Y := (unitInterval)))
private theorem fact119 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic16 _ _ _ Shared03.fact38 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact120 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic39 _ _ _ fact119 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp1)) (Y := (unitInterval)))
private theorem fact121 : ¬(DiscreteTopology (sp1)) :=
  have _h201 : Nonempty TopologyByExample.ThreeSphere := condition97
  propLogic15 _ _ Shared03.fact54 («conditional_rule.product-discrete-first-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact122 : ¬(DiscreteTopology (sp0)) :=
  have _h203 : Nonempty unitInterval := condition26
  propLogic40 _ _ fact121 («conditional_rule.product-discrete-first-factor» (X := (sp1)) (Y := (unitInterval)))
private theorem fact123 : ¬(Subsingleton (sp0)) :=
  propLogic5 _ _ fact122 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp0)))
private theorem fact124 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have _h208 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition25
  have _h209 : Nonempty TopologyByExample.ThreeSphere := condition97
  propLogic16 _ _ _ Shared02.fact101 («conditional_rule.product-dim-at-most-one-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact125 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h211 : Nonempty (sp1) := condition99
  have _h212 : Nonempty unitInterval := condition26
  propLogic39 _ _ _ fact124 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp1)) (Y := (unitInterval)))
private theorem fact126 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := TopologyByExample.SphereManifolds.ThreeSphere.cylinder
private theorem fact127 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp0)))
private theorem fact128 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic11 _ _ _ Shared03.fact62 Shared02.fact76 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact129 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic41 _ _ _ fact128 Shared02.fact137 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (sp1)) (Y := (unitInterval)))
private theorem fact130 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  have _h222 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := condition25
  have _h223 : Nonempty TopologyByExample.ThreeSphere := condition97
  propLogic16 _ _ _ Shared03.fact69 («conditional_rule.product-hfpp-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact131 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h225 : Nonempty (sp1) := condition99
  have _h226 : Nonempty unitInterval := condition26
  propLogic39 _ _ _ fact130 («conditional_rule.product-hfpp-reflects» (X := (sp1)) (Y := (unitInterval)))
private theorem fact132 : TopologyByExample.CWComplexSpace (sp1) :=
  propLogic13 _ _ _ _ _ Shared03.fact31 Shared02.fact67 Shared02.fact111 («conditional_rule.product-cw-complex-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact133 : LocallyCompactSpace (sp1) :=
  propLogic11 _ _ _ Shared02.fact111 Shared01.fact101 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact134 : TopologyByExample.CWComplexSpace (sp0) :=
  propLogic42 _ _ _ _ _ fact132 Shared02.fact127 fact133 («conditional_rule.product-cw-complex-locally-compact» (X := (sp1)) (Y := (unitInterval)))
private theorem fact135 : PreconnectedSpace (sp1) :=
  propLogic11 _ _ _ Shared03.fact45 Shared02.fact64 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact136 : PreconnectedSpace (sp0) :=
  propLogic41 _ _ _ fact135 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp1)) (Y := (unitInterval)))
private theorem fact137 : CompactSpace (sp1) :=
  propLogic11 _ _ _ Shared03.fact36 Shared02.fact62 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact138 : CompactSpace (sp0) :=
  propLogic41 _ _ _ fact137 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp1)) (Y := (unitInterval)))
private theorem fact139 : ¬(Subsingleton (sp1)) :=
  propLogic5 _ _ fact121 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact140 : TopologyByExample.HomogeneousSpace (sp1) :=
  propLogic11 _ _ _ Shared03.fact61 Shared01.fact100 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact141 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp1)))
-- 0111100001100000001: sphere-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(ContractibleSpace TopologyByExample.Wild.WSphere)) ∧ (SimplyConnectedSpace TopologyByExample.Wild.WSphere) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WSphere) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WSphere) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WSphere) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WSphere)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WSphere) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WSphere) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WSphere)) ∧ (¬(Subsingleton TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WSphere)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WSphere) := ⟨fact1, fact2, fact3, fact4, fact5, fact7, fact8, fact9, fact0, fact10, fact11, fact12, fact13, fact15, fact18, fact19, fact20, fact17, fact21⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (TopologyByExample.Wild.WSphere) = (fun i ↦ (263710 : Nat).testBit i.val) :=
  Core.mk_realises 263710 (dec_false fact1) (dec_true fact2) (dec_true fact3) (dec_true fact4) (dec_true fact5) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact0) (dec_true fact10) (dec_true fact11) (dec_false fact12) (dec_false fact13) (dec_false fact15) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact17) (dec_true fact21)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (263710 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WSphere), inferInstance, ⟨fact6, fact22, fact16⟩, realises31⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WSphere)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WSphere), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact6), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact22), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact16)⟩, Core.mk_realises 263710 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact2)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact3)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact4)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact0)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact10)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact12)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact15)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact21))⟩
-- 0111100001100000010: sphere-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(ContractibleSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (SimplyConnectedSpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(Subsingleton (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.EuclSphere 2 × unitInterval))) := ⟨fact23, fact24, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact39, fact40, fact41, fact42, fact43, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.EuclSphere 2 × unitInterval) = (fun i ↦ (132638 : Nat).testBit i.val) :=
  Core.mk_realises 132638 (dec_false fact23) (dec_true fact24) (dec_true fact27) (dec_true fact28) (dec_true fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_true fact34) (dec_true fact35) (dec_false fact36) (dec_false fact37) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_true fact43) (dec_false fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (132638 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.EuclSphere 2 × unitInterval), inferInstance, ⟨fact45, fact46, fact47⟩, realises42⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.EuclSphere 2 × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.EuclSphere 2 × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact45), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact46), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact47)⟩, Core.mk_realises 132638 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact23)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact24)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact27)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact43)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact44))⟩
-- 0111100001100000000: sphere-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(ContractibleSpace TopologyByExample.Wild.PSphere)) ∧ (SimplyConnectedSpace TopologyByExample.Wild.PSphere) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PSphere) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PSphere) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PSphere) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PSphere)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PSphere) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PSphere) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PSphere)) ∧ (¬(Subsingleton TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PSphere)) := ⟨fact49, fact50, fact51, fact52, fact53, fact55, fact56, fact57, fact48, fact58, fact59, fact60, fact62, fact64, fact66, fact67, fact68, fact63, fact61⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow (TopologyByExample.Wild.PSphere) = (fun i ↦ (1566 : Nat).testBit i.val) :=
  Core.mk_realises 1566 (dec_false fact49) (dec_true fact50) (dec_true fact51) (dec_true fact52) (dec_true fact53) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact48) (dec_true fact58) (dec_true fact59) (dec_false fact60) (dec_false fact62) (dec_false fact64) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact63) (dec_false fact61)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1566 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PSphere), inferInstance, ⟨fact54, fact69, fact65⟩, realises63⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PSphere)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PSphere), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact54), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact69), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact65)⟩, Core.mk_realises 1566 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact50)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact51)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact52)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact58)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact62)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact61))⟩
-- 0111100001110000011: sphere-cross-three-sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(ContractibleSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (SimplyConnectedSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(Subsingleton TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.ThreeSphere.Stick) := ⟨fact71, fact72, fact73, fact74, fact75, fact70, fact76, fact77, fact79, fact80, fact81, fact78, fact82, fact84, fact88, fact89, fact90, fact91, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow (TopologyByExample.SphereManifolds.ThreeSphere.Stick) = (fun i ↦ (396830 : Nat).testBit i.val) :=
  Core.mk_realises 396830 (dec_false fact71) (dec_true fact72) (dec_true fact73) (dec_true fact74) (dec_true fact75) (dec_false fact70) (dec_false fact76) (dec_false fact77) (dec_false fact79) (dec_true fact80) (dec_true fact81) (dec_true fact78) (dec_false fact82) (dec_false fact84) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_true fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (396830 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.SphereManifolds.ThreeSphere.Stick), inferInstance, ⟨fact85, fact86, fact87⟩, realises72⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.SphereManifolds.ThreeSphere.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.SphereManifolds.ThreeSphere.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact85), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact86), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact87)⟩, Core.mk_realises 396830 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact71)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact72)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact73)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact74)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact75)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact70)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact79)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact80)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact81)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact78)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact82)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact88)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact89)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact90)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact91)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact92))⟩
-- 0111100001110000010: sphere-cross-three-sphere-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(ContractibleSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (SimplyConnectedSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.AsphericalSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.TrivialFirstHomologySpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (TopologyByExample.TorsionFreeHomologySpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(Subsingleton ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) := ⟨fact94, fact96, fact100, fact102, fact104, fact106, fact108, fact112, fact113, fact115, fact117, fact118, fact120, fact123, fact125, fact126, fact127, fact129, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval) = (fun i ↦ (134686 : Nat).testBit i.val) :=
  Core.mk_realises 134686 (dec_false fact94) (dec_true fact96) (dec_true fact100) (dec_true fact102) (dec_true fact104) (dec_false fact106) (dec_false fact108) (dec_false fact112) (dec_false fact113) (dec_true fact115) (dec_true fact117) (dec_true fact118) (dec_false fact120) (dec_false fact123) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_true fact129) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134686 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval), inferInstance, ⟨fact134, fact136, fact138⟩, realises78⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact134), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact136), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact138)⟩, Core.mk_realises 134686 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact94)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact96)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact100)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact102)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact104)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact108)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact113)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact115)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact117)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact120)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact123)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact127)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact131))⟩
-- 0111100001110001010: sphere-cross-three-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(ContractibleSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (SimplyConnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (¬(Subsingleton (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) := ⟨fact93, fact95, fact98, fact101, fact103, fact105, fact107, fact111, fact110, fact114, fact116, fact109, fact119, fact139, fact124, fact140, fact141, fact128, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) = (fun i ↦ (167454 : Nat).testBit i.val) :=
  Core.mk_realises 167454 (dec_false fact93) (dec_true fact95) (dec_true fact98) (dec_true fact101) (dec_true fact103) (dec_false fact105) (dec_false fact107) (dec_false fact111) (dec_false fact110) (dec_true fact114) (dec_true fact116) (dec_true fact109) (dec_false fact119) (dec_false fact139) (dec_false fact124) (dec_true fact140) (dec_false fact141) (dec_true fact128) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (167454 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere), inferInstance, ⟨fact132, fact135, fact137⟩, realises80⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact132), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact135), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact137)⟩, Core.mk_realises 167454 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact93)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact95)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact98)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact110)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact114)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact116)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact109)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact119)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact141)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact128)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact130))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
