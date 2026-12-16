/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared00
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomotopyMoreLocal
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LocalOrder
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.ManifoldArcs
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SineCurveArcs
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
import TopologyByExample.Theorems.SmallClasses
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
import TopologyByExample.Theorems.WarsawCircleHomology
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 04 for explicit study spaces.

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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
private noncomputable abbrev spK2IIK2XINSHG := (Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)
private noncomputable abbrev sp34VOCRSYYAJ5 := (ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))
private noncomputable abbrev spU7VM4GSLD26M := (ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))
private noncomputable abbrev spDAZ6T6A57PK2 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
private noncomputable abbrev spGN2TZN62XIYQ := (Circle) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev spTWQV4RORB3UF := (Circle) × (TopologyByExample.MetricFan)
private noncomputable abbrev spYDXTPH4RM3D6 := (Circle) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev spL5AXPLVAZT3N := (Circle) ⊕ (TopologyByExample.RSWSpace)
private noncomputable abbrev spQNXGTUQE5MF2 := (ℝ) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp5PTZHG6ON5HQ := ((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private theorem factGSYTQPN2CSKF : PreconnectedSpace (spGN2TZN62XIYQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact7IOEVKABKI3D Shared00.factZCGSKWEGSZHV (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact5MJ47I2HADHE : TopologyByExample.PathPreconnectedSpace (spGN2TZN62XIYQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact4KY3B2TUSJY7 Shared00.factYYUS5R4W7LF3 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factWXTQVRQEWAMM : LocallyConnectedSpace (spGN2TZN62XIYQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factBAXPULWZJPXK Shared00.fact2JC6ZII3BEOU (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h8 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionN6JMIH2HO5XB : Nonempty TopologyByExample.RigidRealPower := by
  have h10 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h10
private theorem factCQYXA5H4B7CI : ¬(TopologyByExample.BiconnectedSpace (spGN2TZN62XIYQ)) :=
  have _h9 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h11 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicNACS6WE5I6RT _ _ _ Shared00.factM35NSLEKYFDJ («conditional_rule.product-biconnected-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factDLAX7HYV4HHA : ¬(TopologyByExample.HasDispersionPoint (spGN2TZN62XIYQ)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact2DLSVGBFGUA4 («conditional_rule.product-has-dispersion-point-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factD73BQ6OE3VXN : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spGN2TZN62XIYQ)) :=
  have _h16 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h17 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factE5O74DQ6ZXEW («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factKRHOYWLERJY6 : ¬(TotallyDisconnectedSpace (spGN2TZN62XIYQ)) :=
  have _h20 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h21 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSBM5QDAJRNIY («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factCSMJZFRSB2LQ : ¬(TotallySeparatedSpace (spGN2TZN62XIYQ)) :=
  have _h24 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h25 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factISEMBO7MPWH5 : ¬(ZeroDimensionalSpace (spGN2TZN62XIYQ)) :=
  have _h28 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h29 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factXVLQ2K33GTM6 : ¬(TopologyByExample.ScatteredSpace (spGN2TZN62XIYQ)) :=
  have _h32 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h33 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factDPPUW3BWFKDI : ¬(DiscreteTopology (spGN2TZN62XIYQ)) :=
  have _h36 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFMFBO3QBI4TO _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factYKMPHTEGVMIF : ¬(TopologyByExample.PunctiformSpace (spGN2TZN62XIYQ)) :=
  have _h39 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h40 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicNACS6WE5I6RT _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factRXELJO2Y6D3R : ¬(TopologyByExample.HasCountableDispersionSet (spGN2TZN62XIYQ)) :=
  have _h43 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h44 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factMZSPRTTZQJQL («conditional_rule.product-has-countable-dispersion-set-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factV43KXFZMIFBB : ¬(ContractibleSpace (spGN2TZN62XIYQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5BF4YIWU5KYP («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factOY4O6QYHSHBQ : ¬(TopologyByExample.FixedPointProperty (spGN2TZN62XIYQ)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factULPJH2ZDQPVJ : ¬(CompactSpace (spGN2TZN62XIYQ)) :=
  have _h51 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h52 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDV54MVCRK2QE («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factK5LSORJAJSGL : ¬(LocallyCompactSpace (spGN2TZN62XIYQ)) :=
  have _h55 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h56 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factOVEFNQJPGESP («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact55EIETIHWN2Y : ¬(SigmaCompactSpace (spGN2TZN62XIYQ)) :=
  have _h59 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h60 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJM52IIQFXWEG («conditional_rule.product-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factEP6YDLN7MCYG : ¬(TopologyByExample.NowhereLocallyCompactSpace (spGN2TZN62XIYQ)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factK6VRVHNZ5WVX Shared00.factOFFJMPK4Z3FG («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factHVRSFMQ4SOV2 : ¬(TopologyByExample.HasIsolatedPoint (spGN2TZN62XIYQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factG3RFBMITES34 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factZEWUIUEQRFTE : ¬(WeaklyLocallyCompactSpace (spGN2TZN62XIYQ)) :=
  have _h68 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h69 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEMFMCKBJEJV4 («conditional_rule.product-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factNOE55KOX5S5V : ¬(TopologyByExample.HomogeneousSpace (spGN2TZN62XIYQ)) :=
  propLogicNBUBIG26CRZ5 _ _ _ factZEWUIUEQRFTE factEP6YDLN7MCYG (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (spGN2TZN62XIYQ)) (h2 := h2))
private theorem fact4LGN42K5JH7A : ¬(TopologyByExample.BihomogeneousSpace (spGN2TZN62XIYQ)) :=
  propLogicHSOW4744KAQM _ _ factNOE55KOX5S5V (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spGN2TZN62XIYQ)))
private theorem fact4J3JGMOUCL7P : SecondCountableTopology (spGN2TZN62XIYQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factZMIH2WLE7WN7 Shared00.fact6QZCIW6IW26G (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7H5A4UYYLLRK : TopologicalSpace.IsCompletelyMetrizableSpace (spGN2TZN62XIYQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factKXM4P5V2OUKI Shared00.factPGLCGSRQYCOH (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factPPUI3ZHXXKZQ : BaireSpace (spGN2TZN62XIYQ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact7H5A4UYYLLRK (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (spGN2TZN62XIYQ)))
private theorem fact2TDLWDIGSNSP : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spGN2TZN62XIYQ)) :=
  propLogicQOILV35227B2 _ _ _ _ _ factGSYTQPN2CSKF fact4J3JGMOUCL7P factPPUI3ZHXXKZQ factNOE55KOX5S5V (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (spGN2TZN62XIYQ)))
private theorem factMAQHXOKA4MF4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spGN2TZN62XIYQ)) :=
  propLogicHSOW4744KAQM _ _ fact4LGN42K5JH7A (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spGN2TZN62XIYQ)))
private theorem factU5QEEPETP7TF : ¬(TopologyByExample.RigidSpace (spGN2TZN62XIYQ)) :=
  have _h85 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h86 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factORQUZQ6IKTPR : ¬(∃ o : LinearOrder (spGN2TZN62XIYQ), @OrderTopology (spGN2TZN62XIYQ) _ o.toPreorder) :=
  have _h89 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h90 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factHX7DJF3KQS3K («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4U6TGRZBUO4A : ¬(TopologyByExample.EmbeddableInRealLine (spGN2TZN62XIYQ)) :=
  have _h93 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h94 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6XSIBGJM5SVG _ _ _ Shared00.factE5O74DQ6ZXEW Shared00.factANPGXAWWUOK6 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factNNG3NG7W7TMP : ¬(TopologyByExample.DimAtMostOneSpace (spGN2TZN62XIYQ)) :=
  have _h97 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h98 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factRKSCUJ3OCL6O («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factO7C2B2ZJGGYL : ¬(TopologyByExample.FiniteDimensionalSpace (spGN2TZN62XIYQ)) :=
  have _h101 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h102 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact5X32ZFH5WYPG («conditional_rule.product-finite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factLN4NIO6OKRAA : ¬(TopologyByExample.CountableDimensionalSpace (spGN2TZN62XIYQ)) :=
  have _h105 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h106 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factXWM4BUK3ZI7A («conditional_rule.product-countable-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factAH6X3T4ZWWFQ : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spGN2TZN62XIYQ)) :=
  have _h109 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h110 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factJBC4LEDDAR6J («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3HVLXDJYKZWC : TopologicalSpace.SeparableSpace (spGN2TZN62XIYQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factTGINRJEPPBZW Shared00.factE4OOPVUDXAUW (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQCNIAT7XBREJ : Nonempty TopologyByExample.RSWSpace := by
  have h116 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h116
private theorem factWAMLIWIXCQNX : ¬(PreconnectedSpace (spL5AXPLVAZT3N)) :=
  have _h115 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h117 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact3T2XCMKS7QQA : ¬(TopologyByExample.PathPreconnectedSpace (spL5AXPLVAZT3N)) :=
  have _h120 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h121 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact7LBO37N5TUTZ : ¬(DiscreteTopology TopologyByExample.RSWSpace) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factFXME6ISY7GRK (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.RSWSpace)))
private theorem factWT6K5JUDLEWV : ¬(LocallyConnectedSpace TopologyByExample.RSWSpace) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared00.factC4AZTVB7FEHL fact7LBO37N5TUTZ (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem factEB54H7OYSLDM : ¬(LocallyConnectedSpace (spL5AXPLVAZT3N)) :=
  propLogicFV2LFWBCLOWO _ _ _ factWT6K5JUDLEWV («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factFHJTIY3JACEO : ¬(TopologyByExample.BiconnectedSpace (spL5AXPLVAZT3N)) :=
  propLogicHSOW4744KAQM _ _ factWAMLIWIXCQNX (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spL5AXPLVAZT3N)))
private theorem factHO34M7WX24B2 : T1Space (spL5AXPLVAZT3N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOVXCWNN4WN4W Shared00.factCDKTORFZXB7I («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factWF2MVS3VP65T : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spL5AXPLVAZT3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factE5O74DQ6ZXEW («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factOZV4JGYEQUN4 : ¬(TopologyByExample.HasDispersionPoint (spL5AXPLVAZT3N)) :=
  propLogicNXLAYIACK4BU _ _ _ factHO34M7WX24B2 factWF2MVS3VP65T (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spL5AXPLVAZT3N)))
private theorem factTQYVEEI54PXZ : ¬(TotallyDisconnectedSpace (spL5AXPLVAZT3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSBM5QDAJRNIY («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factG674I7QTVIJ7 : ¬(TotallySeparatedSpace (spL5AXPLVAZT3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factVFEFKPF2MURO : ¬(ZeroDimensionalSpace (spL5AXPLVAZT3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factMBJGBVCMPIIQ : ¬(TopologyByExample.ScatteredSpace (spL5AXPLVAZT3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact7O2WYISYISNV : ¬(DiscreteTopology (spL5AXPLVAZT3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factG4VGCBCX5IGJ : ¬(TopologyByExample.PunctiformSpace (spL5AXPLVAZT3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factCPXY7PBB6IHN : TopologyByExample.HasCountableDispersionSet (spL5AXPLVAZT3N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYNCBYVREKFPJ Shared00.factFOTLYE3KENGR («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact7U2CIU3XXYH2 : ¬(ContractibleSpace (spL5AXPLVAZT3N)) :=
  propLogicHSOW4744KAQM _ _ fact3T2XCMKS7QQA (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spL5AXPLVAZT3N)))
private theorem factKD5TJ4OR3EZP : ¬(TopologyByExample.FixedPointProperty (spL5AXPLVAZT3N)) :=
  propLogicBTI3WTX5LYSO _ _ factWAMLIWIXCQNX (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spL5AXPLVAZT3N)))
private theorem factCYJVHMCQSPHU : ¬(CompactSpace (spL5AXPLVAZT3N)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBLQNIO7V25WD («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factT2LLEJ7KYBNA : ¬(LocallyCompactSpace (spL5AXPLVAZT3N)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factP7SN3OIRVANH («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factZJEC7ZEO2MMH : ¬(SigmaCompactSpace (spL5AXPLVAZT3N)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJ3RD2MZJFX3K («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factNGAYKAOG3BVF : ¬(TopologyByExample.NowhereLocallyCompactSpace (spL5AXPLVAZT3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factK6VRVHNZ5WVX («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factKA36EBMLBS6L : TopologyByExample.HasIsolatedPoint (spL5AXPLVAZT3N) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.fact47UK34ZFU3HM («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHEEW7LU6CTCF : Nontrivial Circle := by
  have h166 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h166
private theorem fact4Y5JFLRQ64J6 : ¬(TopologyByExample.HomogeneousSpace (spL5AXPLVAZT3N)) :=
  have _h167 : Nontrivial Circle := conditionHEEW7LU6CTCF
  have _h168 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared00.fact7IOEVKABKI3D Shared00.factC4AZTVB7FEHL («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factIROHQPKCNYQN : ¬(TopologyByExample.BihomogeneousSpace (spL5AXPLVAZT3N)) :=
  propLogicHSOW4744KAQM _ _ fact4Y5JFLRQ64J6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spL5AXPLVAZT3N)))
private theorem factKLBZSTVQH7FG : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_countableDenseHomogeneous
private theorem factYIKBYZ24SSUB : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spL5AXPLVAZT3N)) :=
  have _h173 : Nontrivial Circle := conditionHEEW7LU6CTCF
  have _h174 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogic5J7ECALSKQ54 _ _ _ _ _ _ _ _ _ _ _ Shared00.factTGINRJEPPBZW Shared00.factKKQ7LAOY4JZI Shared00.fact7IOEVKABKI3D Shared00.factC4AZTVB7FEHL factKLBZSTVQH7FG («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factWPI4A47RP2XA : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spL5AXPLVAZT3N)) :=
  propLogicHSOW4744KAQM _ _ factIROHQPKCNYQN (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spL5AXPLVAZT3N)))
private theorem factJOJ7J4FJUU4O : ¬(TopologyByExample.RigidSpace (spL5AXPLVAZT3N)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact7OHMIIJRDVAI : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.RSWSpace) :=
  propLogic2SQ2YRDKP7F7 _ _ _ _ Shared00.factC4AZTVB7FEHL Shared00.factMUPBXKDN7H6R Shared00.factURSOLJ46GCGQ (fun _ _ _ ↦ «conditional_rule.locally-orderable-totally-disconnected-regular-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem factJZL25HM4CT22 : ¬(TopologyByExample.LocallyOrderableSpace (spL5AXPLVAZT3N)) :=
  propLogicJTINVRQPEKBV _ _ _ fact7OHMIIJRDVAI («conditional_rule.sum-locally-orderable-reflects» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQGJWG4CQX5LT : ¬(∃ o : LinearOrder (spL5AXPLVAZT3N), @OrderTopology (spL5AXPLVAZT3N) _ o.toPreorder) := by
  have h185 : (∃ o : LinearOrder (spL5AXPLVAZT3N), @OrderTopology (spL5AXPLVAZT3N) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (spL5AXPLVAZT3N)) := by
    clear * -
    let X : Type _ := spL5AXPLVAZT3N
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (spL5AXPLVAZT3N))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (spL5AXPLVAZT3N))
  have h180 : ¬(∃ o : LinearOrder (spL5AXPLVAZT3N), @OrderTopology (spL5AXPLVAZT3N) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (spL5AXPLVAZT3N), @OrderTopology (spL5AXPLVAZT3N) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (spL5AXPLVAZT3N)) factJZL25HM4CT22 h185
  exact h180
private theorem fact7LOEOZ6ULWCC : ¬(TopologyByExample.EmbeddableInRealLine (spL5AXPLVAZT3N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact34FNPVYI4EDS («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact5GDPLS76QS6B : ¬(TopologyByExample.DimAtMostOneSpace (spL5AXPLVAZT3N)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2FIUR2SU7JSB («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factWNFXB5HCDQIX : ¬(TopologyByExample.FiniteDimensionalSpace (spL5AXPLVAZT3N)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNZKI5HY4CGPF («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factVZENZT42ZFOJ : ¬(TopologyByExample.CountableDimensionalSpace (spL5AXPLVAZT3N)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factM6J66YFFA5PK («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact5TDH24CB5SUV : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spL5AXPLVAZT3N)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXXBER7L7FV5J («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem factE5I7URFTS63Y : TopologicalSpace.IsCompletelyMetrizableSpace (spL5AXPLVAZT3N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKXM4P5V2OUKI Shared00.factIMR7GZXSBMUH («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact36LLMYMNO3YM : TopologicalSpace.SeparableSpace (spL5AXPLVAZT3N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTGINRJEPPBZW Shared00.factKKQ7LAOY4JZI («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact53MEYLMN6XTW : ¬(PreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared00.factC4AZTVB7FEHL fact7LBO37N5TUTZ (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem factT23DU4WWUUHY : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.RSWSpace)) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared00.factDVT4JGD4JG4I Shared00.factFXME6ISY7GRK (fun h1 _ ↦ «conditional_rule.open-path-components-totally-separated-implies-compact-open-homeo-group» (X := (TopologyByExample.RSWSpace)) (h1 := h1))
private theorem factVIBS2U2KKCDD : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace) :=
  propLogicBTI3WTX5LYSO _ _ factT23DU4WWUUHY (fun _ ↦ «conditional_rule.path-connected-implies-open-path-components» (X := (TopologyByExample.RSWSpace)))
private theorem factJ5XW5X6OX3GG : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace) :=
  propLogicHSOW4744KAQM _ _ fact53MEYLMN6XTW (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem factL4AWRRICNKXN : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace) :=
  propLogicBTI3WTX5LYSO _ _ factJ5XW5X6OX3GG (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RSWSpace)))
private theorem factUA4N2MFD6W57 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace) :=
  propLogicYBXLQPAK6EFF _ _ _ Shared00.factQJRYOIWHB32W Shared00.factURSOLJ46GCGQ (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.RSWSpace)))
private theorem factK2LSQQHE6OPG : ¬(ContractibleSpace TopologyByExample.RSWSpace) :=
  propLogicHSOW4744KAQM _ _ factVIBS2U2KKCDD (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RSWSpace)))
private theorem factSO3H5233VUT6 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact53MEYLMN6XTW (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RSWSpace)))
private theorem factAWG577S4D4T3 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ Shared00.fact47UK34ZFU3HM fact7LBO37N5TUTZ (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RSWSpace)))
private theorem factBOC3REXRVYM4 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace) :=
  propLogicHSOW4744KAQM _ _ factAWG577S4D4T3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem factSYBJ4HCY4SSO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace) :=
  propLogicHSOW4744KAQM _ _ factBOC3REXRVYM4 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RSWSpace)))
private theorem factSTAAKZ4UXG45 : ¬(TopologyByExample.GeneralizedOrderedSpace TopologyByExample.RSWSpace) :=
  propLogicPO62FX7M2V75 _ _ _ Shared00.factC4AZTVB7FEHL Shared00.factEYIZXKY67LQS (fun _ _ ↦ «conditional_rule.go-space-totally-disconnected-implies-ultranormal» (X := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOUDOBJQ4UKJQ : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := by
  have h225 : (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.RSWSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RSWSpace
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.RSWSpace)
    | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.RSWSpace)
  have h222 : ¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) := propLogicBTI3WTX5LYSO (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.RSWSpace) (∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder) factSTAAKZ4UXG45 h225
  exact h222
private theorem factZFH4MPA2PTDU : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace) :=
  propLogicPO62FX7M2V75 _ _ _ Shared00.factHXPMKIAFROSB Shared00.factURSOLJ46GCGQ (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-zero-dim» (X := (TopologyByExample.RSWSpace)))
private theorem factVLPAK6BAPRSU : TopologyByExample.PathPreconnectedSpace (spDAZ6T6A57PK2) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem factTFDWUWKYC2IF : PreconnectedSpace (spDAZ6T6A57PK2) :=
  propLogicOVQ5B3QYRHE2 _ _ factVLPAK6BAPRSU (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spDAZ6T6A57PK2)))
private theorem factUT65C33GL4JN : TopologyByExample.CWComplexSpace (spDAZ6T6A57PK2) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact4M4XZE7ESEYR : LocallyConnectedSpace (spDAZ6T6A57PK2) :=
  propLogic2ONNXVYZFURY _ _ factUT65C33GL4JN (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (spDAZ6T6A57PK2)))
private theorem fact3CUNQ2CSLY6V : TopologicalSpace.MetrizableSpace (spDAZ6T6A57PK2) := TopologyByExample.Sphere.metrizableSpace
private theorem factMA3565CJYYIC : T2Space (spDAZ6T6A57PK2) :=
  propLogic2ONNXVYZFURY _ _ fact3CUNQ2CSLY6V (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (spDAZ6T6A57PK2)))
private theorem factC3MZAY4255HO : ¬(TopologyByExample.AsphericalSpace (spDAZ6T6A57PK2)) := TopologyByExample.CWManifolds.sphere_not_aspherical
private theorem factZ7UKP5J6C62I : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spDAZ6T6A57PK2)) :=
  propLogicBTI3WTX5LYSO _ _ factC3MZAY4255HO (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-aspherical» (X := (spDAZ6T6A57PK2)))
private theorem fact5RKKKJHFJMGX : ¬(TopologyByExample.BiconnectedSpace (spDAZ6T6A57PK2)) :=
  propLogicPO62FX7M2V75 _ _ _ factMA3565CJYYIC factZ7UKP5J6C62I (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (spDAZ6T6A57PK2)))
private theorem factMRKQJZGEVTAS : ¬(TopologyByExample.HasDispersionPoint (spDAZ6T6A57PK2)) :=
  propLogicBTI3WTX5LYSO _ _ fact5RKKKJHFJMGX (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spDAZ6T6A57PK2)))
private theorem factABR6DZ6TZXSB : ¬(TotallyDisconnectedSpace (spDAZ6T6A57PK2)) :=
  propLogicHSOW4744KAQM _ _ factZ7UKP5J6C62I (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (spDAZ6T6A57PK2)))
private theorem factQU5OW2U4D66M : ¬(TotallySeparatedSpace (spDAZ6T6A57PK2)) :=
  propLogicBTI3WTX5LYSO _ _ factABR6DZ6TZXSB (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (spDAZ6T6A57PK2)))
private theorem factEU57CLE27V4M : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spDAZ6T6A57PK2)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLCYCLDCIIDL2 : Nonempty (spDAZ6T6A57PK2) := by
  have h246 : Nonempty (spDAZ6T6A57PK2) := TopologyByExample.Sphere.nonempty
  exact h246
private theorem factUFQOQJCUXXWD : ¬(IndiscreteTopology (spDAZ6T6A57PK2)) :=
  have _h247 : Nonempty (spDAZ6T6A57PK2) := conditionLCYCLDCIIDL2
  propLogicBTI3WTX5LYSO _ _ factEU57CLE27V4M (fun _ ↦ «conditional_rule.indiscrete-nonempty-implies-admits-topological-group-structure» (X := (spDAZ6T6A57PK2)))
private theorem factQTW6WU2L7DCX : ¬(ZeroDimensionalSpace (spDAZ6T6A57PK2)) :=
  propLogic35ABAMOZBBM3 _ _ _ factTFDWUWKYC2IF factUFQOQJCUXXWD (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (spDAZ6T6A57PK2)))
private theorem factHDM2SGLIQ2IO : TopologyByExample.LocallyArcConnectedSpace (spDAZ6T6A57PK2) := TopologyByExample.Sphere.locallyArcConnectedSpace
private theorem fact5XRCRCFW6LPF : ¬(∃ o : LinearOrder (spDAZ6T6A57PK2), @OrderTopology (spDAZ6T6A57PK2) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact62WJA2LFVZFB : ¬(DiscreteTopology (spDAZ6T6A57PK2)) :=
  propLogicHSOW4744KAQM _ _ fact5XRCRCFW6LPF (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (spDAZ6T6A57PK2)))
private theorem factJ55KULZNP5Q6 : ¬(TopologyByExample.ScatteredSpace (spDAZ6T6A57PK2)) :=
  propLogicHXGCY2TARWSJ _ _ _ factHDM2SGLIQ2IO fact62WJA2LFVZFB (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (spDAZ6T6A57PK2)))
private theorem factLKLLJJJSKS7T : ¬(TopologyByExample.PunctiformSpace (spDAZ6T6A57PK2)) :=
  propLogicHSOW4744KAQM _ _ factZ7UKP5J6C62I (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (spDAZ6T6A57PK2)))
private theorem factLVLBALH3SVLA : CompactSpace (spDAZ6T6A57PK2) := TopologyByExample.Sphere.compactSpace
private theorem factTU2LNF37VLMT : SigmaCompactSpace (spDAZ6T6A57PK2) :=
  propLogic2ONNXVYZFURY _ _ factLVLBALH3SVLA (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (spDAZ6T6A57PK2)))
private theorem factNZD3K7YALWGE : RegularSpace (spDAZ6T6A57PK2) :=
  propLogic2ONNXVYZFURY _ _ fact3CUNQ2CSLY6V (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (spDAZ6T6A57PK2)))
private theorem factHYL4TS2PD3R7 : T1Space (spDAZ6T6A57PK2) :=
  propLogicOVQ5B3QYRHE2 _ _ factMA3565CJYYIC (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (spDAZ6T6A57PK2)))
private theorem factIDIYT3MT3A3B : ¬(TopologyByExample.DimAtMostOneSpace (spDAZ6T6A57PK2)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
private theorem factHU7E6UCW7QX4 : ¬(TopologyByExample.HasCountableDispersionSet (spDAZ6T6A57PK2)) :=
  propLogicADI6QUMU4O5H _ _ _ _ _ factTU2LNF37VLMT factNZD3K7YALWGE factHYL4TS2PD3R7 factIDIYT3MT3A3B (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (spDAZ6T6A57PK2)))
private theorem factC5PLLKP6UVWB : ¬(ContractibleSpace (spDAZ6T6A57PK2)) := TopologyByExample.PolishSpaces.sphere_not_contractible
private theorem factE3CHKBTIUWY6 : ¬(TopologyByExample.FixedPointProperty (spDAZ6T6A57PK2)) := TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
private theorem factKE45BRK2RDVH : LocallyCompactSpace (spDAZ6T6A57PK2) :=
  propLogicIRMZMUXRMMDI _ _ _ factUT65C33GL4JN factLVLBALH3SVLA (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (spDAZ6T6A57PK2)))
private theorem factGVLQSQ6VK34M : WeaklyLocallyCompactSpace (spDAZ6T6A57PK2) :=
  propLogic2ONNXVYZFURY _ _ factLVLBALH3SVLA (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (spDAZ6T6A57PK2)))
private theorem fact4RJAZ3VTPI74 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spDAZ6T6A57PK2)) :=
  have _h269 : Nonempty (spDAZ6T6A57PK2) := conditionLCYCLDCIIDL2
  propLogic27A7SAUGIGCQ _ _ factGVLQSQ6VK34M (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (spDAZ6T6A57PK2)))
private theorem factXTNP7W7HY7WL : TopologyByExample.BihomogeneousSpace (spDAZ6T6A57PK2) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem factVO23UFJMPULX : TopologyByExample.HomogeneousSpace (spDAZ6T6A57PK2) :=
  propLogic2ONNXVYZFURY _ _ factXTNP7W7HY7WL (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spDAZ6T6A57PK2)))
private theorem factG6FTTCJGCBCK : ¬(TopologyByExample.HasIsolatedPoint (spDAZ6T6A57PK2)) :=
  propLogic7P4VMALEVM6E _ _ _ factVO23UFJMPULX fact62WJA2LFVZFB (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (spDAZ6T6A57PK2)))
private theorem factN6FQFOTC5W5C : TopologyByExample.CountableDenseHomogeneousSpace (spDAZ6T6A57PK2) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem factILQEAFXLX3F7 : ¬(TopologyByExample.RigidSpace (spDAZ6T6A57PK2)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem factSONZHHMXQ5T6 : ¬(TopologyByExample.EmbeddableInRealLine (spDAZ6T6A57PK2)) :=
  propLogicBTI3WTX5LYSO _ _ factIDIYT3MT3A3B (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (spDAZ6T6A57PK2)))
private theorem factLUI5K5PNQT7O : TopologyByExample.FiniteDimensionalSpace (spDAZ6T6A57PK2) := TopologyByExample.PolishSpaces.sphere_finiteDimensional
private theorem fact4GZLP5M3RH5C : TopologyByExample.EuclideanEmbeddable (spDAZ6T6A57PK2) := TopologyByExample.EuclideanEmbeddable.euclidean_subspace
private theorem factNZZB4VOHWXBI : SecondCountableTopology (spDAZ6T6A57PK2) :=
  propLogic2ONNXVYZFURY _ _ fact4GZLP5M3RH5C (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (spDAZ6T6A57PK2)))
private theorem fact4PLPE3EF6A2O : TopologyByExample.CountableDimensionalSpace (spDAZ6T6A57PK2) :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factLUI5K5PNQT7O factNZZB4VOHWXBI factNZD3K7YALWGE (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (spDAZ6T6A57PK2)))
private theorem factTUSRIMWUH4VZ : NormalSpace (spDAZ6T6A57PK2) :=
  propLogicB6XQEAJICZUX _ _ _ factLVLBALH3SVLA factMA3565CJYYIC (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (spDAZ6T6A57PK2)))
