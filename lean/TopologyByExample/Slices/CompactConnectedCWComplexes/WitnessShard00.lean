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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
Generated witness proof shard 00 for explicit study spaces.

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
private noncomputable abbrev sp0 := Circle × TopologyByExample.RealProjectivePlane
private theorem fact0 : TopologyByExample.HomogeneousSpace (sp0) :=
  propLogic11 _ _ _ Shared00.fact23 Shared03.fact64 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact1 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ Shared02.fact44 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp0)))
private theorem fact2 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.notAspherical
private theorem fact3 : ¬(ContractibleSpace TopologyByExample.CircleRP2Stick) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.CircleRP2Stick)))
private theorem fact4 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.infiniteGroup
private theorem fact5 : ¬(SimplyConnectedSpace TopologyByExample.CircleRP2Stick) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.CircleRP2Stick)))
private theorem fact6 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.abelian
private theorem fact7 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.groupTorsion
private theorem fact8 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.noHSpace
private theorem fact9 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.euler
private theorem fact10 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CircleRP2Stick) :=
  propLogic8 _ _ fact9 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.CircleRP2Stick)))
private theorem fact11 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.CircleRP2Stick) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.CircleRP2Stick)))
private theorem fact12 : TopologyByExample.CWComplexSpace TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.cw
private theorem fact13 : PreconnectedSpace TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.connected
private theorem fact14 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.noFpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition15 : Nonempty TopologyByExample.CircleRP2Stick := by
  have h15 : Nonempty TopologyByExample.CircleRP2Stick := inferInstance
  exact h15
private theorem fact16 : ¬(Subsingleton TopologyByExample.CircleRP2Stick) :=
  have _h16 : Nonempty TopologyByExample.CircleRP2Stick := condition15
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.CircleRP2Stick)))
private theorem fact17 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CircleRP2Stick) :=
  propLogic17 _ _ _ _ _ _ fact12 fact13 fact6 fact16 fact5 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.CircleRP2Stick)) (h5 := h5))
private theorem fact18 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CircleRP2Stick) :=
  propLogic21 _ _ _ _ _ _ fact12 fact13 fact6 fact16 fact7 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.CircleRP2Stick)) (h5 := h5))
private theorem fact19 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.dimension
private theorem fact20 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.nonhomogeneous
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CircleRP2Stick) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.CircleRP2Stick)))
private theorem fact22 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.finitelyManyOrbits
private theorem fact23 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.hfpp
private theorem fact24 : CompactSpace TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.compact
private theorem fact25 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTubeP) := TopologyByExample.Wild.WTubeP.asph
private theorem fact26 : ¬(ContractibleSpace TopologyByExample.Wild.WTubeP) :=
  propLogic5 _ _ fact25 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.WTubeP)))
private theorem fact27 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTubeP) := TopologyByExample.Wild.WTubeP.finite
private theorem fact28 : ¬(SimplyConnectedSpace TopologyByExample.Wild.WTubeP) :=
  propLogic5 _ _ fact27 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WTubeP)))
private theorem fact29 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTubeP := TopologyByExample.Wild.WTubeP.abelian
private theorem fact30 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTubeP) := TopologyByExample.Wild.WTubeP.torsion
private theorem fact31 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTubeP) := TopologyByExample.Wild.WTubeP.hspace
private theorem fact32 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTubeP := TopologyByExample.Wild.WTubeP.euler
private theorem fact33 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTubeP) :=
  propLogic8 _ _ fact32 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WTubeP)))
private theorem fact34 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTubeP) :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WTubeP)))
private theorem fact35 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTubeP := TopologyByExample.Wild.WTubeP.cw
private theorem fact36 : PreconnectedSpace TopologyByExample.Wild.WTubeP := TopologyByExample.Wild.WTubeP.connected
private theorem fact37 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTubeP) := TopologyByExample.Wild.WTubeP.fpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition38 : Nonempty TopologyByExample.Wild.WTubeP := by
  have h33 : Nonempty TopologyByExample.Wild.WTubeP := inferInstance
  exact h33