private theorem factYRSGZW5IA5XM : TopologyByExample.WeaklyInfiniteDimensionalSpace (spDAZ6T6A57PK2) :=
  propLogicIRMZMUXRMMDI _ _ _ factTUSRIMWUH4VZ factLUI5K5PNQT7O (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (spDAZ6T6A57PK2)))
private theorem fact5ZGE2ZVR7SP5 : TopologicalSpace.IsCompletelyMetrizableSpace (spDAZ6T6A57PK2) :=
  propLogicNA4FZDH3CX7X _ _ _ fact3CUNQ2CSLY6V factGVLQSQ6VK34M (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (spDAZ6T6A57PK2)))
private theorem fact4CGXCNGJT26C : TopologicalSpace.SeparableSpace (spDAZ6T6A57PK2) :=
  propLogicIRMZMUXRMMDI _ _ _ factUT65C33GL4JN factLVLBALH3SVLA (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (spDAZ6T6A57PK2)))
private theorem fact25QZXQXUS6KN : Countable TopologyByExample.MetricFan := inferInstance
private theorem factEHWMIKPMBQIR : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
private theorem factL7AHZSNTBIIR : TopologyByExample.UltraparacompactSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factEHWMIKPMBQIR (fun _ ↦ «conditional_rule.almost-discrete-implies-ultraparacompact» (X := (TopologyByExample.MetricFan)))
private theorem fact67LASIFB6W6A : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
private theorem factWGWYQHRDPHBN : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.MetricFan) :=
  propLogicPO62FX7M2V75 _ _ _ factL7AHZSNTBIIR fact67LASIFB6W6A (fun _ _ ↦ «conditional_rule.strongly-connected-ultraparacompact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem factJSGWVU66YKFZ : ¬(PreconnectedSpace TopologyByExample.MetricFan) :=
  propLogicPO62FX7M2V75 _ _ _ fact25QZXQXUS6KN factWGWYQHRDPHBN (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLTEHJQAX7S7X : Nonempty TopologyByExample.MetricFan := by
  have h297 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h297
private theorem factMWAJECVWQRUS : ¬(PreconnectedSpace (spTWQV4RORB3UF)) :=
  have _h296 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h298 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicFV2LFWBCLOWO _ _ _ factJSGWVU66YKFZ («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factKVG7BRSLOABO : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
private theorem factRNFY5DU2ME4R : T2Space TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factKVG7BRSLOABO (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
private theorem factOZFMTKGZF4FC : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factEHWMIKPMBQIR (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
private theorem factAGONW4SMB4EJ : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_rigid
private theorem fact7GJU7K6BEH3V : ¬(Subsingleton TopologyByExample.MetricFan) :=
  propLogicBTI3WTX5LYSO _ _ factAGONW4SMB4EJ (fun _ ↦ «conditional_rule.subsingleton-implies-rigid» (X := (TopologyByExample.MetricFan)))
private theorem factLWRW2U6LUJ2T : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.MetricFan) :=
  propLogicPO62FX7M2V75 _ _ _ factOZFMTKGZF4FC fact7GJU7K6BEH3V (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.MetricFan)))
private theorem factLVEUDNE4OYWN : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic7P4VMALEVM6E _ _ _ factRNFY5DU2ME4R factLWRW2U6LUJ2T (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.MetricFan)))
private theorem factR64L2SJKKWAG : ¬(TopologyByExample.PathPreconnectedSpace (spTWQV4RORB3UF)) :=
  have _h311 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h312 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicFV2LFWBCLOWO _ _ _ factLVEUDNE4OYWN («conditional_rule.product-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factXPC5LIWDRTCY : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogicZ5QG5UVBVFQI _ _ _ factOZFMTKGZF4FC factKVG7BRSLOABO (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
private theorem factTRNJINOARUN7 : Cardinal.mk TopologyByExample.MetricFan < Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.MetricFan)))
private theorem factMT3BYO5IL56M : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogicIRMZMUXRMMDI _ _ _ factRNFY5DU2ME4R factTRNJINOARUN7 (fun _ h2 ↦ «conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (h2 := h2))
private theorem fact7WSWFO65MDNI : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogicHSOW4744KAQM _ _ fact67LASIFB6W6A (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact3VFYBVM7UFV2 : ¬(LocallyConnectedSpace TopologyByExample.MetricFan) :=
  propLogicIKPKEEQQCJIO _ _ _ _ factXPC5LIWDRTCY factMT3BYO5IL56M fact7WSWFO65MDNI (fun _ _ _ ↦ «conditional_rule.locally-connected-completely-metrizable-totally-path-disconnected-implies-discrete» (X := (TopologyByExample.MetricFan)))
private theorem factP5VOBYBP3YEG : ¬(LocallyConnectedSpace (spTWQV4RORB3UF)) :=
  have _h325 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h326 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicFV2LFWBCLOWO _ _ _ fact3VFYBVM7UFV2 («conditional_rule.product-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factO36VD4QNGSTG : ¬(TopologyByExample.BiconnectedSpace (spTWQV4RORB3UF)) :=
  have _h329 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h330 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicNACS6WE5I6RT _ _ _ Shared00.factM35NSLEKYFDJ («conditional_rule.product-biconnected-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factF26JPRN4LWXX : ¬(TopologyByExample.HasDispersionPoint (spTWQV4RORB3UF)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact2DLSVGBFGUA4 («conditional_rule.product-has-dispersion-point-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factIUGMLERJCOP3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spTWQV4RORB3UF)) :=
  have _h335 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h336 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factE5O74DQ6ZXEW («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factX3L6WRH5N32M : ¬(TotallyDisconnectedSpace (spTWQV4RORB3UF)) :=
  have _h339 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h340 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSBM5QDAJRNIY («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factFXEHZ66OCOV5 : ¬(TotallySeparatedSpace (spTWQV4RORB3UF)) :=
  have _h343 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h344 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factUOQ4QPLJFYU3 : ¬(ZeroDimensionalSpace (spTWQV4RORB3UF)) :=
  have _h347 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h348 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact524ELFVJKRVL : ¬(TopologyByExample.ScatteredSpace (spTWQV4RORB3UF)) :=
  have _h351 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h352 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factW4KWTR6AUION : ¬(DiscreteTopology (spTWQV4RORB3UF)) :=
  have _h355 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicFMFBO3QBI4TO _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact53HYBXY6YTUL : ¬(TopologyByExample.PunctiformSpace (spTWQV4RORB3UF)) :=
  have _h358 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h359 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicNACS6WE5I6RT _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factXHQWLYAEVSPG : T1Space TopologyByExample.MetricFan :=
  propLogicOVQ5B3QYRHE2 _ _ factRNFY5DU2ME4R (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
private theorem factNOND76Q2SXA5 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogicVXPYTCAQVOBL _ _ _ factOZFMTKGZF4FC factXHQWLYAEVSPG (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
private theorem factO4FLCNFKLACC : TopologyByExample.HasCountableDispersionSet (spTWQV4RORB3UF) :=
  have _h366 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h367 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicQS2ZUSL6F4H4 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factYNCBYVREKFPJ fact25QZXQXUS6KN factNOND76Q2SXA5 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact6U476ZOS2GRD : ¬(ContractibleSpace (spTWQV4RORB3UF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5BF4YIWU5KYP («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factO5CCBQ77V2GB : ¬(TopologyByExample.FixedPointProperty (spTWQV4RORB3UF)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factDAFX44QMVXGW : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogicHSOW4744KAQM _ _ fact67LASIFB6W6A (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem factSIDC2D5UIDGB : ¬(CompactSpace (spTWQV4RORB3UF)) :=
  have _h376 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h377 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicFV2LFWBCLOWO _ _ _ factDAFX44QMVXGW («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factTVLOJC6BEBBY : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
private theorem factZDENRKZBYSRL : ¬(LocallyCompactSpace (spTWQV4RORB3UF)) :=
  have _h380 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h381 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicJTINVRQPEKBV _ _ _ factTVLOJC6BEBBY («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact7WPSLWB3CGTB : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
private theorem factMQNZYYQTBMKE : SigmaCompactSpace (spTWQV4RORB3UF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factTEVRI4M5X6D6 fact7WPSLWB3CGTB (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factUCKLWCRCGM3D : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
private theorem factERGH2Q6JD6GS : ¬(TopologyByExample.NowhereLocallyCompactSpace (spTWQV4RORB3UF)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factK6VRVHNZ5WVX factUCKLWCRCGM3D («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact5E2S2Q4UDFBQ : ¬(TopologyByExample.HasIsolatedPoint (spTWQV4RORB3UF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factG3RFBMITES34 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factMPQWSUXKHVJR : ¬(WeaklyLocallyCompactSpace (spTWQV4RORB3UF)) :=
  have _h393 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h394 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicFV2LFWBCLOWO _ _ _ fact67LASIFB6W6A («conditional_rule.product-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factDEE3GGYWF4OI : ¬(TopologyByExample.HomogeneousSpace (spTWQV4RORB3UF)) :=
  propLogicNBUBIG26CRZ5 _ _ _ factMPQWSUXKHVJR factERGH2Q6JD6GS (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (spTWQV4RORB3UF)) (h2 := h2))
private theorem fact5R4CF4EQ4DWB : ¬(TopologyByExample.BihomogeneousSpace (spTWQV4RORB3UF)) :=
  propLogicHSOW4744KAQM _ _ factDEE3GGYWF4OI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spTWQV4RORB3UF)))
private theorem factSM6BC5PL2N4H : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogicOVQ5B3QYRHE2 _ _ factKVG7BRSLOABO (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem factA3NIYJQFF5WV : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogicVXPYTCAQVOBL _ _ _ fact25QZXQXUS6KN factSM6BC5PL2N4H (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem factKTGKFKOIVXZ3 : SecondCountableTopology (spTWQV4RORB3UF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factZMIH2WLE7WN7 factA3NIYJQFF5WV (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact53PF3BAZWMFN : T2Space (spTWQV4RORB3UF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factWAWTMTDH57HF factRNFY5DU2ME4R (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact2EBN3O3EYWSU : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spTWQV4RORB3UF)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factMQNZYYQTBMKE factKTGKFKOIVXZ3 fact53PF3BAZWMFN factZDENRKZBYSRL (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spTWQV4RORB3UF)))
private theorem factE2QADNDQ2YS6 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spTWQV4RORB3UF)) :=
  propLogicHSOW4744KAQM _ _ fact5R4CF4EQ4DWB (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spTWQV4RORB3UF)))
private theorem factNMYMIMHLFZA6 : ¬(TopologyByExample.RigidSpace (spTWQV4RORB3UF)) :=
  have _h412 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h413 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factSMILVHMAOIR7 : ¬(∃ o : LinearOrder (spTWQV4RORB3UF), @OrderTopology (spTWQV4RORB3UF) _ o.toPreorder) :=
  have _h416 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h417 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factHX7DJF3KQS3K («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factPJG2RFMI57LF : ¬(TopologyByExample.EmbeddableInRealLine (spTWQV4RORB3UF)) :=
  have _h420 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h421 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact34FNPVYI4EDS («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factFDET4TVBGB67 : RegularSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factKVG7BRSLOABO (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
private theorem factKYNTYPJWMYJM : RegularSpace (spTWQV4RORB3UF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factF4RIIKJRLRUL factFDET4TVBGB67 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact36E72NWTMDBJ : T1Space (spTWQV4RORB3UF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factOVXCWNN4WN4W factXHQWLYAEVSPG (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factPQG33ALMRMN4 : TopologyByExample.DimAtMostOneSpace (spTWQV4RORB3UF) :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factMQNZYYQTBMKE factKYNTYPJWMYJM fact36E72NWTMDBJ factO4FLCNFKLACC (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (spTWQV4RORB3UF)))
private theorem factIHDNJCNQCCAH : TopologyByExample.FiniteDimensionalSpace (spTWQV4RORB3UF) :=
  propLogic2ONNXVYZFURY _ _ factPQG33ALMRMN4 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (spTWQV4RORB3UF)))
private theorem factI7SISAFIDX6O : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem factR7G2GUFPKRMC : TopologyByExample.CountableDimensionalSpace (spTWQV4RORB3UF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factFSQKY2ONKWHO factI7SISAFIDX6O (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factVN5MVCBBP3P7 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factEHWMIKPMBQIR (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
private theorem factJLNADLPJT7CS : NormalSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factVN5MVCBBP3P7 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MetricFan)))
private theorem factEX4TAOTSANTG : PerfectlyNormalSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factKVG7BRSLOABO (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MetricFan)))
private theorem factG3WNNLAURYSY : TopologyByExample.CountablyParacompactSpace TopologyByExample.MetricFan :=
  propLogicOVQ5B3QYRHE2 _ _ factEX4TAOTSANTG (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MetricFan)))
private theorem factIZSR3VFULTUC : NormalSpace (spTWQV4RORB3UF) :=
  propLogicM2NSNRRKUWYA _ _ _ _ _ _ _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factF4RIIKJRLRUL Shared00.factZMIH2WLE7WN7 factJLNADLPJT7CS factG3WNNLAURYSY («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factH6FYNBJIN2DO : TopologyByExample.WeaklyInfiniteDimensionalSpace (spTWQV4RORB3UF) :=
  propLogicIRMZMUXRMMDI _ _ _ factIZSR3VFULTUC factIHDNJCNQCCAH (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (spTWQV4RORB3UF)))
private theorem factFSN4GIMG6S7G : TopologicalSpace.IsCompletelyMetrizableSpace (spTWQV4RORB3UF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factKXM4P5V2OUKI factXPC5LIWDRTCY (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factEOYQG2JCZF6E : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
private theorem factKIZ6MPPSKZ26 : TopologicalSpace.SeparableSpace (spTWQV4RORB3UF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factTGINRJEPPBZW factEOYQG2JCZF6E (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factU3AT6NXWIG6L : TopologyByExample.AcyclicSpace TopologyByExample.WarsawCircle := TopologyByExample.SatW1Warsaw.warsawCircle_acyclicSpace
private theorem factSWHPNOLJUO7E : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factU3AT6NXWIG6L (fun _ ↦ «conditional_rule.acyclic-implies-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem factJO6OOQ5KKPNR : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
private theorem factURPVAAIPVYSX : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factJO6OOQ5KKPNR (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem factWTWTFZBQYAJ5 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
private theorem factZSLIHLRR7CCA : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionEZYW4T4Q7QP5 : Nonempty TopologyByExample.WarsawCircle := by
  have h461 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h461
private theorem fact66LLZK3TRYVF : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h462 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicBTI3WTX5LYSO _ _ factZSLIHLRR7CCA (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem factXAF47AFJN3R4 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogicYBXLQPAK6EFF _ _ _ factJO6OOQ5KKPNR fact66LLZK3TRYVF (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem factICOANTJ75FHF : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogicBTI3WTX5LYSO _ _ factWTWTFZBQYAJ5 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact7E4CECTIEM7S : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
private theorem factV6NHPSEIXCTT : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  have _h469 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogic35ABAMOZBBM3 _ _ _ fact7E4CECTIEM7S factZSLIHLRR7CCA (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem factILIRS7GRMIZZ : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogicRNB542FS6ZTL _ _ _ _ factURPVAAIPVYSX factICOANTJ75FHF factV6NHPSEIXCTT (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.WarsawCircle)) (h3 := h3))
private theorem factOCNGKZLOGZR2 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogicCEAWPNL42FWE _ _ _ factURPVAAIPVYSX fact66LLZK3TRYVF (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem factJDTZL6VSOXHD : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogicHSOW4744KAQM _ _ factWTWTFZBQYAJ5 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem factUXHQLNDBAYCS : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic35ABAMOZBBM3 _ _ _ factSWHPNOLJUO7E factJDTZL6VSOXHD (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
private theorem factR2JK4ARANG36 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogicBTI3WTX5LYSO _ _ factUXHQLNDBAYCS (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem factT2BVTJK4S2HH : TopologyByExample.EuclideanEmbeddable TopologyByExample.WarsawCircle := TopologyByExample.EuclideanEmbeddable.planar
private theorem factE7JM2LWU6UTG : SecondCountableTopology TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factT2BVTJK4S2HH (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact5SSNQRVCKECF : LindelofSpace TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factE7JM2LWU6UTG (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.WarsawCircle)))
private theorem factCK2K2DWSD4GC : SimplyConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.HomotopyMore.warsaw
private theorem fact5BJSYKRGMQUY : ¬(IsEmpty TopologyByExample.WarsawCircle) :=
  propLogic27A7SAUGIGCQ _ _ factCK2K2DWSD4GC (fun _ ↦ «conditional_rule.simply-connected-implies-nonempty» (X := (TopologyByExample.WarsawCircle)))
private theorem factAQGEKS6MPUOI : ¬(TopologyByExample.HasFocalPoint TopologyByExample.WarsawCircle) :=
  propLogicBTI3WTX5LYSO _ _ factZSLIHLRR7CCA (fun _ ↦ «conditional_rule.has-focal-point-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact2KN3QUDHIQA2 : ¬(TopologyByExample.UltraparacompactSpace TopologyByExample.WarsawCircle) :=
  propLogicERLAE5LQ4OUO _ _ _ _ factSWHPNOLJUO7E fact5BJSYKRGMQUY factAQGEKS6MPUOI (fun _ _ h3 ↦ «conditional_rule.ultraparacompact-connected-nonempty-implies-has-focal-point» (X := (TopologyByExample.WarsawCircle)) (h3 := h3))
private theorem fact2XTZDQQIQ2A3 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogicCEAWPNL42FWE _ _ _ fact5SSNQRVCKECF fact2KN3QUDHIQA2 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := (TopologyByExample.WarsawCircle)))
private theorem factL6XWXCO32MEV : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogicZZGHTQPGM6GV _ _ _ factJO6OOQ5KKPNR fact66LLZK3TRYVF (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem factKBLA5A5TI36D : ¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle) :=
  propLogicHSOW4744KAQM _ _ factOCNGKZLOGZR2 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem factGBAJ4ANUTV7S : TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_hasCountableDispersionSet
private theorem factVFBOURKP4OE7 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
private theorem factNSUN6RKUZR5L : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
private theorem factKAGAYRYOVDX6 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factNSUN6RKUZR5L (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
private theorem factQTXJMAV4XM6S : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factKAGAYRYOVDX6 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
private theorem factD5IP5GOW7WGS : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ fact7E4CECTIEM7S (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem factY5DXXH7TVTU4 : LocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogicNA4FZDH3CX7X _ _ _ factQTXJMAV4XM6S factD5IP5GOW7WGS (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem factESLB7KCQEKB4 : SigmaCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ fact7E4CECTIEM7S (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem factKHKTBZ4C4MKY : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle) :=
  have _h507 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogic27A7SAUGIGCQ _ _ factD5IP5GOW7WGS (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem factZFN26NLOFML2 : T2Space TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factKAGAYRYOVDX6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
private theorem factKQ2TPVND6JR5 : T1Space TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factZFN26NLOFML2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
private theorem factRWYLQ73MV4VK : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factSWHPNOLJUO7E factKQ2TPVND6JR5 fact66LLZK3TRYVF (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem factHHA4INNNDHT6 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_homogeneous
private theorem factAT7UEQOZTY7C : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogicHSOW4744KAQM _ _ factHHA4INNNDHT6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem factOUN4LKIFEVCI : BaireSpace TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factNSUN6RKUZR5L (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.WarsawCircle)))
private theorem factG7SVB6RC3KO3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogicQOILV35227B2 _ _ _ _ _ factSWHPNOLJUO7E factE7JM2LWU6UTG factOUN4LKIFEVCI factHHA4INNNDHT6 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem factUDQ5LH5NOIP7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle) :=
  propLogicHSOW4744KAQM _ _ factAT7UEQOZTY7C (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem factCBI3WMYLNLZL : ¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJNFXW7E63WV7 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := by
  have h524 : (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) → (PreconnectedSpace TopologyByExample.WarsawCircle) → (LocallyConnectedSpace TopologyByExample.WarsawCircle) := by
    clear * -
    let X : Type _ := TopologyByExample.WarsawCircle
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.WarsawCircle := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
  have h523 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.WarsawCircle) (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.WarsawCircle) factSWHPNOLJUO7E factWTWTFZBQYAJ5 h524
  exact h523
private theorem factKO2AA7HWWQAL : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_embeddableInRealLine
private theorem factAHRURINJSRL7 : TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factESLB7KCQEKB4 factQTXJMAV4XM6S factKQ2TPVND6JR5 factGBAJ4ANUTV7S (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.WarsawCircle)))
private theorem factJFTVWHM6MAZS : TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factAHRURINJSRL7 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem factEZB5I7WZOWTO : TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factJFTVWHM6MAZS factE7JM2LWU6UTG factQTXJMAV4XM6S (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem factXGBO6E7ONQZW : NormalSpace TopologyByExample.WarsawCircle :=
  propLogicB6XQEAJICZUX _ _ _ fact7E4CECTIEM7S factZFN26NLOFML2 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem factU55H2QUK3RBQ : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogicIRMZMUXRMMDI _ _ _ factXGBO6E7ONQZW factJFTVWHM6MAZS (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem factZY5O7HTUPRWH : TopologicalSpace.SeparableSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factE7JM2LWU6UTG (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionADMZ2D6TFRD7 : Nonempty TopologyByExample.DiscreteRationalExtension := by
  have h539 : Nonempty TopologyByExample.DiscreteRationalExtension := inferInstance
  exact h539
private theorem factLWJ6GGRMNSXX : ¬(PreconnectedSpace (spK2IIK2XINSHG)) :=
  have _h538 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h540 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact2TBKQHCSKCHN : ¬(TopologyByExample.PathPreconnectedSpace (spK2IIK2XINSHG)) :=
  have _h543 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h544 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factBR6QDUO4C4RZ : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.zeroDimensionalSpace
private theorem factK7LNAWFWXUJP : ¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_locallyCompact
private theorem fact3JMAPIVE6RST : ¬(AlexandrovDiscrete TopologyByExample.DiscreteRationalExtension) :=
  propLogicHSOW4744KAQM _ _ factK7LNAWFWXUJP (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact43HZKZDBBEGZ : ¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic4UB2S7LKD7V7 _ _ _ factBR6QDUO4C4RZ fact3JMAPIVE6RST (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factM5PJPRQOKPP7 : ¬(LocallyConnectedSpace (spK2IIK2XINSHG)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact43HZKZDBBEGZ («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factYHZVG77S6VLP : ¬(TopologyByExample.BiconnectedSpace (spK2IIK2XINSHG)) :=
  propLogicHSOW4744KAQM _ _ factLWJ6GGRMNSXX (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spK2IIK2XINSHG)))
private theorem factP2F63LRG7SSW : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.isCompletelyMetrizableSpace
private theorem factMUF26SFMRLME : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2ONNXVYZFURY _ _ factP2F63LRG7SSW (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact7JPOFCROQ6GP : T2Space TopologyByExample.DiscreteRationalExtension :=
  propLogic2ONNXVYZFURY _ _ factMUF26SFMRLME (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factKHW46L77OTFM : T1Space TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ fact7JPOFCROQ6GP (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factACVWULSQTKAW : T1Space (spK2IIK2XINSHG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOVXCWNN4WN4W factKHW46L77OTFM («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factCCDWQPOGEZA4 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spK2IIK2XINSHG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factE5O74DQ6ZXEW («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factNKC5XQZHRJGM : ¬(TopologyByExample.HasDispersionPoint (spK2IIK2XINSHG)) :=
  propLogicNXLAYIACK4BU _ _ _ factACVWULSQTKAW factCCDWQPOGEZA4 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spK2IIK2XINSHG)))
private theorem factM7OHJ6H6MAEI : ¬(TotallyDisconnectedSpace (spK2IIK2XINSHG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSBM5QDAJRNIY («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factRAUJHCYITZCF : ¬(TotallySeparatedSpace (spK2IIK2XINSHG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factZPH57A4JSDAO : ¬(ZeroDimensionalSpace (spK2IIK2XINSHG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factHO4OYOTASKBU : ¬(TopologyByExample.ScatteredSpace (spK2IIK2XINSHG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factZ32EBG6UBPHS : ¬(DiscreteTopology (spK2IIK2XINSHG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factKM64IG6XPCLN : ¬(TopologyByExample.PunctiformSpace (spK2IIK2XINSHG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factPKPBE5VEWXQU : TopologyByExample.CechCompleteSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factP2F63LRG7SSW (fun _ ↦ «conditional_rule.completely-metrizable-implies-cech-complete» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factWK5ZLMDFEDYO : SecondCountableTopology TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.secondCountableTopology
private theorem fact3BJNGTCKPZAL : TopologyByExample.CountableKNetwork TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factWK5ZLMDFEDYO (fun _ ↦ «conditional_rule.second-countable-implies-countable-k-network» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factKXLGX5HMHSRT : TopologyByExample.Develop.Semi TopologyByExample.DiscreteRationalExtension :=
  propLogicVXPYTCAQVOBL _ _ _ factPKPBE5VEWXQU fact3BJNGTCKPZAL (fun _ _ ↦ «conditional_rule.cech-complete-countable-k-network-implies-semimetrizable» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factQIUJ2MPAJ6WQ : LindelofSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factWK5ZLMDFEDYO (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factUCWHET3YCV5S : TopologyByExample.UltraparacompactSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicILAKSUV5ZV37 _ _ _ factBR6QDUO4C4RZ factQIUJ2MPAJ6WQ (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factX3AHS25KXL2T : TopologyByExample.HasCountableDispersionSet TopologyByExample.DiscreteRationalExtension :=
  propLogicNA4FZDH3CX7X _ _ _ factKXLGX5HMHSRT factUCWHET3YCV5S (fun _ _ ↦ «conditional_rule.semimetrizable-ultraparacompact-implies-has-countable-dispersion-set» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factGQ3LL7BKFMWX : TopologyByExample.HasCountableDispersionSet (spK2IIK2XINSHG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYNCBYVREKFPJ factX3AHS25KXL2T («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factDMHMNRZOILWD : ¬(ContractibleSpace (spK2IIK2XINSHG)) :=
  propLogicHSOW4744KAQM _ _ fact2TBKQHCSKCHN (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spK2IIK2XINSHG)))
private theorem factDCJMOKFDYKZZ : ¬(TopologyByExample.FixedPointProperty (spK2IIK2XINSHG)) :=
  propLogicBTI3WTX5LYSO _ _ factLWJ6GGRMNSXX (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spK2IIK2XINSHG)))
private theorem factHI2DWRBBXYRO : ¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.DiscreteRationalExtension.not_sigmaCompactSpace
private theorem factKD6BU3A6Z7NF : ¬(CompactSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogicHSOW4744KAQM _ _ factHI2DWRBBXYRO (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact2ZAK6IQSEIEF : ¬(CompactSpace (spK2IIK2XINSHG)) :=
  propLogicFV2LFWBCLOWO _ _ _ factKD6BU3A6Z7NF («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factC3LTUIRYYO27 : ¬(LocallyCompactSpace (spK2IIK2XINSHG)) :=
  propLogicFV2LFWBCLOWO _ _ _ factK7LNAWFWXUJP («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact6JGHJGJURYPG : ¬(SigmaCompactSpace (spK2IIK2XINSHG)) :=
  propLogicFV2LFWBCLOWO _ _ _ factHI2DWRBBXYRO («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factXFPZPPSPZ32L : ¬(TopologyByExample.NowhereLocallyCompactSpace (spK2IIK2XINSHG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factK6VRVHNZ5WVX («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact64AWPQ66Z5TG : TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension := TopologyByExample.PolishSpaces.discreteRationalExtension_hasIsolatedPoint
private theorem fact4QO2WSJU37XQ : TopologyByExample.HasIsolatedPoint (spK2IIK2XINSHG) :=
  propLogicJLNDTZPK3LVZ _ _ _ fact64AWPQ66Z5TG («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factRZX3WWNR35MC : TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicB6XQEAJICZUX _ _ _ factP2F63LRG7SSW factUCWHET3YCV5S (fun _ _ ↦ «conditional_rule.completely-metrizable-ultraparacompact-implies-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factQHGOCSIEHXSS : ¬(TopologyByExample.HomogeneousSpace (spK2IIK2XINSHG)) :=
  have _h611 : Nontrivial Circle := conditionHEEW7LU6CTCF
  have _h612 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared00.fact7IOEVKABKI3D factRZX3WWNR35MC («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factGEQIQQ3X4DIM : ¬(TopologyByExample.BihomogeneousSpace (spK2IIK2XINSHG)) :=
  propLogicHSOW4744KAQM _ _ factQHGOCSIEHXSS (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spK2IIK2XINSHG)))
private theorem factD5TACKORBAZ5 : TopologicalSpace.SeparableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2ONNXVYZFURY _ _ factWK5ZLMDFEDYO (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factJK6SN7ZTLYUM : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_countableDenseHomogeneous
private theorem factYEN6AFU23MKW : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spK2IIK2XINSHG)) :=
  have _h619 : Nontrivial Circle := conditionHEEW7LU6CTCF
  have _h620 : Nonempty TopologyByExample.DiscreteRationalExtension := conditionADMZ2D6TFRD7
  propLogic5J7ECALSKQ54 _ _ _ _ _ _ _ _ _ _ _ Shared00.factTGINRJEPPBZW factD5TACKORBAZ5 Shared00.fact7IOEVKABKI3D factRZX3WWNR35MC factJK6SN7ZTLYUM («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factGME2FWXSKKNQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spK2IIK2XINSHG)) :=
  propLogicHSOW4744KAQM _ _ factGEQIQQ3X4DIM (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spK2IIK2XINSHG)))
private theorem factVVQNMQ3Z4FTT : ¬(TopologyByExample.RigidSpace (spK2IIK2XINSHG)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factF74QPR7P7ZPD : SecondCountableTopology (spK2IIK2XINSHG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZMIH2WLE7WN7 factWK5ZLMDFEDYO («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact5SUNKSSTPC2S : ¬(TopologyByExample.EmbeddableInRealLine (spK2IIK2XINSHG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact34FNPVYI4EDS («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZEVWUBYHEIAQ : ¬(∃ o : LinearOrder (spK2IIK2XINSHG), @OrderTopology (spK2IIK2XINSHG) _ o.toPreorder) := by
  have h631 : (SecondCountableTopology (spK2IIK2XINSHG)) → (∃ o : LinearOrder (spK2IIK2XINSHG), @OrderTopology (spK2IIK2XINSHG) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spK2IIK2XINSHG)) := by
    clear * -
    let X : Type _ := spK2IIK2XINSHG
    intro h1 h2
    let : SecondCountableTopology (spK2IIK2XINSHG) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spK2IIK2XINSHG))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spK2IIK2XINSHG))
  have h626 : ¬(∃ o : LinearOrder (spK2IIK2XINSHG), @OrderTopology (spK2IIK2XINSHG) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spK2IIK2XINSHG)) (∃ o : LinearOrder (spK2IIK2XINSHG), @OrderTopology (spK2IIK2XINSHG) _ o.toPreorder) (SecondCountableTopology (spK2IIK2XINSHG)) factF74QPR7P7ZPD fact5SUNKSSTPC2S h631
  exact h626
private theorem fact4HYXLAXBD65Y : TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicNA4FZDH3CX7X _ _ _ factQIUJ2MPAJ6WQ factBR6QDUO4C4RZ (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factCZ6L44X2F2AR : TopologyByExample.DimAtMostOneSpace (spK2IIK2XINSHG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4GQDWPDDYQYM fact4HYXLAXBD65Y («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factRFLXYMZLPXYK : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2ONNXVYZFURY _ _ fact4HYXLAXBD65Y (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact2TJPKGTWLBID : TopologyByExample.FiniteDimensionalSpace (spK2IIK2XINSHG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7LX3FDBDA6J2 factRFLXYMZLPXYK («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factYVMWXZ7A4CBQ : TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factBR6QDUO4C4RZ (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factG6AV7BWAHHUB : TopologyByExample.CountableDimensionalSpace (spK2IIK2XINSHG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFSQKY2ONKWHO factYVMWXZ7A4CBQ («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factQ3VZHWVBPFS3 : TopologyByExample.UltranormalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factUCWHET3YCV5S (fun _ ↦ «conditional_rule.ultraparacompact-implies-ultranormal» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem factGCFINVDKDLGH : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2ONNXVYZFURY _ _ factQ3VZHWVBPFS3 (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact2YREIFO2F4OH : TopologyByExample.WeaklyInfiniteDimensionalSpace (spK2IIK2XINSHG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWDQNWTA3PCSZ factGCFINVDKDLGH («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factQDLGLP3R2NMS : TopologicalSpace.IsCompletelyMetrizableSpace (spK2IIK2XINSHG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKXM4P5V2OUKI factP2F63LRG7SSW («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem factBYT2GKOSZL7R : TopologicalSpace.SeparableSpace (spK2IIK2XINSHG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTGINRJEPPBZW factD5TACKORBAZ5 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.DiscreteRationalExtension)))
private theorem fact35APYIE5YCON : ¬(PreconnectedSpace (spYDXTPH4RM3D6)) :=
  have _h655 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h656 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factA3RIQ5XRAOH3 : ¬(TopologyByExample.PathPreconnectedSpace (spYDXTPH4RM3D6)) :=
  have _h659 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h660 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factNVNPFIC77H5K : ¬(LocallyConnectedSpace (spYDXTPH4RM3D6)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact3VFYBVM7UFV2 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factJRDVSEHHXG3T : ¬(TopologyByExample.BiconnectedSpace (spYDXTPH4RM3D6)) :=
  propLogicHSOW4744KAQM _ _ fact35APYIE5YCON (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spYDXTPH4RM3D6)))
private theorem factMSBA4CXEFDAK : T1Space (spYDXTPH4RM3D6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOVXCWNN4WN4W factXHQWLYAEVSPG («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factXL6SZ3YHHM6E : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spYDXTPH4RM3D6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factE5O74DQ6ZXEW («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factZ2LTTXBHS2Y3 : ¬(TopologyByExample.HasDispersionPoint (spYDXTPH4RM3D6)) :=
  propLogicNXLAYIACK4BU _ _ _ factMSBA4CXEFDAK factXL6SZ3YHHM6E (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spYDXTPH4RM3D6)))
private theorem factJRF2XN2MBJZI : ¬(TotallyDisconnectedSpace (spYDXTPH4RM3D6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSBM5QDAJRNIY («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factKD54ZLGPPLXD : ¬(TotallySeparatedSpace (spYDXTPH4RM3D6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factPOFTZOA4IHQG : ¬(ZeroDimensionalSpace (spYDXTPH4RM3D6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factJM7EM4SLNKW6 : ¬(TopologyByExample.ScatteredSpace (spYDXTPH4RM3D6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factUML44ENBK3GI : ¬(DiscreteTopology (spYDXTPH4RM3D6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factKWFYCATPI7GI : ¬(TopologyByExample.PunctiformSpace (spYDXTPH4RM3D6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factMUO7PTUAENDV : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
private theorem factG2I63GQP7K3K : TopologyByExample.HasCountableDispersionSet (spYDXTPH4RM3D6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYNCBYVREKFPJ factMUO7PTUAENDV («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factXX6M7IGPZM45 : ¬(ContractibleSpace (spYDXTPH4RM3D6)) :=
  propLogicHSOW4744KAQM _ _ factA3RIQ5XRAOH3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spYDXTPH4RM3D6)))
private theorem factWD2Z5TTMVTL5 : ¬(TopologyByExample.FixedPointProperty (spYDXTPH4RM3D6)) :=
  propLogicBTI3WTX5LYSO _ _ fact35APYIE5YCON (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spYDXTPH4RM3D6)))
private theorem fact7WJ2OZAE2JF6 : ¬(CompactSpace (spYDXTPH4RM3D6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factDAFX44QMVXGW («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factWBRL4VIJAVCY : ¬(LocallyCompactSpace (spYDXTPH4RM3D6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factTVLOJC6BEBBY («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factTOGLTHBB52E4 : SigmaCompactSpace (spYDXTPH4RM3D6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTEVRI4M5X6D6 fact7WPSLWB3CGTB («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factUQPUPVKYHFNW : ¬(TopologyByExample.NowhereLocallyCompactSpace (spYDXTPH4RM3D6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factK6VRVHNZ5WVX («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factJWS25PER4B6G : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan := TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
private theorem factWFHRCJJFY46N : TopologyByExample.HasIsolatedPoint (spYDXTPH4RM3D6) :=
  propLogicJLNDTZPK3LVZ _ _ _ factJWS25PER4B6G («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factFNEFXLLEDWB5 : ¬(TopologyByExample.HomogeneousSpace (spYDXTPH4RM3D6)) :=
  have _h703 : Nontrivial Circle := conditionHEEW7LU6CTCF
  have _h704 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared00.fact7IOEVKABKI3D factNOND76Q2SXA5 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factJPZDTYEYMAIQ : ¬(TopologyByExample.BihomogeneousSpace (spYDXTPH4RM3D6)) :=
  propLogicHSOW4744KAQM _ _ factFNEFXLLEDWB5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spYDXTPH4RM3D6)))
private theorem factCA7ICWV7BAHH : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spYDXTPH4RM3D6)) :=
  propLogicHI6W2S3HT4NO _ _ _ _ _ _ _ Shared00.factZMIH2WLE7WN7 factA3NIYJQFF5WV factOZFMTKGZF4FC fact7WSWFO65MDNI («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factWML3Z7KPXXUD : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spYDXTPH4RM3D6)) :=
  propLogicHSOW4744KAQM _ _ factJPZDTYEYMAIQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spYDXTPH4RM3D6)))
private theorem factMQKSYRJZQOXQ : ¬(TopologyByExample.RigidSpace (spYDXTPH4RM3D6)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factQWXQCPZSKOD4 : SecondCountableTopology (spYDXTPH4RM3D6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZMIH2WLE7WN7 factA3NIYJQFF5WV («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factHYQHCTBDVTBT : ¬(TopologyByExample.EmbeddableInRealLine (spYDXTPH4RM3D6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact34FNPVYI4EDS («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQO4WPQ2ETNCN : ¬(∃ o : LinearOrder (spYDXTPH4RM3D6), @OrderTopology (spYDXTPH4RM3D6) _ o.toPreorder) := by
  have h719 : (SecondCountableTopology (spYDXTPH4RM3D6)) → (∃ o : LinearOrder (spYDXTPH4RM3D6), @OrderTopology (spYDXTPH4RM3D6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spYDXTPH4RM3D6)) := by
    clear * -
    let X : Type _ := spYDXTPH4RM3D6
    intro h1 h2
    let : SecondCountableTopology (spYDXTPH4RM3D6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spYDXTPH4RM3D6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spYDXTPH4RM3D6))
  have h714 : ¬(∃ o : LinearOrder (spYDXTPH4RM3D6), @OrderTopology (spYDXTPH4RM3D6) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spYDXTPH4RM3D6)) (∃ o : LinearOrder (spYDXTPH4RM3D6), @OrderTopology (spYDXTPH4RM3D6) _ o.toPreorder) (SecondCountableTopology (spYDXTPH4RM3D6)) factQWXQCPZSKOD4 factHYQHCTBDVTBT h719
  exact h714
private theorem factYERTJNEIJGB4 : TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan :=
  propLogicILAKSUV5ZV37 _ _ _ factJLNADLPJT7CS factTRNJINOARUN7 (fun _ h2 ↦ «conditional_rule.normal-less-than-continuum-implies-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (h2 := h2))
private theorem factLSSRL5T4SYIT : TopologyByExample.DimAtMostOneSpace (spYDXTPH4RM3D6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4GQDWPDDYQYM factYERTJNEIJGB4 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factNHGWKSTLIPPG : TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factYERTJNEIJGB4 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem factLJOQE7HXPMDM : TopologyByExample.FiniteDimensionalSpace (spYDXTPH4RM3D6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7LX3FDBDA6J2 factNHGWKSTLIPPG («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factVUK4FBEJZL7P : TopologyByExample.CountableDimensionalSpace (spYDXTPH4RM3D6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFSQKY2ONKWHO factI7SISAFIDX6O («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factMIBE3QEPH26X : ParacompactSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factKVG7BRSLOABO (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.MetricFan)))
private theorem factBIPV5T6VEQZ6 : TopologyByExample.UltranormalSpace TopologyByExample.MetricFan :=
  propLogicDPJCKFJ5PK3S _ _ _ _ factMIBE3QEPH26X factRNFY5DU2ME4R factOZFMTKGZF4FC (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-ultranormal» (X := (TopologyByExample.MetricFan)))
private theorem factTPZJPXF2GM35 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factBIPV5T6VEQZ6 (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem factE4DUGCDRLNBG : TopologyByExample.WeaklyInfiniteDimensionalSpace (spYDXTPH4RM3D6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWDQNWTA3PCSZ factTPZJPXF2GM35 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factWAXTC5KDEWVL : TopologicalSpace.IsCompletelyMetrizableSpace (spYDXTPH4RM3D6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKXM4P5V2OUKI factXPC5LIWDRTCY («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem factVHKLICQJHX4Z : TopologicalSpace.SeparableSpace (spYDXTPH4RM3D6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTGINRJEPPBZW factEOYQG2JCZF6E («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2V3MAKSIJR6X : Nonempty (ℕ → ℕ) := by
  have h744 : Nonempty (ℕ → ℕ) := inferInstance
  exact h744
private theorem fact4PE5HGQ2HHGX : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h743 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h745 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factOBJPFJSFX5YN : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h748 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h749 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact7DUWLYHSQ55D : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factWLF6E3J5JQ4W : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ fact4PE5HGQ2HHGX (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem factZ34MGBGXC7QV : T1Space ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOVXCWNN4WN4W Shared00.fact2BL7I3WPHVZ6 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factETHFXZLBYMBM : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factE5O74DQ6ZXEW («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factDJZ3N7DYDZUW : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicNXLAYIACK4BU _ _ _ factZ34MGBGXC7QV factETHFXZLBYMBM (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem factOL5Q2OS35KGX : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSBM5QDAJRNIY («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factX57RUZTUHDCH : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factAY45XKEBSL6D : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factEXK4MACJKYGA : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factXVGUY3K4XYH7 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factF6VEESMNTINS : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact6D47RCX6OKBK : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYNCBYVREKFPJ Shared00.factRX3P67KREOVR («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factTTTQ4P7LFONK : ¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factOBJPFJSFX5YN (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem factOWFLCJ2EDHNE : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ fact4PE5HGQ2HHGX (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem factQKTBCOXLS65D : ¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factTJFRGCSYZ3FW : ¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factRBFD3SGRW4UL : ¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factV257H5GSLCIM : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factK6VRVHNZ5WVX («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factIQ7HKK7XIC33 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factG3RFBMITES34 Shared00.factA4WH2RFKMWJX («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factQYDGY5TXQPF6 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  have _h790 : Nontrivial Circle := conditionHEEW7LU6CTCF
  have _h791 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared00.fact7IOEVKABKI3D Shared00.factV7XBV4C2KWCK («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factQ223MKHXKCNW : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factQYDGY5TXQPF6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem factQS42XUQZQSJ7 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factWA4Q7P5DOF7M Shared00.factRHPS45AXKOVD (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factNAEBPTQD2O2C : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicHSOW4744KAQM _ _ factQ223MKHXKCNW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))))
private theorem fact6RJV33ODUXOY : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact2SMZ62XFOTZD : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZMIH2WLE7WN7 Shared00.factKH3PD26I725J («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factHLTQAZNVKWNN : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact34FNPVYI4EDS («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3ITFTTJSWHCZ : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h806 : (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) := by
    clear * -
    let X : Type _ := (Circle) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))
  have h801 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ → ℕ))) fact2SMZ62XFOTZD factHLTQAZNVKWNN h806
  exact h801
private theorem fact3AQM76C2HIXM : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4GQDWPDDYQYM Shared00.fact37ECF7CLB6QH («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factONJMM74OLYND : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7LX3FDBDA6J2 Shared00.factFQWOGDOBUFFM («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factXDPHC75WS2WB : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFSQKY2ONKWHO Shared00.factIVZVLOMIR6MT («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factHUI543GUCT66 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWDQNWTA3PCSZ Shared00.factODQBWEYKKRH5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem fact3JBBOMG6VRGE : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKXM4P5V2OUKI Shared00.factBBYOC3E5WOK3 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → ℕ)))
private theorem factDAA2OFBRC46O : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTGINRJEPPBZW Shared00.factS3AVZIU5ZFIB («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBPOGOG7ENRYJ : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := by
  have h821 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h821
  have h820 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := inferInstance
  exact h820
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h824 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h824
  have h823 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h824
    exact (inferInstance))
  exact h823
private theorem factZTNOP557UGLD : ¬(PreconnectedSpace (sp5PTZHG6ON5HQ)) :=
  have _h822 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := conditionBPOGOG7ENRYJ
  have _h825 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact27GMTDCFBTOM : ¬(TopologyByExample.PathPreconnectedSpace (sp5PTZHG6ON5HQ)) :=
  have _h828 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := conditionBPOGOG7ENRYJ
  have _h829 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factAEQBGS3WDSDP : ¬(LocallyConnectedSpace (sp5PTZHG6ON5HQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact7DUWLYHSQ55D («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factFDLEW2E745RV : ¬(TopologyByExample.BiconnectedSpace (sp5PTZHG6ON5HQ)) :=
  propLogicHSOW4744KAQM _ _ factZTNOP557UGLD (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5PTZHG6ON5HQ)))
private theorem factDNH5IKAO4R4D : T1Space (sp5PTZHG6ON5HQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factZ34MGBGXC7QV Shared00.factIVLTXHFEXM4G («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact7NUECCBXQO67 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5PTZHG6ON5HQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factETHFXZLBYMBM («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factAAIY6OLT6EBD : ¬(TopologyByExample.HasDispersionPoint (sp5PTZHG6ON5HQ)) :=
  propLogicNXLAYIACK4BU _ _ _ factDNH5IKAO4R4D fact7NUECCBXQO67 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5PTZHG6ON5HQ)))
private theorem factUJJP3WNEU4TH : ¬(TotallyDisconnectedSpace (sp5PTZHG6ON5HQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factOL5Q2OS35KGX («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factTLCF6YH225S7 : ¬(TotallySeparatedSpace (sp5PTZHG6ON5HQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factX57RUZTUHDCH («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factTMZVQVD34D2S : ¬(ZeroDimensionalSpace (sp5PTZHG6ON5HQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factAY45XKEBSL6D («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factNZBINRL5A34L : ¬(TopologyByExample.ScatteredSpace (sp5PTZHG6ON5HQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factEXK4MACJKYGA («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact2KS7UIF3RCMI : ¬(DiscreteTopology (sp5PTZHG6ON5HQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXVGUY3K4XYH7 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factD2LSPJBYBZLB : ¬(TopologyByExample.PunctiformSpace (sp5PTZHG6ON5HQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factF6VEESMNTINS («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factVNDAOP7HGV62 : TopologyByExample.HasCountableDispersionSet (sp5PTZHG6ON5HQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact6D47RCX6OKBK Shared00.factHIGK3ZGWBAPV («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factQB7PGMKWTOIA : ¬(ContractibleSpace (sp5PTZHG6ON5HQ)) :=
  propLogicHSOW4744KAQM _ _ fact27GMTDCFBTOM (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5PTZHG6ON5HQ)))
private theorem factCKOAGSN77HQX : ¬(TopologyByExample.FixedPointProperty (sp5PTZHG6ON5HQ)) :=
  propLogicBTI3WTX5LYSO _ _ factZTNOP557UGLD (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5PTZHG6ON5HQ)))
private theorem factMRZKB7YBC7L2 : ¬(CompactSpace (sp5PTZHG6ON5HQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQKTBCOXLS65D («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact4PZBIIMBJALD : ¬(LocallyCompactSpace (sp5PTZHG6ON5HQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factTJFRGCSYZ3FW («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factSBHAARPG4GES : ¬(SigmaCompactSpace (sp5PTZHG6ON5HQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factRBFD3SGRW4UL («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factQV7UHHVNNHC2 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5PTZHG6ON5HQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factCAXAZAFB4BHR : TopologyByExample.HasIsolatedPoint (sp5PTZHG6ON5HQ) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factV4XHTBGGTQQD : ¬(TopologyByExample.HomogeneousSpace (sp5PTZHG6ON5HQ)) :=
  have _h870 : Nonempty ((Circle) ⊕ (ℕ → ℕ)) := conditionBPOGOG7ENRYJ
  have _h871 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicTFPEMK7M3Q2Y _ _ _ fact7DUWLYHSQ55D Shared00.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factSAAQY5JWLYNT : ¬(TopologyByExample.BihomogeneousSpace (sp5PTZHG6ON5HQ)) :=
  propLogicHSOW4744KAQM _ _ factV4XHTBGGTQQD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5PTZHG6ON5HQ)))
private theorem factDCVSE3MEUIBL : TopologyByExample.CountableDenseHomogeneousSpace (sp5PTZHG6ON5HQ) :=
  propLogicNA4FZDH3CX7X _ _ _ factQS42XUQZQSJ7 Shared00.fact5HGB5JK5XPOU (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact6LM5NSVDMTFJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5PTZHG6ON5HQ)) :=
  propLogicHSOW4744KAQM _ _ factSAAQY5JWLYNT (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5PTZHG6ON5HQ)))
private theorem factZQJ4FA6YYI7M : ¬(TopologyByExample.RigidSpace (sp5PTZHG6ON5HQ)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factYKKECCULQ2VE : SecondCountableTopology (sp5PTZHG6ON5HQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact2SMZ62XFOTZD Shared00.factXPUREMU64WBM («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact2CMHNCVKVT5M : ¬(TopologyByExample.EmbeddableInRealLine (sp5PTZHG6ON5HQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factHLTQAZNVKWNN («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDZTSOYBYBJRI : ¬(∃ o : LinearOrder (sp5PTZHG6ON5HQ), @OrderTopology (sp5PTZHG6ON5HQ) _ o.toPreorder) := by
  have h886 : (SecondCountableTopology (sp5PTZHG6ON5HQ)) → (∃ o : LinearOrder (sp5PTZHG6ON5HQ), @OrderTopology (sp5PTZHG6ON5HQ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5PTZHG6ON5HQ)) := by
    clear * -
    let X : Type _ := sp5PTZHG6ON5HQ
    intro h1 h2
    let : SecondCountableTopology (sp5PTZHG6ON5HQ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5PTZHG6ON5HQ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5PTZHG6ON5HQ))
  have h881 : ¬(∃ o : LinearOrder (sp5PTZHG6ON5HQ), @OrderTopology (sp5PTZHG6ON5HQ) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (sp5PTZHG6ON5HQ)) (∃ o : LinearOrder (sp5PTZHG6ON5HQ), @OrderTopology (sp5PTZHG6ON5HQ) _ o.toPreorder) (SecondCountableTopology (sp5PTZHG6ON5HQ)) factYKKECCULQ2VE fact2CMHNCVKVT5M h886
  exact h881
private theorem factIEQMMA4BAANJ : TopologyByExample.DimAtMostOneSpace (sp5PTZHG6ON5HQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact3AQM76C2HIXM Shared00.fact5GHANZSUCI62 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factR2AXTXB4QAFE : TopologyByExample.FiniteDimensionalSpace (sp5PTZHG6ON5HQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factONJMM74OLYND Shared00.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factAAOGAUXYFWYF : TopologyByExample.CountableDimensionalSpace (sp5PTZHG6ON5HQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factXDPHC75WS2WB Shared00.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact7HUBH3XPXFGW : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5PTZHG6ON5HQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factHUI543GUCT66 Shared00.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factQ7GBRADGWUFB : TopologicalSpace.IsCompletelyMetrizableSpace (sp5PTZHG6ON5HQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact3JBBOMG6VRGE Shared00.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factRGR3MOJKVJCJ : TopologicalSpace.SeparableSpace (sp5PTZHG6ON5HQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factDAA2OFBRC46O Shared00.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factKHPLMFRUV7GC : ¬(PreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h900 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h901 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (Bool)))
private theorem factJQUKH2JSI5DE : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h904 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h905 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem factAFWOMQYNZXYB : LocallyConnectedSpace ((Circle) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factBAXPULWZJPXK Shared00.factJIKAH2LTSILV («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (Bool)))
private theorem factYGWZDQNN6VMG : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factKHPLMFRUV7GC (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact47RXZIQA44LS : T1Space ((Circle) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOVXCWNN4WN4W Shared00.factIVLTXHFEXM4G («conditional_rule.sum-t1» (X := (Circle)) (Y := (Bool)))
private theorem fact5CP5V6VAPIJK : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factE5O74DQ6ZXEW («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact2W3WLD7HA26V : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool))) :=
  propLogicNXLAYIACK4BU _ _ _ fact47RXZIQA44LS fact5CP5V6VAPIJK (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (Bool))))
private theorem factM62QEG4CRHL5 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factSBM5QDAJRNIY («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem factSWNEEFKR632B : ¬(TotallySeparatedSpace ((Circle) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem factRXI2LWVPG3DB : ¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem factEQ36UVZOLR3M : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.sum-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact6KAREE55EOXB : ¬(DiscreteTopology ((Circle) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (Bool)))
private theorem factN665KNJKY7RP : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (Bool)))
private theorem factAING3DBG62LL : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYNCBYVREKFPJ Shared00.factHIGK3ZGWBAPV («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (Bool)))
private theorem fact6JJCD4P4VCJM : ¬(ContractibleSpace ((Circle) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factJQUKH2JSI5DE (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact6XE2SST5Y6NH : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool))) :=
  propLogicBTI3WTX5LYSO _ _ factKHPLMFRUV7GC (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem factNAPIL634W5VU : CompactSpace ((Circle) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (Circle)) (Y := (Bool)))
private theorem factZE4QJVVSCA27 : LocallyCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factK6TBV6VPJPSI Shared00.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact2BQAB6WGP6HO : SigmaCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTEVRI4M5X6D6 Shared00.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (Bool)))
private theorem factABTIDDBUFWR2 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factK6VRVHNZ5WVX («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem factUALFNVXJCQWG : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool)) :=
  propLogic6HVVHUFGWDES _ _ _ Shared00.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact77KKZ4LQTMEN : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool))) :=
  have _h946 : Nontrivial Circle := conditionHEEW7LU6CTCF
  have _h947 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared00.fact7IOEVKABKI3D Shared00.factZ3ROQCLJ63DT («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (Bool)))
private theorem factPV4KSCHYBL4Z : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ fact77KKZ4LQTMEN (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem factN77XIR62G6UA : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factWA4Q7P5DOF7M Shared00.fact5HGB5JK5XPOU (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem factTUJ4ZLRHZDKP : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factPV4KSCHYBL4Z (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem factGLEA3D77MS3F : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool))) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (Bool)))
private theorem factOUL45AEOMJI2 : ¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factDQORMFDCDOSA Shared00.factHX7DJF3KQS3K («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (Bool)))
private theorem factVA7J2DR6KJN6 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact34FNPVYI4EDS («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (Bool)))
private theorem factVAUDVIUQ77YW : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4GQDWPDDYQYM Shared00.fact5GHANZSUCI62 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (Bool)))
private theorem fact2KKOAOGCHEG7 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact7LX3FDBDA6J2 Shared00.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem factL6UI5HRAXDZ4 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFSQKY2ONKWHO Shared00.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem factIVHCTS3BJE46 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factWDQNWTA3PCSZ Shared00.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem factKX2EJF7W2BCJ : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKXM4P5V2OUKI Shared00.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (Bool)))
private theorem factUARV7IIOV5DX : TopologicalSpace.SeparableSpace ((Circle) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTGINRJEPPBZW Shared00.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (Circle)) (Y := (Bool)))
private theorem factLTVOD2OA6LHT : ¬(PreconnectedSpace ((Circle) × (Bool))) :=
  have _h974 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h975 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicEORSNBC7IGRK _ _ _ Shared00.factL2AEPAGEGLDJ («conditional_rule.product-connected» (X := (Circle)) (Y := (Bool)))
private theorem factGIFKQQGMWZ3D : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool))) :=
  have _h978 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h979 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact7SIMYLZ75VH3 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem factYXOPPE7SYX7P : LocallyConnectedSpace ((Circle) × (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factBAXPULWZJPXK Shared00.factJIKAH2LTSILV (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact5TV5UO2J32Q7 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool))) :=
  have _h984 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h985 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicAQEP42RROULG _ _ _ Shared00.factM35NSLEKYFDJ («conditional_rule.product-biconnected-factors» (X := (Circle)) (Y := (Bool)))
private theorem factGOIBAESZRVJH : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool))) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact2DLSVGBFGUA4 («conditional_rule.product-has-dispersion-point-factors» (X := (Circle)) (Y := (Bool)))
private theorem factNRF4QQ7KPPM7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool))) :=
  have _h990 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h991 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factE5O74DQ6ZXEW («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem factFPROVNUZPMYZ : ¬(TotallyDisconnectedSpace ((Circle) × (Bool))) :=
  have _h994 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h995 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factSBM5QDAJRNIY («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem factIL4FZGTO7A2L : ¬(TotallySeparatedSpace ((Circle) × (Bool))) :=
  have _h998 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h999 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem factSMJK5B5WPXO6 : ¬(ZeroDimensionalSpace ((Circle) × (Bool))) :=
  have _h1002 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1003 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem factFYDHF7DPBJ4K : ¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool))) :=
  have _h1006 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1007 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.product-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact46QEI7UUB266 : ¬(DiscreteTopology ((Circle) × (Bool))) :=
  have _h1010 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicFMFBO3QBI4TO _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Bool)))
private theorem factTIRQPY2B6S2S : ¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool))) :=
  have _h1013 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1014 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicAQEP42RROULG _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact64F6XNV4SVVM : TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool)) :=
  have _h1017 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1018 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicJOZRWJ2RXML3 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factYNCBYVREKFPJ Shared00.factDSAVAFEVTSED Shared00.factZ3ROQCLJ63DT («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (Bool)))
private theorem factXVIISNEERWKF : ¬(ContractibleSpace ((Circle) × (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5BF4YIWU5KYP («conditional_rule.product-contractible» (X := (Circle)) (Y := (Bool)))
private theorem factXQT7MLNZV32P : ¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool))) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Bool)))
private theorem factPTODSXTNHBVR : CompactSpace ((Circle) × (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factDQORMFDCDOSA (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact24WX2NSQKBXR : LocallyCompactSpace ((Circle) × (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factK6TBV6VPJPSI Shared00.factVMBVCLNHS643 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem factHWFLIZ2AYDGW : SigmaCompactSpace ((Circle) × (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factTEVRI4M5X6D6 Shared00.fact7IHJAARVWI4J (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem factXE52O3NXYUML : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool))) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factK6VRVHNZ5WVX Shared00.factW2WRIPCSCDLL («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Bool)))
private theorem factNHLJW56M35IX : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factG3RFBMITES34 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Bool)))
private theorem factET4MFOKB3FQE : TopologyByExample.HomogeneousSpace ((Circle) × (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact3YBNUIIUYUH2 Shared00.factZ7X4W6W3XNOM (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem factVWGZJDXF5ENO : TopologyByExample.BihomogeneousSpace ((Circle) × (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factO3ML7JGPAGWD Shared00.factQ4F3KMPHVJKR (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (Bool)))
private theorem factQXEDK4VNA5AG : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool)) :=
  propLogicVEBSKBEKPPNU _ _ _ _ _ Shared00.factWA4Q7P5DOF7M Shared00.fact7MBE5QM3AHDX («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (Bool)))
private theorem factQAVR7Q2G6I4G : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factUGFSLWTW37TR Shared00.factMCX7EKVT3VTI (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (Bool)))
private theorem factXK22VLUA7PN6 : ¬(TopologyByExample.RigidSpace ((Circle) × (Bool))) :=
  have _h1043 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1044 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicAQEP42RROULG _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Bool)))
private theorem factTVQJZ6CV2TER : ¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder) :=
  have _h1047 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1048 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factHX7DJF3KQS3K («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Bool)))
private theorem factIJYBPA3I6DPQ : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool))) :=
  have _h1051 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1052 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicAQEP42RROULG _ _ _ Shared00.fact34FNPVYI4EDS («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (Bool)))
private theorem factSWW56NFRIE2G : RegularSpace ((Circle) × (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factF4RIIKJRLRUL Shared00.factIMZZWLN3YTDU (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Bool)))
private theorem factTO23U24VLSAG : T1Space ((Circle) × (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factOVXCWNN4WN4W Shared00.factIVLTXHFEXM4G (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Bool)))
private theorem factIFFS6F4S3EYA : TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool)) :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factHWFLIZ2AYDGW factSWW56NFRIE2G factTO23U24VLSAG fact64F6XNV4SVVM (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (Bool))))
private theorem factMQXG2BPADBHX : TopologyByExample.CWComplexSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (Bool)))
private theorem fact2QIUZTLRYCIH : TopologyByExample.CWComplexSpace ((Circle) × (Bool)) :=
  propLogicRHYMHOSDWMAZ _ _ _ _ _ Shared00.factBWDBZK2R3JOV factMQXG2BPADBHX Shared00.factK6TBV6VPJPSI («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem factRYISA4YSODEF : TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogicIRMZMUXRMMDI _ _ _ fact2QIUZTLRYCIH factPTODSXTNHBVR (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := ((Circle) × (Bool))))
private theorem factZR4IE5MX4SNP : TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factFSQKY2ONKWHO Shared00.factXX2IP5AIBPUC (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Bool)))
private theorem factIFDWOCQVNQRT : SecondCountableTopology ((Circle) × (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factZMIH2WLE7WN7 Shared00.factXPUREMU64WBM (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Bool)))
private theorem factHTO5ZT6ADNTU : CompletelyNormalSpace ((Circle) × (Bool)) :=
  have _h1072 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicO42LYDPA36XR _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factSBD3ZWPS66YB («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (Bool)))
private theorem factV42O27U575XT : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factIFDWOCQVNQRT factHTO5ZT6ADNTU factZR4IE5MX4SNP (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (Bool))))
private theorem factIV3B7XUDRGGV : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factKXM4P5V2OUKI Shared00.fact4NCCQX6AJKOT (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact447MG4YRFXAT : TopologicalSpace.SeparableSpace ((Circle) × (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factTGINRJEPPBZW Shared00.factHBQD4VHIGSBB (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Bool)))
private theorem factCFF4QGZ5WHV2 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan) :=
  propLogicPO62FX7M2V75 _ _ _ factOZFMTKGZF4FC factWGWYQHRDPHBN (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := (TopologyByExample.MetricFan)))
private theorem factZZLYEEKEHGHM : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan) :=
  propLogicSVMN6TSMX6EO _ _ _ _ factMIBE3QEPH26X factOZFMTKGZF4FC factDAFX44QMVXGW (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact5FDTUECUPDFY : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogicIRMZMUXRMMDI _ _ _ factOZFMTKGZF4FC factKVG7BRSLOABO (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem factAMGLAMQJFVLI : T0Space TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ factOZFMTKGZF4FC (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem factNZFWN4TMFBSG : TotallySeparatedSpace TopologyByExample.MetricFan :=
  propLogicILAKSUV5ZV37 _ _ _ fact5FDTUECUPDFY factAMGLAMQJFVLI (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MetricFan)))
private theorem factUZ5L2TDFLH4P : TopologyByExample.PunctiformSpace TopologyByExample.MetricFan :=
  propLogicOVQ5B3QYRHE2 _ _ factNOND76Q2SXA5 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.MetricFan)))
private theorem factW4Y5IBGJBSES : ¬(ContractibleSpace TopologyByExample.MetricFan) :=
  propLogicHSOW4744KAQM _ _ factLVEUDNE4OYWN (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact37TYQDKZ77HZ : TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-omega-rothberger» (X := (TopologyByExample.MetricFan)))
private theorem factEIAAW5CQI56B : ¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan) :=
  propLogicPO62FX7M2V75 _ _ _ fact37TYQDKZ77HZ factWGWYQHRDPHBN (fun _ h2 ↦ «conditional_rule.fixed-point-property-omega-rothberger-implies-strongly-connected» (X := (TopologyByExample.MetricFan)) (h2 := h2))
private theorem factGHJAOI7FFXDB : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_homogeneous
private theorem factVSY4X56CA533 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan) :=
  propLogicHSOW4744KAQM _ _ factGHJAOI7FFXDB (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.MetricFan)))
private theorem factXO6SQ4SOUYQC : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_countableDenseHomogeneous
private theorem factERJM6XWJAMVB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan) :=
  propLogicHSOW4744KAQM _ _ factVSY4X56CA533 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEYQBMIAPYJ3H : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1102 : (TopologyByExample.UltraparacompactSpace TopologyByExample.MetricFan) → (TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.MetricFan
      intro h1 h2
      let : TopologyByExample.UltraparacompactSpace TopologyByExample.MetricFan := h1
      let : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := h2
      exact («conditional_rule.ultraparacompact-metrizable-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder)
    have h1101 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := propLogicZ5QG5UVBVFQI (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan) (TopologyByExample.UltraparacompactSpace TopologyByExample.MetricFan) factL7AHZSNTBIIR factKVG7BRSLOABO h1102
    exact h1101
private theorem factV75MTIAEMTVK : TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan :=
  propLogic2LR5MIIPGYPF _ _ _ _ fact5FDTUECUPDFY factA3NIYJQFF5WV factXHQWLYAEVSPG (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h1106 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1106
private theorem factBJPFUWUX7SV4 : ¬(PreconnectedSpace (spQNXGTUQE5MF2)) :=
  have _h1107 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1108 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factSCGTC7A4QD4Y : ¬(TopologyByExample.PathPreconnectedSpace (spQNXGTUQE5MF2)) :=
  have _h1111 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1112 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact5LBBUNSWUWSJ : ¬(LocallyConnectedSpace (spQNXGTUQE5MF2)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3VFYBVM7UFV2 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factSBFYHDSF646Y : ¬(TopologyByExample.BiconnectedSpace (spQNXGTUQE5MF2)) :=
  propLogicHSOW4744KAQM _ _ factBJPFUWUX7SV4 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spQNXGTUQE5MF2)))
private theorem factZ3LV4ZCRBHZT : T1Space (spQNXGTUQE5MF2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factX7E4JT5B7UY7 factXHQWLYAEVSPG («conditional_rule.sum-t1» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factOC6IKCNO43XC : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spQNXGTUQE5MF2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factTCQ7M3DY7FRL : ¬(TopologyByExample.HasDispersionPoint (spQNXGTUQE5MF2)) :=
  propLogicNXLAYIACK4BU _ _ _ factZ3LV4ZCRBHZT factOC6IKCNO43XC (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spQNXGTUQE5MF2)))
private theorem factUFCIDSXYIVNZ : ¬(TotallyDisconnectedSpace (spQNXGTUQE5MF2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factZUDZO4OSU6A3 : ¬(TotallySeparatedSpace (spQNXGTUQE5MF2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact4JZIPTXD2ZHK : ¬(ZeroDimensionalSpace (spQNXGTUQE5MF2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factQZMMH262YKOZ : ¬(TopologyByExample.ScatteredSpace (spQNXGTUQE5MF2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact42CRUXESDCYZ («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factTST7YKFOMMJ2 : ¬(DiscreteTopology (spQNXGTUQE5MF2)) :=
  propLogicEORSNBC7IGRK _ _ _ fact7WSWFO65MDNI («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factGI7K55OYKJ6T : ¬(TopologyByExample.PunctiformSpace (spQNXGTUQE5MF2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact6L43TWODYGMY : TopologyByExample.HasCountableDispersionSet (spQNXGTUQE5MF2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factELSCXGGM4ND5 factMUO7PTUAENDV («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factOIGB7QHWP5TC : ¬(ContractibleSpace (spQNXGTUQE5MF2)) :=
  propLogicHSOW4744KAQM _ _ factSCGTC7A4QD4Y (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spQNXGTUQE5MF2)))
private theorem factZLFOXAB75T46 : ¬(TopologyByExample.FixedPointProperty (spQNXGTUQE5MF2)) :=
  propLogicBTI3WTX5LYSO _ _ factBJPFUWUX7SV4 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spQNXGTUQE5MF2)))
private theorem factRM5H44IM7CSX : ¬(CompactSpace (spQNXGTUQE5MF2)) :=
  propLogicEORSNBC7IGRK _ _ _ factDAFX44QMVXGW («conditional_rule.sum-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact5IEYD6U7SHMK : ¬(LocallyCompactSpace (spQNXGTUQE5MF2)) :=
  propLogicEORSNBC7IGRK _ _ _ factTVLOJC6BEBBY («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factZSMWT5BQOB3W : SigmaCompactSpace (spQNXGTUQE5MF2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEFEUQ6U46UPG fact7WPSLWB3CGTB («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact3O5SCMAR22PP : ¬(TopologyByExample.NowhereLocallyCompactSpace (spQNXGTUQE5MF2)) :=
  propLogicEORSNBC7IGRK _ _ _ factUCKLWCRCGM3D («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factIVQ2JKTN57ZT : TopologyByExample.HasIsolatedPoint (spQNXGTUQE5MF2) :=
  propLogic6HVVHUFGWDES _ _ _ factJWS25PER4B6G («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact54LH474BXFF4 : ¬(TopologyByExample.HomogeneousSpace (spQNXGTUQE5MF2)) :=
  have _h1153 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1154 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic3ER27UTIWHRY _ _ _ Shared00.fact7DCE5OJAYXNO fact3VFYBVM7UFV2 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factOXVNZ7S4EXLT : ¬(TopologyByExample.BihomogeneousSpace (spQNXGTUQE5MF2)) :=
  propLogicHSOW4744KAQM _ _ fact54LH474BXFF4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spQNXGTUQE5MF2)))
private theorem factBM55VIMUDC55 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spQNXGTUQE5MF2)) :=
  propLogic7N7EBELGY4PW _ _ _ _ _ _ _ Shared00.factLYEEXVTCGFNW factA3NIYJQFF5WV factOZFMTKGZF4FC fact7WSWFO65MDNI («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factBVWZVVVUW4UH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQNXGTUQE5MF2)) :=
  propLogicHSOW4744KAQM _ _ factOXVNZ7S4EXLT (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spQNXGTUQE5MF2)))
private theorem factQFP3L7WZNTPB : ¬(TopologyByExample.RigidSpace (spQNXGTUQE5MF2)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factAGONW4SMB4EJ («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFI7SS4VQNYAD : ∃ o : LinearOrder (spQNXGTUQE5MF2), @OrderTopology (spQNXGTUQE5MF2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1165 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder (spQNXGTUQE5MF2), @OrderTopology (spQNXGTUQE5MF2) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := TopologyByExample.MetricFan
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder (spQNXGTUQE5MF2), @OrderTopology (spQNXGTUQE5MF2) _ o.toPreorder)))
    have h1164 : ∃ o : LinearOrder (spQNXGTUQE5MF2), @OrderTopology (spQNXGTUQE5MF2) _ o.toPreorder := propLogicFWGDZMGCRJBD (CompactSpace TopologyByExample.MetricFan) (CompactSpace ℝ) (∃ o : LinearOrder (spQNXGTUQE5MF2), @OrderTopology (spQNXGTUQE5MF2) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared00.factMJN5IHBHX6WV factEYQBMIAPYJ3H Shared00.factORBRTPO755C3 factDAFX44QMVXGW h1165
    exact h1164
private theorem factC37R4UN3QBJH : TopologyByExample.EmbeddableInRealLine (spQNXGTUQE5MF2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3HSLZOPX4KLE factV75MTIAEMTVK («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factITXUONTAHR4O : TopologyByExample.DimAtMostOneSpace (spQNXGTUQE5MF2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOL5GHQGFV5EW factYERTJNEIJGB4 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factUIWIILFE74BH : TopologyByExample.FiniteDimensionalSpace (spQNXGTUQE5MF2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSER6WPROXDCR factNHGWKSTLIPPG («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factGE5NWJYLRXBO : TopologyByExample.CountableDimensionalSpace (spQNXGTUQE5MF2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEHKAO3LN3XCQ factI7SISAFIDX6O («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact3G4MOUPZFVOT : TopologyByExample.WeaklyInfiniteDimensionalSpace (spQNXGTUQE5MF2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJ25XQY3ORFHA factTPZJPXF2GM35 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factU7CWIMEYLXSJ : TopologicalSpace.IsCompletelyMetrizableSpace (spQNXGTUQE5MF2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEBUKQLY4W6LC factXPC5LIWDRTCY («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact2BLAOX2NJEQ5 : TopologicalSpace.SeparableSpace (spQNXGTUQE5MF2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYCIQSXHZHR55 factEOYQG2JCZF6E («conditional_rule.sum-separable» (X := (ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h1184 : Nonempty (ℕ → Bool) := inferInstance
  exact h1184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVWMX2HBKAJON : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := by
  have h1183 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  let : Nonempty TopologyByExample.MetricFan := h1183
  have h1185 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h1185
  have h1182 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := inferInstance
  exact h1182
private theorem factSZF4COMG7G3L : ¬(PreconnectedSpace (sp34VOCRSYYAJ5)) :=
  have _h1181 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1186 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := conditionVWMX2HBKAJON
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factMLTC5RZ6ZCAS : ¬(TopologyByExample.PathPreconnectedSpace (sp34VOCRSYYAJ5)) :=
  have _h1189 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1190 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := conditionVWMX2HBKAJON
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factBAMNSLDNJCWU : ¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h1194 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h1195 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZ66TQWN3CUB6 («conditional_rule.product-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factMT5LZBYUODM4 : ¬(LocallyConnectedSpace (sp34VOCRSYYAJ5)) :=
  propLogicAHF5TYLWUN4T _ _ _ factBAMNSLDNJCWU («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact7NEHQIZIZKKB : ¬(TopologyByExample.BiconnectedSpace (sp34VOCRSYYAJ5)) :=
  propLogicHSOW4744KAQM _ _ factSZF4COMG7G3L (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp34VOCRSYYAJ5)))
private theorem factO7RSZOB5D6Q5 : T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogicNA4FZDH3CX7X _ _ _ factXHQWLYAEVSPG Shared00.fact5GLI347YJ3VN (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factXRVIUXQ65JDJ : T1Space (sp34VOCRSYYAJ5) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factX7E4JT5B7UY7 factO7RSZOB5D6Q5 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factJQUKLGOABHUP : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp34VOCRSYYAJ5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factCXDXRVAX576Y : ¬(TopologyByExample.HasDispersionPoint (sp34VOCRSYYAJ5)) :=
  propLogicNXLAYIACK4BU _ _ _ factXRVIUXQ65JDJ factJQUKLGOABHUP (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp34VOCRSYYAJ5)))
private theorem factMI74QY2N65ZR : ¬(TotallyDisconnectedSpace (sp34VOCRSYYAJ5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factA2HKHPC5ZRZW : ¬(TotallySeparatedSpace (sp34VOCRSYYAJ5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact6AQCWAJJSWLZ : ¬(ZeroDimensionalSpace (sp34VOCRSYYAJ5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact4ECDYV7FLXUT : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h1216 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h1217 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factF2CUQVNZMMXR : ¬(TopologyByExample.ScatteredSpace (sp34VOCRSYYAJ5)) :=
  propLogicAHF5TYLWUN4T _ _ _ fact4ECDYV7FLXUT («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factZZMGORFC24IE : ¬(DiscreteTopology ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h1222 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ fact7WSWFO65MDNI («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factZNQK43CBRPMF : ¬(DiscreteTopology (sp34VOCRSYYAJ5)) :=
  propLogicAHF5TYLWUN4T _ _ _ factZZMGORFC24IE («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factH4247PVD2VYD : ¬(TopologyByExample.PunctiformSpace (sp34VOCRSYYAJ5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact2F3JC57ECW4S : TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  have _h1229 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h1230 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic5MFK3DWCVRXD _ _ _ _ _ _ _ _ _ _ _ _ _ fact25QZXQXUS6KN factNOND76Q2SXA5 Shared00.factOILS73XWGSG5 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact7MXJOP4F6DLH : TopologyByExample.HasCountableDispersionSet (sp34VOCRSYYAJ5) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factELSCXGGM4ND5 fact2F3JC57ECW4S («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factO6OVRR3EJWU6 : ¬(ContractibleSpace (sp34VOCRSYYAJ5)) :=
  propLogicHSOW4744KAQM _ _ factMLTC5RZ6ZCAS (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp34VOCRSYYAJ5)))
private theorem factWLU7XGMR73RT : ¬(TopologyByExample.FixedPointProperty (sp34VOCRSYYAJ5)) :=
  propLogicBTI3WTX5LYSO _ _ factSZF4COMG7G3L (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp34VOCRSYYAJ5)))
private theorem factX5HY4KMXVS7Q : ¬(CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h1239 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h1240 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic6X4LPGK4BAIJ _ _ _ factDAFX44QMVXGW («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factH5VIKJYGY6ME : ¬(CompactSpace (sp34VOCRSYYAJ5)) :=
  propLogicAHF5TYLWUN4T _ _ _ factX5HY4KMXVS7Q («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factCWTTDUJQY44S : ¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h1245 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h1246 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicNACS6WE5I6RT _ _ _ factTVLOJC6BEBBY («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factA5G7Y3Y7RRS7 : ¬(LocallyCompactSpace (sp34VOCRSYYAJ5)) :=
  propLogicAHF5TYLWUN4T _ _ _ factCWTTDUJQY44S («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factXZRUEFGTR5NF : SigmaCompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogicNA4FZDH3CX7X _ _ _ fact7WPSLWB3CGTB Shared00.factH2QKYGLQH4PR (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factIM5CMUIMKUIQ : SigmaCompactSpace (sp34VOCRSYYAJ5) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEFEUQ6U46UPG factXZRUEFGTR5NF («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factXKSD2RDPSXMH : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  propLogicJZ4QQWTL2QRT _ _ _ factUCKLWCRCGM3D Shared00.fact3AJ6HM64QSIP («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factQDYNJGJE2URS : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp34VOCRSYYAJ5)) :=
  propLogicAHF5TYLWUN4T _ _ _ factXKSD2RDPSXMH («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factNW3W272DQFS5 : ¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact3U4CR55TYHCD («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact7SU5CQDBUCMU : ¬(TopologyByExample.HasIsolatedPoint (sp34VOCRSYYAJ5)) :=
  propLogicHHXNY4GWFWA3 _ _ _ Shared00.factFH3OWNN27C3T factNW3W272DQFS5 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factHSQH5PH25R3N : ¬(TopologyByExample.HomogeneousSpace (sp34VOCRSYYAJ5)) :=
  have _h1262 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1263 : Nonempty ((TopologyByExample.MetricFan) × (ℕ → Bool)) := conditionVWMX2HBKAJON
  propLogic3ER27UTIWHRY _ _ _ Shared00.fact7DCE5OJAYXNO factBAMNSLDNJCWU («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact7QFAFAYRZAEV : ¬(TopologyByExample.BihomogeneousSpace (sp34VOCRSYYAJ5)) :=
  propLogicHSOW4744KAQM _ _ factHSQH5PH25R3N (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp34VOCRSYYAJ5)))
private theorem factB4CJLCVP22AF : SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogicNA4FZDH3CX7X _ _ _ factA3NIYJQFF5WV Shared00.factBT7MKTLRPNFQ (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factPWJCF6NZTYE4 : SecondCountableTopology (sp34VOCRSYYAJ5) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factLYEEXVTCGFNW factB4CJLCVP22AF («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factUPAWN3HK3JLI : T2Space ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogicNA4FZDH3CX7X _ _ _ factRNFY5DU2ME4R Shared00.factE6LKLEVN3DST (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factQ3XIXGRLYSDR : T2Space (sp34VOCRSYYAJ5) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factL2R2SRW6CPR6 factUPAWN3HK3JLI («conditional_rule.sum-t2» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factOPNHJ2PZHI3U : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp34VOCRSYYAJ5)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factIM5CMUIMKUIQ factPWJCF6NZTYE4 factQ3XIXGRLYSDR factA5G7Y3Y7RRS7 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp34VOCRSYYAJ5)))
private theorem factCZPSVIO2WO5W : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp34VOCRSYYAJ5)) :=
  propLogicHSOW4744KAQM _ _ fact7QFAFAYRZAEV (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp34VOCRSYYAJ5)))
private theorem factCMFNIM6ZH6ST : ¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) :=
  have _h1281 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h1282 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicJTINVRQPEKBV _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factVC6YJGVHEQGM : ¬(TopologyByExample.RigidSpace (sp34VOCRSYYAJ5)) :=
  propLogicJMRY2EAP4NAE _ _ _ factCMFNIM6ZH6ST («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factTCVMP7WSMKD2 : ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogicNA4FZDH3CX7X _ _ _ fact5FDTUECUPDFY Shared00.factGEQMZFXENIYF (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQ5RKSCS3LYGJ : ∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1289 : (ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) → (SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool))) → (T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool))) → (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (TopologyByExample.MetricFan) × (ℕ → Bool)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) := h1
      let : SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) := h2
      let : T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder)
    have h1286 : ∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) (SecondCountableTopology ((TopologyByExample.MetricFan) × (ℕ → Bool))) (T1Space ((TopologyByExample.MetricFan) × (ℕ → Bool))) (ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) factTCVMP7WSMKD2 factB4CJLCVP22AF factO7RSZOB5D6Q5 h1289
    exact h1286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67Y6JE5BDMZ5 : ∃ o : LinearOrder (sp34VOCRSYYAJ5), @OrderTopology (sp34VOCRSYYAJ5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1290 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) ∨ (∃ o : LinearOrder (sp34VOCRSYYAJ5), @OrderTopology (sp34VOCRSYYAJ5) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (TopologyByExample.MetricFan) × (ℕ → Bool)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) ∨ (∃ o : LinearOrder (sp34VOCRSYYAJ5), @OrderTopology (sp34VOCRSYYAJ5) _ o.toPreorder)))
    have h1285 : ∃ o : LinearOrder (sp34VOCRSYYAJ5), @OrderTopology (sp34VOCRSYYAJ5) _ o.toPreorder := propLogicJWH4TIG4ILL7 (CompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool))) (CompactSpace ℝ) (∃ o : LinearOrder ((TopologyByExample.MetricFan) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.MetricFan) × (ℕ → Bool)) _ o.toPreorder) (∃ o : LinearOrder (sp34VOCRSYYAJ5), @OrderTopology (sp34VOCRSYYAJ5) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared00.factMJN5IHBHX6WV factQ5RKSCS3LYGJ Shared00.factORBRTPO755C3 factX5HY4KMXVS7Q h1290
    exact h1285
private theorem factR7XCPAN6GXBG : TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic2LR5MIIPGYPF _ _ _ _ factTCVMP7WSMKD2 factB4CJLCVP22AF factO7RSZOB5D6Q5 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factPKM3DOBQF7M4 : TopologyByExample.EmbeddableInRealLine (sp34VOCRSYYAJ5) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.fact3HSLZOPX4KLE factR7XCPAN6GXBG («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factA7RDCGAZ5LEI : LindelofSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
private theorem factEJJLORJ7V7YQ : LindelofSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogicFATC3AMDCWF5 _ _ _ _ _ factA7RDCGAZ5LEI Shared00.factD66FVHDWD7OV («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factAEWRQ3TDHX65 : TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogicNA4FZDH3CX7X _ _ _ factEJJLORJ7V7YQ factTCVMP7WSMKD2 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factSWDCBPRMMZPO : TopologyByExample.DimAtMostOneSpace (sp34VOCRSYYAJ5) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factOL5GHQGFV5EW factAEWRQ3TDHX65 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factHKGHRMMEVSSC : TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic2ONNXVYZFURY _ _ factAEWRQ3TDHX65 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factNDXURSJSV2FV : TopologyByExample.FiniteDimensionalSpace (sp34VOCRSYYAJ5) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factSER6WPROXDCR factHKGHRMMEVSSC («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factNOZOHBKBKVS3 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogicNA4FZDH3CX7X _ _ _ factI7SISAFIDX6O Shared00.factZDS34OKY6BV2 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem fact4D5MNYZIMH24 : TopologyByExample.CountableDimensionalSpace (sp34VOCRSYYAJ5) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEHKAO3LN3XCQ factNOZOHBKBKVS3 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factDHBPPU7QZ6PZ : TopologyByExample.UltraparacompactSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogicILAKSUV5ZV37 _ _ _ factTCVMP7WSMKD2 factEJJLORJ7V7YQ (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factY4D274B3NAVJ : TopologyByExample.UltranormalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogicOVQ5B3QYRHE2 _ _ factDHBPPU7QZ6PZ (fun _ ↦ «conditional_rule.ultraparacompact-implies-ultranormal» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact65G3HQVG2KNE : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogic2ONNXVYZFURY _ _ factY4D274B3NAVJ (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factKLU5THEZCEOQ : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp34VOCRSYYAJ5) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factJ25XQY3ORFHA fact65G3HQVG2KNE («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem factLB7DPTRCMYF2 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogicNA4FZDH3CX7X _ _ _ factXPC5LIWDRTCY Shared00.factF3TXXHE7LFMZ (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factZUDTGXKFTZH3 : TopologicalSpace.IsCompletelyMetrizableSpace (sp34VOCRSYYAJ5) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEBUKQLY4W6LC factLB7DPTRCMYF2 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
private theorem fact6S4RP47A2E7N : TopologicalSpace.SeparableSpace ((TopologyByExample.MetricFan) × (ℕ → Bool)) :=
  propLogicNA4FZDH3CX7X _ _ _ factEOYQG2JCZF6E Shared00.factK6ZP6FDQYJS2 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → Bool)))
private theorem factZFZMNAZNP6Q3 : TopologicalSpace.SeparableSpace (sp34VOCRSYYAJ5) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factYCIQSXHZHR55 fact6S4RP47A2E7N («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((TopologyByExample.MetricFan) × (ℕ → Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionDUDFAPHMCRIS : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := by
  have h1330 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  let : Nonempty (ℕ → ℕ) := h1330
  have h1329 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := inferInstance
  exact h1329
private theorem factN7AVQNB6ORPG : ¬(PreconnectedSpace (spU7VM4GSLD26M)) :=
  have _h1328 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1331 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := conditionDUDFAPHMCRIS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact7A3JTJLJ4ICT : ¬(TopologyByExample.PathPreconnectedSpace (spU7VM4GSLD26M)) :=
  have _h1334 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1335 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := conditionDUDFAPHMCRIS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factJVKE6TFF6JZC : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact7N3EISV65AQH : ¬(LocallyConnectedSpace (spU7VM4GSLD26M)) :=
  propLogicAHF5TYLWUN4T _ _ _ factJVKE6TFF6JZC («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factQUUN7KKBJ4XH : ¬(TopologyByExample.BiconnectedSpace (spU7VM4GSLD26M)) :=
  propLogicHSOW4744KAQM _ _ factN7AVQNB6ORPG (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spU7VM4GSLD26M)))
private theorem fact6FM3OH6U4UEP : T1Space ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact2BL7I3WPHVZ6 factXHQWLYAEVSPG («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factLGJYPKL2Z6NF : T1Space (spU7VM4GSLD26M) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factX7E4JT5B7UY7 fact6FM3OH6U4UEP («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factX3CXONYLOHST : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spU7VM4GSLD26M)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factQGI4U2UZEWC3 : ¬(TopologyByExample.HasDispersionPoint (spU7VM4GSLD26M)) :=
  propLogicNXLAYIACK4BU _ _ _ factLGJYPKL2Z6NF factX3CXONYLOHST (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spU7VM4GSLD26M)))
private theorem factVLMQC2J43XY6 : ¬(TotallyDisconnectedSpace (spU7VM4GSLD26M)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factQGMZ6ZF67YDR : ¬(TotallySeparatedSpace (spU7VM4GSLD26M)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factV5ZEKU4YK2SB : ¬(ZeroDimensionalSpace (spU7VM4GSLD26M)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem fact5NOIVRJ7FEA6 : ¬(TopologyByExample.ScatteredSpace (spU7VM4GSLD26M)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact42CRUXESDCYZ («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factODFZCJOGEMCQ : ¬(DiscreteTopology (spU7VM4GSLD26M)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factHCFMGUUQT4Z4 : ¬(TopologyByExample.PunctiformSpace (spU7VM4GSLD26M)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factHMMC645Z2FMN : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRX3P67KREOVR factMUO7PTUAENDV («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact5OM4Z5VPS5E6 : TopologyByExample.HasCountableDispersionSet (spU7VM4GSLD26M) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factELSCXGGM4ND5 factHMMC645Z2FMN («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factLQL6WBF7D7OB : ¬(ContractibleSpace (spU7VM4GSLD26M)) :=
  propLogicHSOW4744KAQM _ _ fact7A3JTJLJ4ICT (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spU7VM4GSLD26M)))
private theorem factMXZRLQW3467L : ¬(TopologyByExample.FixedPointProperty (spU7VM4GSLD26M)) :=
  propLogicBTI3WTX5LYSO _ _ factN7AVQNB6ORPG (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spU7VM4GSLD26M)))
private theorem factDW2UEIX5QHWB : ¬(CompactSpace (spU7VM4GSLD26M)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factSFCX6AMXENJF : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factROMVQGILCN3M : ¬(LocallyCompactSpace (spU7VM4GSLD26M)) :=
  propLogicAHF5TYLWUN4T _ _ _ factSFCX6AMXENJF («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factBYGS4O6W75BY : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact6BQVQ44FRG7O : ¬(SigmaCompactSpace (spU7VM4GSLD26M)) :=
  propLogicAHF5TYLWUN4T _ _ _ factBYGS4O6W75BY («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factH7UQA6YRKVQ3 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spU7VM4GSLD26M)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factMT4LNVY7BDJQ («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factTR2I5LUNWDEK : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic6HVVHUFGWDES _ _ _ factJWS25PER4B6G («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factNJKGNMHN5QCX : TopologyByExample.HasIsolatedPoint (spU7VM4GSLD26M) :=
  propLogicJ4VH2HYOUXGF _ _ _ factTR2I5LUNWDEK («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factCEYPK3FI3VJU : ¬(TopologyByExample.HomogeneousSpace (spU7VM4GSLD26M)) :=
  have _h1388 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1389 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) := conditionDUDFAPHMCRIS
  propLogic3ER27UTIWHRY _ _ _ Shared00.fact7DCE5OJAYXNO factJVKE6TFF6JZC («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factTIEBBMUQ3RZP : ¬(TopologyByExample.BihomogeneousSpace (spU7VM4GSLD26M)) :=
  propLogicHSOW4744KAQM _ _ factCEYPK3FI3VJU (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spU7VM4GSLD26M)))
private theorem factUZ5XI3VUJP4C : SecondCountableTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKH3PD26I725J factA3NIYJQFF5WV («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact75GGCPA4TQKM : SecondCountableTopology (spU7VM4GSLD26M) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factLYEEXVTCGFNW factUZ5XI3VUJP4C («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factBW35J7NAAIOS : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.MetricFan) :=
  propLogic5WFBFOOQH3TN _ _ factEHWMIKPMBQIR (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.MetricFan)))
private theorem fact5HM6NSBNQOLX : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogicEORSNBC7IGRK _ _ _ factBW35J7NAAIOS («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factBSLLDBDNUC5W : ¬(TopologyByExample.OpenOrbitsSpace (spU7VM4GSLD26M)) :=
  propLogicAHF5TYLWUN4T _ _ _ fact5HM6NSBNQOLX («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factTIDW222ZWZYX : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spU7VM4GSLD26M)) :=
  propLogicNDFIW4KYMVYV _ _ _ fact75GGCPA4TQKM factBSLLDBDNUC5W (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (spU7VM4GSLD26M)))
private theorem factKNZ3F6ZPGECO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spU7VM4GSLD26M)) :=
  propLogicHSOW4744KAQM _ _ factTIEBBMUQ3RZP (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spU7VM4GSLD26M)))
private theorem factCO2QYDC5GDPB : ¬(TopologyByExample.RigidSpace (spU7VM4GSLD26M)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared00.fact35ERTFUR3A7U («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBTVNPLK42Z6M : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1411 : (((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      let Y : Type _ := TopologyByExample.MetricFan
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace TopologyByExample.MetricFan) ∨ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)))
    have h1410 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder := propLogicFWGDZMGCRJBD (CompactSpace TopologyByExample.MetricFan) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) Shared00.factZCGJ5KHQKX53 factEYQBMIAPYJ3H Shared00.factBA33FGCTH5EN factDAFX44QMVXGW h1411
    exact h1410
private theorem factUS6A7PVOA7TT : ¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFSHKKMEXCSFQ : ∃ o : LinearOrder (spU7VM4GSLD26M), @OrderTopology (spU7VM4GSLD26M) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1414 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) ∨ (∃ o : LinearOrder (spU7VM4GSLD26M), @OrderTopology (spU7VM4GSLD26M) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) ∨ (∃ o : LinearOrder (spU7VM4GSLD26M), @OrderTopology (spU7VM4GSLD26M) _ o.toPreorder)))
    have h1409 : ∃ o : LinearOrder (spU7VM4GSLD26M), @OrderTopology (spU7VM4GSLD26M) _ o.toPreorder := propLogicJWH4TIG4ILL7 (CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) (∃ o : LinearOrder (spU7VM4GSLD26M), @OrderTopology (spU7VM4GSLD26M) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared00.factMJN5IHBHX6WV factBTVNPLK42Z6M Shared00.factORBRTPO755C3 factUS6A7PVOA7TT h1414
    exact h1409
private theorem factVX2QTQW2K7RU : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factI6J5PHW6NQ4D factV75MTIAEMTVK («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factIOTSVXYALDXU : TopologyByExample.EmbeddableInRealLine (spU7VM4GSLD26M) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.fact3HSLZOPX4KLE factVX2QTQW2K7RU («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factFFAITO5WAATK : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact37ECF7CLB6QH factYERTJNEIJGB4 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factTTVDA4IDJ6ZU : TopologyByExample.DimAtMostOneSpace (spU7VM4GSLD26M) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factOL5GHQGFV5EW factFFAITO5WAATK («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factSCQ3Y2OPRPTW : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFQWOGDOBUFFM factNHGWKSTLIPPG («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factU64736LQVFCK : TopologyByExample.FiniteDimensionalSpace (spU7VM4GSLD26M) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factSER6WPROXDCR factSCQ3Y2OPRPTW («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factDHBH6JQAIVS2 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factIVZVLOMIR6MT factI7SISAFIDX6O («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factOOZP6GHDY6UU : TopologyByExample.CountableDimensionalSpace (spU7VM4GSLD26M) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEHKAO3LN3XCQ factDHBH6JQAIVS2 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factVENXPSMR6QPJ : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factODQBWEYKKRH5 factTPZJPXF2GM35 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact7E6DXCBKP2KL : TopologyByExample.WeaklyInfiniteDimensionalSpace (spU7VM4GSLD26M) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factJ25XQY3ORFHA factVENXPSMR6QPJ («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factFXQ4IH4PS3FT : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factBBYOC3E5WOK3 factXPC5LIWDRTCY («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factDKG47ZOXH3U3 : TopologicalSpace.IsCompletelyMetrizableSpace (spU7VM4GSLD26M) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEBUKQLY4W6LC factFXQ4IH4PS3FT («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
private theorem factCZSEFMUQL2WF : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factS3AVZIU5ZFIB factEOYQG2JCZF6E («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.MetricFan)))
private theorem factUAZFCZ6LU5BA : TopologicalSpace.SeparableSpace (spU7VM4GSLD26M) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factYCIQSXHZHR55 factCZSEFMUQL2WF («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))
-- 1110000000000000000000000000000: product(circle, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (PreconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((Circle) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.RigidRealPower)), @OrderTopology ((Circle) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.RigidRealPower)))) := ⟨factGSYTQPN2CSKF, fact5MJ47I2HADHE, factWXTQVRQEWAMM, factCQYXA5H4B7CI, factDLAX7HYV4HHA, factD73BQ6OE3VXN, factKRHOYWLERJY6, factCSMJZFRSB2LQ, factISEMBO7MPWH5, factXVLQ2K33GTM6, factDPPUW3BWFKDI, factYKMPHTEGVMIF, factRXELJO2Y6D3R, factV43KXFZMIFBB, factOY4O6QYHSHBQ, factULPJH2ZDQPVJ, factK5LSORJAJSGL, fact55EIETIHWN2Y, factEP6YDLN7MCYG, factHVRSFMQ4SOV2, factNOE55KOX5S5V, fact4LGN42K5JH7A, fact2TDLWDIGSNSP, factMAQHXOKA4MF4, factU5QEEPETP7TF, factORQUZQ6IKTPR, fact4U6TGRZBUO4A, factNNG3NG7W7TMP, factO7C2B2ZJGGYL, factLN4NIO6OKRAA, factAH6X3T4ZWWFQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((Circle) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (7 : Nat).testBit i.val) :=
  Core.mk_realises 7 (dec_true factGSYTQPN2CSKF) (dec_true fact5MJ47I2HADHE) (dec_true factWXTQVRQEWAMM) (dec_false factCQYXA5H4B7CI) (dec_false factDLAX7HYV4HHA) (dec_false factD73BQ6OE3VXN) (dec_false factKRHOYWLERJY6) (dec_false factCSMJZFRSB2LQ) (dec_false factISEMBO7MPWH5) (dec_false factXVLQ2K33GTM6) (dec_false factDPPUW3BWFKDI) (dec_false factYKMPHTEGVMIF) (dec_false factRXELJO2Y6D3R) (dec_false factV43KXFZMIFBB) (dec_false factOY4O6QYHSHBQ) (dec_false factULPJH2ZDQPVJ) (dec_false factK5LSORJAJSGL) (dec_false fact55EIETIHWN2Y) (dec_false factEP6YDLN7MCYG) (dec_false factHVRSFMQ4SOV2) (dec_false factNOE55KOX5S5V) (dec_false fact4LGN42K5JH7A) (dec_false fact2TDLWDIGSNSP) (dec_false factMAQHXOKA4MF4) (dec_false factU5QEEPETP7TF) (dec_false factORQUZQ6IKTPR) (dec_false fact4U6TGRZBUO4A) (dec_false factNNG3NG7W7TMP) (dec_false factO7C2B2ZJGGYL) (dec_false factLN4NIO6OKRAA) (dec_false factAH6X3T4ZWWFQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact7H5A4UYYLLRK, fact3HVLXDJYKZWC⟩, realises4⟩
-- 0000000000001000000100000000000: sum(circle, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((Circle) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.RSWSpace)))) := ⟨factWAMLIWIXCQNX, fact3T2XCMKS7QQA, factEB54H7OYSLDM, factFHJTIY3JACEO, factOZV4JGYEQUN4, factWF2MVS3VP65T, factTQYVEEI54PXZ, factG674I7QTVIJ7, factVFEFKPF2MURO, factMBJGBVCMPIIQ, fact7O2WYISYISNV, factG4VGCBCX5IGJ, factCPXY7PBB6IHN, fact7U2CIU3XXYH2, factKD5TJ4OR3EZP, factCYJVHMCQSPHU, factT2LLEJ7KYBNA, factZJEC7ZEO2MMH, factNGAYKAOG3BVF, factKA36EBMLBS6L, fact4Y5JFLRQ64J6, factIROHQPKCNYQN, factYIKBYZ24SSUB, factWPI4A47RP2XA, factJOJ7J4FJUU4O, factQGJWG4CQX5LT, fact7LOEOZ6ULWCC, fact5GDPLS76QS6B, factWNFXB5HCDQIX, factVZENZT42ZFOJ, fact5TDH24CB5SUV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((Circle) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false factWAMLIWIXCQNX) (dec_false fact3T2XCMKS7QQA) (dec_false factEB54H7OYSLDM) (dec_false factFHJTIY3JACEO) (dec_false factOZV4JGYEQUN4) (dec_false factWF2MVS3VP65T) (dec_false factTQYVEEI54PXZ) (dec_false factG674I7QTVIJ7) (dec_false factVFEFKPF2MURO) (dec_false factMBJGBVCMPIIQ) (dec_false fact7O2WYISYISNV) (dec_false factG4VGCBCX5IGJ) (dec_true factCPXY7PBB6IHN) (dec_false fact7U2CIU3XXYH2) (dec_false factKD5TJ4OR3EZP) (dec_false factCYJVHMCQSPHU) (dec_false factT2LLEJ7KYBNA) (dec_false factZJEC7ZEO2MMH) (dec_false factNGAYKAOG3BVF) (dec_true factKA36EBMLBS6L) (dec_false fact4Y5JFLRQ64J6) (dec_false factIROHQPKCNYQN) (dec_false factYIKBYZ24SSUB) (dec_false factWPI4A47RP2XA) (dec_false factJOJ7J4FJUU4O) (dec_false factQGJWG4CQX5LT) (dec_false fact7LOEOZ6ULWCC) (dec_false fact5GDPLS76QS6B) (dec_false factWNFXB5HCDQIX) (dec_false factVZENZT42ZFOJ) (dec_false fact5TDH24CB5SUV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨factE5I7URFTS63Y, fact36LLMYMNO3YM⟩, realises27⟩
-- 0000011100011000000100000000000: rsw-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(PreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RSWSpace)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallyDisconnectedSpace TopologyByExample.RSWSpace) ∧ (TotallySeparatedSpace TopologyByExample.RSWSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RSWSpace)) ∧ (¬(DiscreteTopology TopologyByExample.RSWSpace)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace) ∧ (¬(ContractibleSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RSWSpace)) ∧ (¬(CompactSpace TopologyByExample.RSWSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(SigmaCompactSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RSWSpace, @OrderTopology TopologyByExample.RSWSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace)) := ⟨fact53MEYLMN6XTW, factVIBS2U2KKCDD, factWT6K5JUDLEWV, factJ5XW5X6OX3GG, factL4AWRRICNKXN, Shared00.factHXPMKIAFROSB, Shared00.factC4AZTVB7FEHL, Shared00.factDVT4JGD4JG4I, Shared00.factURSOLJ46GCGQ, factUA4N2MFD6W57, fact7LBO37N5TUTZ, Shared00.factOYROVNSW64S3, Shared00.factFOTLYE3KENGR, factK2LSQQHE6OPG, factSO3H5233VUT6, Shared00.factBLQNIO7V25WD, Shared00.factP7SN3OIRVANH, Shared00.factJ3RD2MZJFX3K, Shared00.factHBDBRXWWHHCG, Shared00.fact47UK34ZFU3HM, factAWG577S4D4T3, factBOC3REXRVYM4, factKLBZSTVQH7FG, factSYBJ4HCY4SSO, Shared00.factVVKQ4V77LHBC, factOUDOBJQ4UKJQ, factZFH4MPA2PTDU, Shared00.fact2FIUR2SU7JSB, Shared00.factNZKI5HY4CGPF, Shared00.factM6J66YFFA5PK, Shared00.factXXBER7L7FV5J⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (TopologyByExample.RSWSpace) = (fun i ↦ (530656 : Nat).testBit i.val) :=
  Core.mk_realises 530656 (dec_false fact53MEYLMN6XTW) (dec_false factVIBS2U2KKCDD) (dec_false factWT6K5JUDLEWV) (dec_false factJ5XW5X6OX3GG) (dec_false factL4AWRRICNKXN) (dec_true Shared00.factHXPMKIAFROSB) (dec_true Shared00.factC4AZTVB7FEHL) (dec_true Shared00.factDVT4JGD4JG4I) (dec_false Shared00.factURSOLJ46GCGQ) (dec_false factUA4N2MFD6W57) (dec_false fact7LBO37N5TUTZ) (dec_true Shared00.factOYROVNSW64S3) (dec_true Shared00.factFOTLYE3KENGR) (dec_false factK2LSQQHE6OPG) (dec_false factSO3H5233VUT6) (dec_false Shared00.factBLQNIO7V25WD) (dec_false Shared00.factP7SN3OIRVANH) (dec_false Shared00.factJ3RD2MZJFX3K) (dec_false Shared00.factHBDBRXWWHHCG) (dec_true Shared00.fact47UK34ZFU3HM) (dec_false factAWG577S4D4T3) (dec_false factBOC3REXRVYM4) (dec_false factKLBZSTVQH7FG) (dec_false factSYBJ4HCY4SSO) (dec_false Shared00.factVVKQ4V77LHBC) (dec_false factOUDOBJQ4UKJQ) (dec_false factZFH4MPA2PTDU) (dec_false Shared00.fact2FIUR2SU7JSB) (dec_false Shared00.factNZKI5HY4CGPF) (dec_false Shared00.factM6J66YFFA5PK) (dec_false Shared00.factXXBER7L7FV5J)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RSWSpace), inferInstance, ⟨Shared00.factIMR7GZXSBMUH, Shared00.factKKQ7LAOY4JZI⟩, realises28⟩
-- 1110000000000001110011100000111: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallyDisconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TotallySeparatedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ZeroDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (LocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (SigmaCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := ⟨factTFDWUWKYC2IF, factVLPAK6BAPRSU, fact4M4XZE7ESEYR, fact5RKKKJHFJMGX, factMRKQJZGEVTAS, factZ7UKP5J6C62I, factABR6DZ6TZXSB, factQU5OW2U4D66M, factQTW6WU2L7DCX, factJ55KULZNP5Q6, fact62WJA2LFVZFB, factLKLLJJJSKS7T, factHU7E6UCW7QX4, factC5PLLKP6UVWB, factE3CHKBTIUWY6, factLVLBALH3SVLA, factKE45BRK2RDVH, factTU2LNF37VLMT, fact4RJAZ3VTPI74, factG6FTTCJGCBCK, factVO23UFJMPULX, factXTNP7W7HY7WL, factN6FQFOTC5W5C, factEU57CLE27V4M, factILQEAFXLX3F7, fact5XRCRCFW6LPF, factSONZHHMXQ5T6, factIDIYT3MT3A3B, factLUI5K5PNQT7O, fact4PLPE3EF6A2O, factYRSGZW5IA5XM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  Core.mk_realises 1886617607 (dec_true factTFDWUWKYC2IF) (dec_true factVLPAK6BAPRSU) (dec_true fact4M4XZE7ESEYR) (dec_false fact5RKKKJHFJMGX) (dec_false factMRKQJZGEVTAS) (dec_false factZ7UKP5J6C62I) (dec_false factABR6DZ6TZXSB) (dec_false factQU5OW2U4D66M) (dec_false factQTW6WU2L7DCX) (dec_false factJ55KULZNP5Q6) (dec_false fact62WJA2LFVZFB) (dec_false factLKLLJJJSKS7T) (dec_false factHU7E6UCW7QX4) (dec_false factC5PLLKP6UVWB) (dec_false factE3CHKBTIUWY6) (dec_true factLVLBALH3SVLA) (dec_true factKE45BRK2RDVH) (dec_true factTU2LNF37VLMT) (dec_false fact4RJAZ3VTPI74) (dec_false factG6FTTCJGCBCK) (dec_true factVO23UFJMPULX) (dec_true factXTNP7W7HY7WL) (dec_true factN6FQFOTC5W5C) (dec_false factEU57CLE27V4M) (dec_false factILQEAFXLX3F7) (dec_false fact5XRCRCFW6LPF) (dec_false factSONZHHMXQ5T6) (dec_false factIDIYT3MT3A3B) (dec_true factLUI5K5PNQT7O) (dec_true fact4PLPE3EF6A2O) (dec_true factYRSGZW5IA5XM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886617607 : Nat).testBit i.val) :=
  ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, ⟨fact5ZGE2ZVR7SP5, fact4CGXCNGJT26C⟩, realises94⟩
-- 0000000000001000010000000001111: product(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(PreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.MetricFan)), @OrderTopology ((Circle) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) := ⟨factMWAJECVWQRUS, factR64L2SJKKWAG, factP5VOBYBP3YEG, factO36VD4QNGSTG, factF26JPRN4LWXX, factIUGMLERJCOP3, factX3L6WRH5N32M, factFXEHZ66OCOV5, factUOQ4QPLJFYU3, fact524ELFVJKRVL, factW4KWTR6AUION, fact53HYBXY6YTUL, factO4FLCNFKLACC, fact6U476ZOS2GRD, factO5CCBQ77V2GB, factSIDC2D5UIDGB, factZDENRKZBYSRL, factMQNZYYQTBMKE, factERGH2Q6JD6GS, fact5E2S2Q4UDFBQ, factDEE3GGYWF4OI, fact5R4CF4EQ4DWB, fact2EBN3O3EYWSU, factE2QADNDQ2YS6, factNMYMIMHLFZA6, factSMILVHMAOIR7, factPJG2RFMI57LF, factPQG33ALMRMN4, factIHDNJCNQCCAH, factR7G2GUFPKRMC, factH6FYNBJIN2DO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((Circle) × (TopologyByExample.MetricFan)) = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  Core.mk_realises 2013401088 (dec_false factMWAJECVWQRUS) (dec_false factR64L2SJKKWAG) (dec_false factP5VOBYBP3YEG) (dec_false factO36VD4QNGSTG) (dec_false factF26JPRN4LWXX) (dec_false factIUGMLERJCOP3) (dec_false factX3L6WRH5N32M) (dec_false factFXEHZ66OCOV5) (dec_false factUOQ4QPLJFYU3) (dec_false fact524ELFVJKRVL) (dec_false factW4KWTR6AUION) (dec_false fact53HYBXY6YTUL) (dec_true factO4FLCNFKLACC) (dec_false fact6U476ZOS2GRD) (dec_false factO5CCBQ77V2GB) (dec_false factSIDC2D5UIDGB) (dec_false factZDENRKZBYSRL) (dec_true factMQNZYYQTBMKE) (dec_false factERGH2Q6JD6GS) (dec_false fact5E2S2Q4UDFBQ) (dec_false factDEE3GGYWF4OI) (dec_false fact5R4CF4EQ4DWB) (dec_false fact2EBN3O3EYWSU) (dec_false factE2QADNDQ2YS6) (dec_false factNMYMIMHLFZA6) (dec_false factSMILVHMAOIR7) (dec_false factPJG2RFMI57LF) (dec_true factPQG33ALMRMN4) (dec_true factIHDNJCNQCCAH) (dec_true factR7G2GUFPKRMC) (dec_true factH6FYNBJIN2DO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.MetricFan)), inferInstance, ⟨factFSN4GIMG6S7G, factKIZ6MPPSKZ26⟩, realises108⟩
-- 1100000000001011110000000001111: warsaw-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (PreconnectedSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle) ∧ (¬(LocallyConnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallySeparatedSpace TopologyByExample.WarsawCircle)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle)) ∧ (¬(DiscreteTopology TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle) ∧ (¬(ContractibleSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle) ∧ (CompactSpace TopologyByExample.WarsawCircle) ∧ (LocallyCompactSpace TopologyByExample.WarsawCircle) ∧ (SigmaCompactSpace TopologyByExample.WarsawCircle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle)) ∧ (¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle) := ⟨factSWHPNOLJUO7E, factURPVAAIPVYSX, factWTWTFZBQYAJ5, factXAF47AFJN3R4, factILIRS7GRMIZZ, factOCNGKZLOGZR2, factUXHQLNDBAYCS, factR2JK4ARANG36, fact2XTZDQQIQ2A3, factL6XWXCO32MEV, factJDTZL6VSOXHD, factKBLA5A5TI36D, factGBAJ4ANUTV7S, factZSLIHLRR7CCA, factVFBOURKP4OE7, fact7E4CECTIEM7S, factY5DXXH7TVTU4, factESLB7KCQEKB4, factKHKTBZ4C4MKY, factRWYLQ73MV4VK, factHHA4INNNDHT6, factAT7UEQOZTY7C, factG7SVB6RC3KO3, factUDQ5LH5NOIP7, factCBI3WMYLNLZL, factJNFXW7E63WV7, factKO2AA7HWWQAL, factAHRURINJSRL7, factJFTVWHM6MAZS, factEZB5I7WZOWTO, factU55H2QUK3RBQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (TopologyByExample.WarsawCircle) = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  Core.mk_realises 2013515779 (dec_true factSWHPNOLJUO7E) (dec_true factURPVAAIPVYSX) (dec_false factWTWTFZBQYAJ5) (dec_false factXAF47AFJN3R4) (dec_false factILIRS7GRMIZZ) (dec_false factOCNGKZLOGZR2) (dec_false factUXHQLNDBAYCS) (dec_false factR2JK4ARANG36) (dec_false fact2XTZDQQIQ2A3) (dec_false factL6XWXCO32MEV) (dec_false factJDTZL6VSOXHD) (dec_false factKBLA5A5TI36D) (dec_true factGBAJ4ANUTV7S) (dec_false factZSLIHLRR7CCA) (dec_true factVFBOURKP4OE7) (dec_true fact7E4CECTIEM7S) (dec_true factY5DXXH7TVTU4) (dec_true factESLB7KCQEKB4) (dec_false factKHKTBZ4C4MKY) (dec_false factRWYLQ73MV4VK) (dec_false factHHA4INNNDHT6) (dec_false factAT7UEQOZTY7C) (dec_false factG7SVB6RC3KO3) (dec_false factUDQ5LH5NOIP7) (dec_false factCBI3WMYLNLZL) (dec_false factJNFXW7E63WV7) (dec_false factKO2AA7HWWQAL) (dec_true factAHRURINJSRL7) (dec_true factJFTVWHM6MAZS) (dec_true factEZB5I7WZOWTO) (dec_true factU55H2QUK3RBQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.WarsawCircle), inferInstance, ⟨factNSUN6RKUZR5L, factZY5O7HTUPRWH⟩, realises123⟩
-- 0000000000001000000100000001111: sum(circle, discrete-rational-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)), @OrderTopology ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension))) := ⟨factLWJ6GGRMNSXX, fact2TBKQHCSKCHN, factM5PJPRQOKPP7, factYHZVG77S6VLP, factNKC5XQZHRJGM, factCCDWQPOGEZA4, factM7OHJ6H6MAEI, factRAUJHCYITZCF, factZPH57A4JSDAO, factHO4OYOTASKBU, factZ32EBG6UBPHS, factKM64IG6XPCLN, factGQ3LL7BKFMWX, factDMHMNRZOILWD, factDCJMOKFDYKZZ, fact2ZAK6IQSEIEF, factC3LTUIRYYO27, fact6JGHJGJURYPG, factXFPZPPSPZ32L, fact4QO2WSJU37XQ, factQHGOCSIEHXSS, factGEQIQQ3X4DIM, factYEN6AFU23MKW, factGME2FWXSKKNQ, factVVQNMQ3Z4FTT, factZEVWUBYHEIAQ, fact5SUNKSSTPC2S, factCZ6L44X2F2AR, fact2TJPKGTWLBID, factG6AV7BWAHHUB, fact2YREIFO2F4OH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)) = (fun i ↦ (2013794304 : Nat).testBit i.val) :=
  Core.mk_realises 2013794304 (dec_false factLWJ6GGRMNSXX) (dec_false fact2TBKQHCSKCHN) (dec_false factM5PJPRQOKPP7) (dec_false factYHZVG77S6VLP) (dec_false factNKC5XQZHRJGM) (dec_false factCCDWQPOGEZA4) (dec_false factM7OHJ6H6MAEI) (dec_false factRAUJHCYITZCF) (dec_false factZPH57A4JSDAO) (dec_false factHO4OYOTASKBU) (dec_false factZ32EBG6UBPHS) (dec_false factKM64IG6XPCLN) (dec_true factGQ3LL7BKFMWX) (dec_false factDMHMNRZOILWD) (dec_false factDCJMOKFDYKZZ) (dec_false fact2ZAK6IQSEIEF) (dec_false factC3LTUIRYYO27) (dec_false fact6JGHJGJURYPG) (dec_false factXFPZPPSPZ32L) (dec_true fact4QO2WSJU37XQ) (dec_false factQHGOCSIEHXSS) (dec_false factGEQIQQ3X4DIM) (dec_false factYEN6AFU23MKW) (dec_false factGME2FWXSKKNQ) (dec_false factVVQNMQ3Z4FTT) (dec_false factZEVWUBYHEIAQ) (dec_false fact5SUNKSSTPC2S) (dec_true factCZ6L44X2F2AR) (dec_true fact2TJPKGTWLBID) (dec_true factG6AV7BWAHHUB) (dec_true fact2YREIFO2F4OH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013794304 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.DiscreteRationalExtension)), inferInstance, ⟨factQDLGLP3R2NMS, factBYT2GKOSZL7R⟩, realises128⟩
-- 0000000000001000010100000001111: sum(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((Circle) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) := ⟨fact35APYIE5YCON, factA3RIQ5XRAOH3, factNVNPFIC77H5K, factJRDVSEHHXG3T, factZ2LTTXBHS2Y3, factXL6SZ3YHHM6E, factJRF2XN2MBJZI, factKD54ZLGPPLXD, factPOFTZOA4IHQG, factJM7EM4SLNKW6, factUML44ENBK3GI, factKWFYCATPI7GI, factG2I63GQP7K3K, factXX6M7IGPZM45, factWD2Z5TTMVTL5, fact7WJ2OZAE2JF6, factWBRL4VIJAVCY, factTOGLTHBB52E4, factUQPUPVKYHFNW, factWFHRCJJFY46N, factFNEFXLLEDWB5, factJPZDTYEYMAIQ, factCA7ICWV7BAHH, factWML3Z7KPXXUD, factMQKSYRJZQOXQ, factQO4WPQ2ETNCN, factHYQHCTBDVTBT, factLSSRL5T4SYIT, factLJOQE7HXPMDM, factVUK4FBEJZL7P, factE4DUGCDRLNBG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((Circle) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  Core.mk_realises 2013925376 (dec_false fact35APYIE5YCON) (dec_false factA3RIQ5XRAOH3) (dec_false factNVNPFIC77H5K) (dec_false factJRDVSEHHXG3T) (dec_false factZ2LTTXBHS2Y3) (dec_false factXL6SZ3YHHM6E) (dec_false factJRF2XN2MBJZI) (dec_false factKD54ZLGPPLXD) (dec_false factPOFTZOA4IHQG) (dec_false factJM7EM4SLNKW6) (dec_false factUML44ENBK3GI) (dec_false factKWFYCATPI7GI) (dec_true factG2I63GQP7K3K) (dec_false factXX6M7IGPZM45) (dec_false factWD2Z5TTMVTL5) (dec_false fact7WJ2OZAE2JF6) (dec_false factWBRL4VIJAVCY) (dec_true factTOGLTHBB52E4) (dec_false factUQPUPVKYHFNW) (dec_true factWFHRCJJFY46N) (dec_false factFNEFXLLEDWB5) (dec_false factJPZDTYEYMAIQ) (dec_false factCA7ICWV7BAHH) (dec_false factWML3Z7KPXXUD) (dec_false factMQKSYRJZQOXQ) (dec_false factQO4WPQ2ETNCN) (dec_false factHYQHCTBDVTBT) (dec_true factLSSRL5T4SYIT) (dec_true factLJOQE7HXPMDM) (dec_true factVUK4FBEJZL7P) (dec_true factE4DUGCDRLNBG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨factWAXTC5KDEWVL, factVHKLICQJHX4Z⟩, realises133⟩
-- 0000000000001000000000100001111: sum(circle, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → ℕ)), @OrderTopology ((Circle) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → ℕ))) := ⟨fact4PE5HGQ2HHGX, factOBJPFJSFX5YN, fact7DUWLYHSQ55D, factWLF6E3J5JQ4W, factDJZ3N7DYDZUW, factETHFXZLBYMBM, factOL5Q2OS35KGX, factX57RUZTUHDCH, factAY45XKEBSL6D, factEXK4MACJKYGA, factXVGUY3K4XYH7, factF6VEESMNTINS, fact6D47RCX6OKBK, factTTTQ4P7LFONK, factOWFLCJ2EDHNE, factQKTBCOXLS65D, factTJFRGCSYZ3FW, factRBFD3SGRW4UL, factV257H5GSLCIM, factIQ7HKK7XIC33, factQYDGY5TXQPF6, factQ223MKHXKCNW, factQS42XUQZQSJ7, factNAEBPTQD2O2C, fact6RJV33ODUXOY, fact3ITFTTJSWHCZ, factHLTQAZNVKWNN, fact3AQM76C2HIXM, factONJMM74OLYND, factXDPHC75WS2WB, factHUI543GUCT66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((Circle) ⊕ (ℕ → ℕ)) = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  Core.mk_realises 2017464320 (dec_false fact4PE5HGQ2HHGX) (dec_false factOBJPFJSFX5YN) (dec_false fact7DUWLYHSQ55D) (dec_false factWLF6E3J5JQ4W) (dec_false factDJZ3N7DYDZUW) (dec_false factETHFXZLBYMBM) (dec_false factOL5Q2OS35KGX) (dec_false factX57RUZTUHDCH) (dec_false factAY45XKEBSL6D) (dec_false factEXK4MACJKYGA) (dec_false factXVGUY3K4XYH7) (dec_false factF6VEESMNTINS) (dec_true fact6D47RCX6OKBK) (dec_false factTTTQ4P7LFONK) (dec_false factOWFLCJ2EDHNE) (dec_false factQKTBCOXLS65D) (dec_false factTJFRGCSYZ3FW) (dec_false factRBFD3SGRW4UL) (dec_false factV257H5GSLCIM) (dec_false factIQ7HKK7XIC33) (dec_false factQYDGY5TXQPF6) (dec_false factQ223MKHXKCNW) (dec_true factQS42XUQZQSJ7) (dec_false factNAEBPTQD2O2C) (dec_false fact6RJV33ODUXOY) (dec_false fact3ITFTTJSWHCZ) (dec_false factHLTQAZNVKWNN) (dec_true fact3AQM76C2HIXM) (dec_true factONJMM74OLYND) (dec_true factXDPHC75WS2WB) (dec_true factHUI543GUCT66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017464320 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact3JBBOMG6VRGE, factDAA2OFBRC46O⟩, realises142⟩
-- 0000000000001000000100100001111: sum(sum(circle, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨factZTNOP557UGLD, fact27GMTDCFBTOM, factAEQBGS3WDSDP, factFDLEW2E745RV, factAAIY6OLT6EBD, fact7NUECCBXQO67, factUJJP3WNEU4TH, factTLCF6YH225S7, factTMZVQVD34D2S, factNZBINRL5A34L, fact2KS7UIF3RCMI, factD2LSPJBYBZLB, factVNDAOP7HGV62, factQB7PGMKWTOIA, factCKOAGSN77HQX, factMRZKB7YBC7L2, fact4PZBIIMBJALD, factSBHAARPG4GES, factQV7UHHVNNHC2, factCAXAZAFB4BHR, factV4XHTBGGTQQD, factSAAQY5JWLYNT, factDCVSE3MEUIBL, fact6LM5NSVDMTFJ, factZQJ4FA6YYI7M, factDZTSOYBYBJRI, fact2CMHNCVKVT5M, factIEQMMA4BAANJ, factR2AXTXB4QAFE, factAAOGAUXYFWYF, fact7HUBH3XPXFGW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow (((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  Core.mk_realises 2017988608 (dec_false factZTNOP557UGLD) (dec_false fact27GMTDCFBTOM) (dec_false factAEQBGS3WDSDP) (dec_false factFDLEW2E745RV) (dec_false factAAIY6OLT6EBD) (dec_false fact7NUECCBXQO67) (dec_false factUJJP3WNEU4TH) (dec_false factTLCF6YH225S7) (dec_false factTMZVQVD34D2S) (dec_false factNZBINRL5A34L) (dec_false fact2KS7UIF3RCMI) (dec_false factD2LSPJBYBZLB) (dec_true factVNDAOP7HGV62) (dec_false factQB7PGMKWTOIA) (dec_false factCKOAGSN77HQX) (dec_false factMRZKB7YBC7L2) (dec_false fact4PZBIIMBJALD) (dec_false factSBHAARPG4GES) (dec_false factQV7UHHVNNHC2) (dec_true factCAXAZAFB4BHR) (dec_false factV4XHTBGGTQQD) (dec_false factSAAQY5JWLYNT) (dec_true factDCVSE3MEUIBL) (dec_false fact6LM5NSVDMTFJ) (dec_false factZQJ4FA6YYI7M) (dec_false factDZTSOYBYBJRI) (dec_false fact2CMHNCVKVT5M) (dec_true factIEQMMA4BAANJ) (dec_true factR2AXTXB4QAFE) (dec_true factAAOGAUXYFWYF) (dec_true fact7HUBH3XPXFGW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017988608 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨factQ7GBRADGWUFB, factRGR3MOJKVJCJ⟩, realises145⟩
-- 0010000000001001110100100001111: sum(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(PreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool))) := ⟨factKHPLMFRUV7GC, factJQUKH2JSI5DE, factAFWOMQYNZXYB, factYGWZDQNN6VMG, fact2W3WLD7HA26V, fact5CP5V6VAPIJK, factM62QEG4CRHL5, factSWNEEFKR632B, factRXI2LWVPG3DB, factEQ36UVZOLR3M, fact6KAREE55EOXB, factN665KNJKY7RP, factAING3DBG62LL, fact6JJCD4P4VCJM, fact6XE2SST5Y6NH, factNAPIL634W5VU, factZE4QJVVSCA27, fact2BQAB6WGP6HO, factABTIDDBUFWR2, factUALFNVXJCQWG, fact77KKZ4LQTMEN, factPV4KSCHYBL4Z, factN77XIR62G6UA, factTUJ4ZLRHZDKP, factGLEA3D77MS3F, factOUL45AEOMJI2, factVA7J2DR6KJN6, factVAUDVIUQ77YW, fact2KKOAOGCHEG7, factL6UI5HRAXDZ4, factIVHCTS3BJE46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow ((Circle) ⊕ (Bool)) = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  Core.mk_realises 2018217988 (dec_false factKHPLMFRUV7GC) (dec_false factJQUKH2JSI5DE) (dec_true factAFWOMQYNZXYB) (dec_false factYGWZDQNN6VMG) (dec_false fact2W3WLD7HA26V) (dec_false fact5CP5V6VAPIJK) (dec_false factM62QEG4CRHL5) (dec_false factSWNEEFKR632B) (dec_false factRXI2LWVPG3DB) (dec_false factEQ36UVZOLR3M) (dec_false fact6KAREE55EOXB) (dec_false factN665KNJKY7RP) (dec_true factAING3DBG62LL) (dec_false fact6JJCD4P4VCJM) (dec_false fact6XE2SST5Y6NH) (dec_true factNAPIL634W5VU) (dec_true factZE4QJVVSCA27) (dec_true fact2BQAB6WGP6HO) (dec_false factABTIDDBUFWR2) (dec_true factUALFNVXJCQWG) (dec_false fact77KKZ4LQTMEN) (dec_false factPV4KSCHYBL4Z) (dec_true factN77XIR62G6UA) (dec_false factTUJ4ZLRHZDKP) (dec_false factGLEA3D77MS3F) (dec_false factOUL45AEOMJI2) (dec_false factVA7J2DR6KJN6) (dec_true factVAUDVIUQ77YW) (dec_true fact2KKOAOGCHEG7) (dec_true factL6UI5HRAXDZ4) (dec_true factIVHCTS3BJE46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (Bool)), inferInstance, ⟨factKX2EJF7W2BCJ, factUARV7IIOV5DX⟩, realises149⟩
-- 0010000000001001110011110001111: product(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (¬(PreconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool)))) ∧ (LocallyConnectedSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool)))) ∧ (¬(DiscreteTopology ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool))) ∧ (¬(ContractibleSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool)))) ∧ (CompactSpace ((Circle) × (Bool))) ∧ (LocallyCompactSpace ((Circle) × (Bool))) ∧ (SigmaCompactSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool))) := ⟨factLTVOD2OA6LHT, factGIFKQQGMWZ3D, factYXOPPE7SYX7P, fact5TV5UO2J32Q7, factGOIBAESZRVJH, factNRF4QQ7KPPM7, factFPROVNUZPMYZ, factIL4FZGTO7A2L, factSMJK5B5WPXO6, factFYDHF7DPBJ4K, fact46QEI7UUB266, factTIRQPY2B6S2S, fact64F6XNV4SVVM, factXVIISNEERWKF, factXQT7MLNZV32P, factPTODSXTNHBVR, fact24WX2NSQKBXR, factHWFLIZ2AYDGW, factXE52O3NXYUML, factNHLJW56M35IX, factET4MFOKB3FQE, factVWGZJDXF5ENO, factQXEDK4VNA5AG, factQAVR7Q2G6I4G, factXK22VLUA7PN6, factTVQJZ6CV2TER, factIJYBPA3I6DPQ, factIFFS6F4S3EYA, factRYISA4YSODEF, factZR4IE5MX4SNP, factV42O27U575XT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((Circle) × (Bool)) = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  Core.mk_realises 2029228036 (dec_false factLTVOD2OA6LHT) (dec_false factGIFKQQGMWZ3D) (dec_true factYXOPPE7SYX7P) (dec_false fact5TV5UO2J32Q7) (dec_false factGOIBAESZRVJH) (dec_false factNRF4QQ7KPPM7) (dec_false factFPROVNUZPMYZ) (dec_false factIL4FZGTO7A2L) (dec_false factSMJK5B5WPXO6) (dec_false factFYDHF7DPBJ4K) (dec_false fact46QEI7UUB266) (dec_false factTIRQPY2B6S2S) (dec_true fact64F6XNV4SVVM) (dec_false factXVIISNEERWKF) (dec_false factXQT7MLNZV32P) (dec_true factPTODSXTNHBVR) (dec_true fact24WX2NSQKBXR) (dec_true factHWFLIZ2AYDGW) (dec_false factXE52O3NXYUML) (dec_false factNHLJW56M35IX) (dec_true factET4MFOKB3FQE) (dec_true factVWGZJDXF5ENO) (dec_true factQXEDK4VNA5AG) (dec_true factQAVR7Q2G6I4G) (dec_false factXK22VLUA7PN6) (dec_false factTVQJZ6CV2TER) (dec_false factIJYBPA3I6DPQ) (dec_true factIFFS6F4S3EYA) (dec_true factRYISA4YSODEF) (dec_true factZR4IE5MX4SNP) (dec_true factV42O27U575XT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  ⟨((Circle) × (Bool)), inferInstance, ⟨factIV3B7XUDRGGV, fact447MG4YRFXAT⟩, realises152⟩
-- 0000011111011000010100000111111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(PreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyConnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallyDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallySeparatedSpace TopologyByExample.MetricFan) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) ∧ (¬(DiscreteTopology TopologyByExample.MetricFan)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan) ∧ (¬(ContractibleSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (SigmaCompactSpace TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan)) ∧ (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan) := ⟨factJSGWVU66YKFZ, factLVEUDNE4OYWN, fact3VFYBVM7UFV2, factCFF4QGZ5WHV2, factZZLYEEKEHGHM, factMT3BYO5IL56M, factNOND76Q2SXA5, factNZFWN4TMFBSG, fact5FDTUECUPDFY, factOZFMTKGZF4FC, fact7WSWFO65MDNI, factUZ5L2TDFLH4P, factMUO7PTUAENDV, factW4Y5IBGJBSES, factEIAAW5CQI56B, factDAFX44QMVXGW, factTVLOJC6BEBBY, fact7WPSLWB3CGTB, factUCKLWCRCGM3D, factJWS25PER4B6G, factGHJAOI7FFXDB, factVSY4X56CA533, factXO6SQ4SOUYQC, factERJM6XWJAMVB, factAGONW4SMB4EJ, factEYQBMIAPYJ3H, factV75MTIAEMTVK, factYERTJNEIJGB4, factNHGWKSTLIPPG, factI7SISAFIDX6O, factTPZJPXF2GM35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  Core.mk_realises 2114591712 (dec_false factJSGWVU66YKFZ) (dec_false factLVEUDNE4OYWN) (dec_false fact3VFYBVM7UFV2) (dec_false factCFF4QGZ5WHV2) (dec_false factZZLYEEKEHGHM) (dec_true factMT3BYO5IL56M) (dec_true factNOND76Q2SXA5) (dec_true factNZFWN4TMFBSG) (dec_true fact5FDTUECUPDFY) (dec_true factOZFMTKGZF4FC) (dec_false fact7WSWFO65MDNI) (dec_true factUZ5L2TDFLH4P) (dec_true factMUO7PTUAENDV) (dec_false factW4Y5IBGJBSES) (dec_false factEIAAW5CQI56B) (dec_false factDAFX44QMVXGW) (dec_false factTVLOJC6BEBBY) (dec_true fact7WPSLWB3CGTB) (dec_false factUCKLWCRCGM3D) (dec_true factJWS25PER4B6G) (dec_false factGHJAOI7FFXDB) (dec_false factVSY4X56CA533) (dec_false factXO6SQ4SOUYQC) (dec_false factERJM6XWJAMVB) (dec_false factAGONW4SMB4EJ) (dec_true factEYQBMIAPYJ3H) (dec_true factV75MTIAEMTVK) (dec_true factYERTJNEIJGB4) (dec_true factNHGWKSTLIPPG) (dec_true factI7SISAFIDX6O) (dec_true factTPZJPXF2GM35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, ⟨factXPC5LIWDRTCY, factEOYQG2JCZF6E⟩, realises168⟩
-- 0000000000001000010100000111111: sum(real-line, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (¬(PreconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℝ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.MetricFan))) := ⟨factBJPFUWUX7SV4, factSCGTC7A4QD4Y, fact5LBBUNSWUWSJ, factSBFYHDSF646Y, factTCQ7M3DY7FRL, factOC6IKCNO43XC, factUFCIDSXYIVNZ, factZUDZO4OSU6A3, fact4JZIPTXD2ZHK, factQZMMH262YKOZ, factTST7YKFOMMJ2, factGI7K55OYKJ6T, fact6L43TWODYGMY, factOIGB7QHWP5TC, factZLFOXAB75T46, factRM5H44IM7CSX, fact5IEYD6U7SHMK, factZSMWT5BQOB3W, fact3O5SCMAR22PP, factIVQ2JKTN57ZT, fact54LH474BXFF4, factOXVNZ7S4EXLT, factBM55VIMUDC55, factBVWZVVVUW4UH, factQFP3L7WZNTPB, factFI7SS4VQNYAD, factC37R4UN3QBJH, factITXUONTAHR4O, factUIWIILFE74BH, factGE5NWJYLRXBO, fact3G4MOUPZFVOT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((ℝ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114588672 : Nat).testBit i.val) :=
  Core.mk_realises 2114588672 (dec_false factBJPFUWUX7SV4) (dec_false factSCGTC7A4QD4Y) (dec_false fact5LBBUNSWUWSJ) (dec_false factSBFYHDSF646Y) (dec_false factTCQ7M3DY7FRL) (dec_false factOC6IKCNO43XC) (dec_false factUFCIDSXYIVNZ) (dec_false factZUDZO4OSU6A3) (dec_false fact4JZIPTXD2ZHK) (dec_false factQZMMH262YKOZ) (dec_false factTST7YKFOMMJ2) (dec_false factGI7K55OYKJ6T) (dec_true fact6L43TWODYGMY) (dec_false factOIGB7QHWP5TC) (dec_false factZLFOXAB75T46) (dec_false factRM5H44IM7CSX) (dec_false fact5IEYD6U7SHMK) (dec_true factZSMWT5BQOB3W) (dec_false fact3O5SCMAR22PP) (dec_true factIVQ2JKTN57ZT) (dec_false fact54LH474BXFF4) (dec_false factOXVNZ7S4EXLT) (dec_false factBM55VIMUDC55) (dec_false factBVWZVVVUW4UH) (dec_false factQFP3L7WZNTPB) (dec_true factFI7SS4VQNYAD) (dec_true factC37R4UN3QBJH) (dec_true factITXUONTAHR4O) (dec_true factUIWIILFE74BH) (dec_true factGE5NWJYLRXBO) (dec_true fact3G4MOUPZFVOT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114588672 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨factU7CWIMEYLXSJ, fact2BLAOX2NJEQ5⟩, realises217⟩
-- 0000000000001000010000000111111: sum(real-line, product(metric-fan, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness219 : (¬(PreconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))), @OrderTopology ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool)))) := ⟨factSZF4COMG7G3L, factMLTC5RZ6ZCAS, factMT5LZBYUODM4, fact7NEHQIZIZKKB, factCXDXRVAX576Y, factJQUKLGOABHUP, factMI74QY2N65ZR, factA2HKHPC5ZRZW, fact6AQCWAJJSWLZ, factF2CUQVNZMMXR, factZNQK43CBRPMF, factH4247PVD2VYD, fact7MXJOP4F6DLH, factO6OVRR3EJWU6, factWLU7XGMR73RT, factH5VIKJYGY6ME, factA5G7Y3Y7RRS7, factIM5CMUIMKUIQ, factQDYNJGJE2URS, fact7SU5CQDBUCMU, factHSQH5PH25R3N, fact7QFAFAYRZAEV, factOPNHJ2PZHI3U, factCZPSVIO2WO5W, factVC6YJGVHEQGM, fact67Y6JE5BDMZ5, factPKM3DOBQF7M4, factSWDCBPRMMZPO, factNDXURSJSV2FV, fact4D5MNYZIMH24, factKLU5THEZCEOQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises219 : Core.studyRow ((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))) = (fun i ↦ (2114064384 : Nat).testBit i.val) :=
  Core.mk_realises 2114064384 (dec_false factSZF4COMG7G3L) (dec_false factMLTC5RZ6ZCAS) (dec_false factMT5LZBYUODM4) (dec_false fact7NEHQIZIZKKB) (dec_false factCXDXRVAX576Y) (dec_false factJQUKLGOABHUP) (dec_false factMI74QY2N65ZR) (dec_false factA2HKHPC5ZRZW) (dec_false fact6AQCWAJJSWLZ) (dec_false factF2CUQVNZMMXR) (dec_false factZNQK43CBRPMF) (dec_false factH4247PVD2VYD) (dec_true fact7MXJOP4F6DLH) (dec_false factO6OVRR3EJWU6) (dec_false factWLU7XGMR73RT) (dec_false factH5VIKJYGY6ME) (dec_false factA5G7Y3Y7RRS7) (dec_true factIM5CMUIMKUIQ) (dec_false factQDYNJGJE2URS) (dec_false fact7SU5CQDBUCMU) (dec_false factHSQH5PH25R3N) (dec_false fact7QFAFAYRZAEV) (dec_false factOPNHJ2PZHI3U) (dec_false factCZPSVIO2WO5W) (dec_false factVC6YJGVHEQGM) (dec_true fact67Y6JE5BDMZ5) (dec_true factPKM3DOBQF7M4) (dec_true factSWDCBPRMMZPO) (dec_true factNDXURSJSV2FV) (dec_true fact4D5MNYZIMH24) (dec_true factKLU5THEZCEOQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114064384 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((TopologyByExample.MetricFan) × (ℕ → Bool))), inferInstance, ⟨factZUDTGXKFTZH3, factZFZMNAZNP6Q3⟩, realises219⟩
-- 0000000000001000000100000111111: sum(real-line, sum(baire-space, metric-fan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(LocallyCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(SigmaCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))), @OrderTopology ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan)))) := ⟨factN7AVQNB6ORPG, fact7A3JTJLJ4ICT, fact7N3EISV65AQH, factQUUN7KKBJ4XH, factQGI4U2UZEWC3, factX3CXONYLOHST, factVLMQC2J43XY6, factQGMZ6ZF67YDR, factV5ZEKU4YK2SB, fact5NOIVRJ7FEA6, factODFZCJOGEMCQ, factHCFMGUUQT4Z4, fact5OM4Z5VPS5E6, factLQL6WBF7D7OB, factMXZRLQW3467L, factDW2UEIX5QHWB, factROMVQGILCN3M, fact6BQVQ44FRG7O, factH7UQA6YRKVQ3, factNJKGNMHN5QCX, factCEYPK3FI3VJU, factTIEBBMUQ3RZP, factTIDW222ZWZYX, factKNZ3F6ZPGECO, factCO2QYDC5GDPB, factFSHKKMEXCSFQ, factIOTSVXYALDXU, factTTVDA4IDJ6ZU, factU64736LQVFCK, factOOZP6GHDY6UU, fact7E6DXCBKP2KL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow ((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))) = (fun i ↦ (2114457600 : Nat).testBit i.val) :=
  Core.mk_realises 2114457600 (dec_false factN7AVQNB6ORPG) (dec_false fact7A3JTJLJ4ICT) (dec_false fact7N3EISV65AQH) (dec_false factQUUN7KKBJ4XH) (dec_false factQGI4U2UZEWC3) (dec_false factX3CXONYLOHST) (dec_false factVLMQC2J43XY6) (dec_false factQGMZ6ZF67YDR) (dec_false factV5ZEKU4YK2SB) (dec_false fact5NOIVRJ7FEA6) (dec_false factODFZCJOGEMCQ) (dec_false factHCFMGUUQT4Z4) (dec_true fact5OM4Z5VPS5E6) (dec_false factLQL6WBF7D7OB) (dec_false factMXZRLQW3467L) (dec_false factDW2UEIX5QHWB) (dec_false factROMVQGILCN3M) (dec_false fact6BQVQ44FRG7O) (dec_false factH7UQA6YRKVQ3) (dec_true factNJKGNMHN5QCX) (dec_false factCEYPK3FI3VJU) (dec_false factTIEBBMUQ3RZP) (dec_false factTIDW222ZWZYX) (dec_false factKNZ3F6ZPGECO) (dec_false factCO2QYDC5GDPB) (dec_true factFSHKKMEXCSFQ) (dec_true factIOTSVXYALDXU) (dec_true factTTVDA4IDJ6ZU) (dec_true factU64736LQVFCK) (dec_true factOOZP6GHDY6UU) (dec_true fact7E6DXCBKP2KL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114457600 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → ℕ) ⊕ (TopologyByExample.MetricFan))), inferInstance, ⟨factDKG47ZOXH3U3, factUAZFCZ6LU5BA⟩, realises223⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