private theorem fact39 : ¬(Subsingleton TopologyByExample.Wild.WTubeP) :=
  have _h34 : Nonempty TopologyByExample.Wild.WTubeP := condition38
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTubeP)))
private theorem fact40 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTubeP) :=
  propLogic17 _ _ _ _ _ _ fact35 fact36 fact29 fact39 fact28 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.WTubeP)) (h5 := h5))
private theorem fact41 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTubeP) :=
  propLogic21 _ _ _ _ _ _ fact35 fact36 fact29 fact39 fact30 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.Wild.WTubeP)) (h5 := h5))
private theorem fact42 : CompactSpace TopologyByExample.Wild.WTubeP := TopologyByExample.Wild.WTubeP.compact
private theorem fact43 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTubeP) := TopologyByExample.Wild.WTubeP.orbits
private theorem fact44 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTubeP) :=
  propLogic25 _ _ _ _ fact35 fact42 fact43 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTubeP)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTubeP) :=
  propLogic5 _ _ fact43 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTubeP)))
private theorem fact46 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTubeP) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.WTubeP)))
private theorem fact47 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTubeP := TopologyByExample.Wild.WTubeP.hfpp
private theorem fact48 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTubeP) := TopologyByExample.Wild.PTubeP.asph
private theorem fact49 : ¬(ContractibleSpace TopologyByExample.Wild.PTubeP) :=
  propLogic5 _ _ fact48 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.PTubeP)))
private theorem fact50 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTubeP) := TopologyByExample.Wild.PTubeP.finite
private theorem fact51 : ¬(SimplyConnectedSpace TopologyByExample.Wild.PTubeP) :=
  propLogic5 _ _ fact50 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PTubeP)))
private theorem fact52 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTubeP := TopologyByExample.Wild.PTubeP.abelian
private theorem fact53 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTubeP) := TopologyByExample.Wild.PTubeP.torsion
private theorem fact54 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTubeP) := TopologyByExample.Wild.PTubeP.hspace
private theorem fact55 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTubeP := TopologyByExample.Wild.PTubeP.euler
private theorem fact56 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTubeP) :=
  propLogic8 _ _ fact55 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PTubeP)))
private theorem fact57 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTubeP) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PTubeP)))
private theorem fact58 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTubeP := TopologyByExample.Wild.PTubeP.cw
private theorem fact59 : PreconnectedSpace TopologyByExample.Wild.PTubeP := TopologyByExample.Wild.PTubeP.connected
private theorem fact60 : ¬(Subsingleton TopologyByExample.Wild.PTubeP) :=
  propLogic5 _ _ fact48 (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (TopologyByExample.Wild.PTubeP)))
private theorem fact61 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTubeP) :=
  propLogic17 _ _ _ _ _ _ fact58 fact59 fact52 fact60 fact51 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.PTubeP)) (h5 := h5))
private theorem fact62 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTubeP) :=
  propLogic21 _ _ _ _ _ _ fact58 fact59 fact52 fact60 fact53 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.Wild.PTubeP)) (h5 := h5))
private theorem fact63 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTubeP) := TopologyByExample.Wild.PTubeP.hfpp
private theorem fact64 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTubeP) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PTubeP)))
private theorem fact65 : CompactSpace TopologyByExample.Wild.PTubeP := TopologyByExample.Wild.PTubeP.compact
private theorem fact66 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTubeP) := TopologyByExample.Wild.PTubeP.orbits
private theorem fact67 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTubeP) :=
  propLogic25 _ _ _ _ fact58 fact65 fact66 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTubeP)))
private theorem fact68 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTubeP) :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTubeP)))
private theorem fact69 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTubeP) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.PTubeP)))
-- 0010111000110011110: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(ContractibleSpace Circle)) ∧ (¬(SimplyConnectedSpace Circle)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace Circle) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace Circle)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace Circle) ∧ (TopologyByExample.AsphericalSpace Circle) ∧ (TopologyByExample.AdmitsHSpaceStructure Circle) ∧ (¬(TopologyByExample.AcyclicSpace Circle)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace Circle)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace Circle)) ∧ (TopologyByExample.TorsionFreeHomologySpace Circle) ∧ (TopologyByExample.EulerCharacteristicZeroSpace Circle) ∧ (¬(TopologyByExample.FixedPointProperty Circle)) ∧ (¬(Subsingleton Circle)) ∧ (TopologyByExample.DimAtMostOneSpace Circle) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Circle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Circle)) := ⟨Shared02.fact21, Shared02.fact47, Shared02.fact4, Shared02.fact32, Shared02.fact85, Shared00.fact7, Shared02.fact3, Shared00.fact6, Shared00.fact25, Shared00.fact5, Shared00.fact28, Shared00.fact16, Shared02.fact41, Shared02.fact40, Shared02.fact34, Shared00.fact23, Shared02.fact2, Shared02.fact35, Shared02.fact45⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow (Circle) = (fun i ↦ (248948 : Nat).testBit i.val) :=
  Core.mk_realises 248948 (dec_false Shared02.fact21) (dec_false Shared02.fact47) (dec_true Shared02.fact4) (dec_false Shared02.fact32) (dec_true Shared02.fact85) (dec_true Shared00.fact7) (dec_true Shared02.fact3) (dec_false Shared00.fact6) (dec_false Shared00.fact25) (dec_false Shared00.fact5) (dec_true Shared00.fact28) (dec_true Shared00.fact16) (dec_false Shared02.fact41) (dec_false Shared02.fact40) (dec_true Shared02.fact34) (dec_true Shared00.fact23) (dec_true Shared02.fact2) (dec_true Shared02.fact35) (dec_false Shared02.fact45)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (248948 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle), inferInstance, ⟨Shared02.fact23, Shared02.fact17, Shared02.fact14⟩, realises7⟩
  | let smallEquiv := (equivShrink.{0} (Circle)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared02.fact23), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared02.fact17), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact14)⟩, Core.mk_realises 248948 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact47)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared02.fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact32)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared02.fact85)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr Shared00.fact7)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr Shared02.fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared00.fact5)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr Shared00.fact28)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr Shared00.fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared02.fact41)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr Shared02.fact40)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr Shared02.fact34)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr Shared00.fact23)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr Shared02.fact2)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared02.fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared02.fact45))⟩
-- 0010000000010001010: circle-cross-real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(ContractibleSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(SimplyConnectedSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(Subsingleton (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.RealProjectivePlane))) := ⟨Shared02.fact22, Shared02.fact48, Shared02.fact8, Shared02.fact33, Shared02.fact51, Shared02.fact13, Shared02.fact44, Shared02.fact11, Shared02.fact10, Shared02.fact53, Shared02.fact52, Shared02.fact9, Shared02.fact42, Shared02.fact49, Shared02.fact28, fact0, fact1, Shared02.fact39, Shared02.fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (Circle × TopologyByExample.RealProjectivePlane) = (fun i ↦ (165892 : Nat).testBit i.val) :=
  Core.mk_realises 165892 (dec_false Shared02.fact22) (dec_false Shared02.fact48) (dec_true Shared02.fact8) (dec_false Shared02.fact33) (dec_false Shared02.fact51) (dec_false Shared02.fact13) (dec_false Shared02.fact44) (dec_false Shared02.fact11) (dec_false Shared02.fact10) (dec_false Shared02.fact53) (dec_false Shared02.fact52) (dec_true Shared02.fact9) (dec_false Shared02.fact42) (dec_false Shared02.fact49) (dec_false Shared02.fact28) (dec_true fact0) (dec_false fact1) (dec_true Shared02.fact39) (dec_false Shared02.fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (165892 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × TopologyByExample.RealProjectivePlane), inferInstance, ⟨Shared02.fact26, Shared02.fact20, Shared02.fact16⟩, realises26⟩
  | let smallEquiv := (equivShrink.{0} (Circle × TopologyByExample.RealProjectivePlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × TopologyByExample.RealProjectivePlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared02.fact26), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared02.fact20), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared02.fact16)⟩, Core.mk_realises 165892 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact22)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact48)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared02.fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact13)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr Shared02.fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared02.fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr Shared02.fact52)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr Shared02.fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared02.fact42)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr Shared02.fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared02.fact28)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact1)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared02.fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared02.fact46))⟩
-- 0010000000010000011: circle-cross-real-projective-plane-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(ContractibleSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.CircleRP2Stick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CircleRP2Stick) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CircleRP2Stick)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CircleRP2Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleRP2Stick)) ∧ (¬(Subsingleton TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CircleRP2Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CircleRP2Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CircleRP2Stick) := ⟨fact3, fact5, fact6, fact4, fact7, fact2, fact8, fact11, fact10, fact17, fact18, fact9, fact14, fact16, fact19, fact20, fact21, fact22, fact23⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow (TopologyByExample.CircleRP2Stick) = (fun i ↦ (395268 : Nat).testBit i.val) :=
  Core.mk_realises 395268 (dec_false fact3) (dec_false fact5) (dec_true fact6) (dec_false fact4) (dec_false fact7) (dec_false fact2) (dec_false fact8) (dec_false fact11) (dec_false fact10) (dec_false fact17) (dec_false fact18) (dec_true fact9) (dec_false fact14) (dec_false fact16) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true fact22) (dec_true fact23)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (395268 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CircleRP2Stick), inferInstance, ⟨fact12, fact13, fact24⟩, realises27⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CircleRP2Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CircleRP2Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact12), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact13), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact24)⟩, Core.mk_realises 395268 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact8)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact11)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact10)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact9)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact16)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact21)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact23))⟩
-- 0010000000010000001: circle-cross-real-projective-plane-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(ContractibleSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WTubeP)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTubeP) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTubeP)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTubeP) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTubeP)) ∧ (¬(Subsingleton TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTubeP)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTubeP) := ⟨fact26, fact28, fact29, fact27, fact30, fact25, fact31, fact34, fact33, fact40, fact41, fact32, fact37, fact39, fact44, fact45, fact46, fact43, fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow (TopologyByExample.Wild.WTubeP) = (fun i ↦ (264196 : Nat).testBit i.val) :=
  Core.mk_realises 264196 (dec_false fact26) (dec_false fact28) (dec_true fact29) (dec_false fact27) (dec_false fact30) (dec_false fact25) (dec_false fact31) (dec_false fact34) (dec_false fact33) (dec_false fact40) (dec_false fact41) (dec_true fact32) (dec_false fact37) (dec_false fact39) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact43) (dec_true fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (264196 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WTubeP), inferInstance, ⟨fact35, fact36, fact42⟩, realises37⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WTubeP)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WTubeP), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact35), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact36), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact42)⟩, Core.mk_realises 264196 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact28)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact27)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact30)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact31)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact33)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact40)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact41)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact39)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact43)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact47))⟩
-- 0010000000010000000: circle-cross-real-projective-plane-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(ContractibleSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PTubeP)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTubeP) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTubeP)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTubeP) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTubeP)) ∧ (¬(Subsingleton TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTubeP)) := ⟨fact49, fact51, fact52, fact50, fact53, fact48, fact54, fact57, fact56, fact61, fact62, fact55, fact64, fact60, fact67, fact68, fact69, fact66, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow (TopologyByExample.Wild.PTubeP) = (fun i ↦ (2052 : Nat).testBit i.val) :=
  Core.mk_realises 2052 (dec_false fact49) (dec_false fact51) (dec_true fact52) (dec_false fact50) (dec_false fact53) (dec_false fact48) (dec_false fact54) (dec_false fact57) (dec_false fact56) (dec_false fact61) (dec_false fact62) (dec_true fact55) (dec_false fact64) (dec_false fact60) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact66) (dec_false fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2052 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PTubeP), inferInstance, ⟨fact58, fact59, fact65⟩, realises58⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PTubeP)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PTubeP), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact58), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact59), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact65)⟩, Core.mk_realises 2052 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact49)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact51)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact54)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact56)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact69)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact63))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
