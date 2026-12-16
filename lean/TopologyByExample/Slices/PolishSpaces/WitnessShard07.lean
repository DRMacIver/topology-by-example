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
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedRealRayProperties
public import TopologyByExample.Spaces.ClosedRealRaySums
public import TopologyByExample.Spaces.ClosureComplementClosure
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.Earring
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWOrderedRegions
import TopologyByExample.Theorems.CWPunctures
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CombBroomArcs
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.Consolidated.AffineRotations
import TopologyByExample.Theorems.Consolidated.CantorOrbit
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import TopologyByExample.Theorems.Consolidated.FreeBoolean
import TopologyByExample.Theorems.Consolidated.FreeGroups
import TopologyByExample.Theorems.Consolidated.HomogeneousED
import TopologyByExample.Theorems.Consolidated.OcaTrivial
import TopologyByExample.Theorems.Consolidated.OkunevProduct
import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
import TopologyByExample.Theorems.Consolidated.SobolewskiContinuum
import TopologyByExample.Theorems.Consolidated.TbeOp0172
import TopologyByExample.Theorems.Consolidated.TbeOp0221
import TopologyByExample.Theorems.Consolidated.TbeOp0322
import TopologyByExample.Theorems.Consolidated.TbeOp0838
import TopologyByExample.Theorems.Consolidated.TbeOp0932
import TopologyByExample.Theorems.Consolidated.TbeOp1003
import TopologyByExample.Theorems.Consolidated.TbeOp3236
import TopologyByExample.Theorems.Consolidated.TbeOp3311
import TopologyByExample.Theorems.Consolidated.TbeOp4000
import TopologyByExample.Theorems.Consolidated.TbeOp4204
import TopologyByExample.Theorems.Consolidated.TreeLike
import TopologyByExample.Theorems.Consolidated.TreeLikePart02
import TopologyByExample.Theorems.Consolidated.WijsmanBaire
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CutMore
import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.EarringArcs
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomotopyMoreCross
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
import TopologyByExample.Theorems.LowerSetTopology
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
import TopologyByExample.Theorems.PairVectors
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationQuotientProduct
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
private noncomputable abbrev spIJT7K3TOWDDG := (TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev spUWPEEUEUHNZQ := (Unit) ⊕ (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp4SAVSFTLZMF3 := (ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))
private noncomputable abbrev sp2OUDVRARNS5B := (ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))
private noncomputable abbrev spEETOXCK73BSL := (ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))
private noncomputable abbrev spROBJVJRRFLPH := unitInterval ⊕ unitInterval
private noncomputable abbrev spBK4OOCJU74GY := (ℝ) ⊕ ((ℕ → Bool) × (ℕ))
private theorem factBQNDML3J4S5F : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
private theorem factYHIAP5M4IVUB : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factBQNDML3J4S5F (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factOKYNGM6VRT2T : PreconnectedSpace (spIJT7K3TOWDDG) :=
  propLogicNA4FZDH3CX7X _ _ _ factYHIAP5M4IVUB Shared00.factZCGSKWEGSZHV (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factICIP6GQJUVIF : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.injectivelyPathConnectedSpace
private theorem factJNUKRADF7BD2 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ factICIP6GQJUVIF (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factJFYVK7MF2FWO : TopologyByExample.PathPreconnectedSpace (spIJT7K3TOWDDG) :=
  propLogicNA4FZDH3CX7X _ _ _ factJNUKRADF7BD2 Shared00.factYYUS5R4W7LF3 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factMMYQGR4I3M47 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYKFHGELXRAAE : Nonempty TopologyByExample.ClosedInfiniteBroom := by
  have h10 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  exact h10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionN6JMIH2HO5XB : Nonempty TopologyByExample.RigidRealPower := by
  have h12 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h12
private theorem fact6DMY6BRMCOBR : ¬(LocallyConnectedSpace (spIJT7K3TOWDDG)) :=
  have _h11 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h13 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factMMYQGR4I3M47 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4V65XDUSHKHJ : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
private theorem factYSNLRLS5BYJW : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogicBTI3WTX5LYSO _ _ fact4V65XDUSHKHJ (fun _ ↦ «conditional_rule.subsingleton-implies-rigid» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factDDFJW5H3UPHC : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogicYBXLQPAK6EFF _ _ _ factICIP6GQJUVIF factYSNLRLS5BYJW (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factWL7GRP2OQ6FL : ¬(TopologyByExample.BiconnectedSpace (spIJT7K3TOWDDG)) :=
  have _h20 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h21 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicNACS6WE5I6RT _ _ _ factDDFJW5H3UPHC («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3JNPH6WJSBIB : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogicBTI3WTX5LYSO _ _ factDDFJW5H3UPHC (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factPIMBOBCNTRIY : ¬(TopologyByExample.HasDispersionPoint (spIJT7K3TOWDDG)) :=
  propLogicNACS6WE5I6RT _ _ _ fact3JNPH6WJSBIB («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact323QJ2DC547O : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogicCEAWPNL42FWE _ _ _ factJNUKRADF7BD2 factYSNLRLS5BYJW (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factWBPP3OF773YD : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spIJT7K3TOWDDG)) :=
  have _h30 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h31 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ fact323QJ2DC547O («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factZVDO34I4QVV5 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogicHSOW4744KAQM _ _ factMMYQGR4I3M47 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact32SUBVMPEV37 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic35ABAMOZBBM3 _ _ _ factYHIAP5M4IVUB factZVDO34I4QVV5 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factAAUE2F6V7L3M : ¬(TotallyDisconnectedSpace (spIJT7K3TOWDDG)) :=
  have _h38 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h39 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ fact32SUBVMPEV37 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factH22CAYFCZAOK : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogicBTI3WTX5LYSO _ _ fact32SUBVMPEV37 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factDBCPI737ULFD : ¬(TotallySeparatedSpace (spIJT7K3TOWDDG)) :=
  have _h44 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h45 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factH22CAYFCZAOK («conditional_rule.product-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factP5EZMDUTON6N : ContractibleSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
private theorem factXVYEEX6POHTG : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ClosedInfiniteBroom) :=
  propLogic2ONNXVYZFURY _ _ factP5EZMDUTON6N (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factKJMWZ7PFFGWL : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_homogeneous
private theorem factPEZKQBJORAM5 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogicHXGCY2TARWSJ _ _ _ factXVYEEX6POHTG factKJMWZ7PFFGWL (fun h1 _ ↦ «conditional_rule.weakly-contractible-zero-dimensional-implies-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)) (h1 := h1))
private theorem factFECAYUDI5YMW : ¬(ZeroDimensionalSpace (spIJT7K3TOWDDG)) :=
  have _h52 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h53 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factPEZKQBJORAM5 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factTQ3ICHIH6N63 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogicZZGHTQPGM6GV _ _ _ factICIP6GQJUVIF factYSNLRLS5BYJW (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factLWH2OFR5C5RX : ¬(TopologyByExample.ScatteredSpace (spIJT7K3TOWDDG)) :=
  have _h58 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h59 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factTQ3ICHIH6N63 («conditional_rule.product-scattered» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factIWPWE5VE3KPC : ¬(DiscreteTopology (spIJT7K3TOWDDG)) :=
  have _h62 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFMFBO3QBI4TO _ _ factZVDO34I4QVV5 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factUV2HJTIPXWEO : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogicHSOW4744KAQM _ _ fact323QJ2DC547O (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact7LAJ2IDLZ6WF : ¬(TopologyByExample.PunctiformSpace (spIJT7K3TOWDDG)) :=
  have _h67 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h68 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicNACS6WE5I6RT _ _ _ factUV2HJTIPXWEO («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factTVO6V3KCEUTD : ¬(TopologyByExample.HasCountableDispersionSet (spIJT7K3TOWDDG)) :=
  have _h71 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h72 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factMZSPRTTZQJQL («conditional_rule.product-has-countable-dispersion-set-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factIDOJWVROREJ2 : ContractibleSpace (spIJT7K3TOWDDG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factP5EZMDUTON6N Shared00.factM5VMMXL7MMAE («conditional_rule.product-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factN2ENT52D6JPE : ¬(TopologyByExample.FixedPointProperty (spIJT7K3TOWDDG)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factYEV5Q5F4WQII («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factOMTBSH6CWQ5R : ¬(CompactSpace (spIJT7K3TOWDDG)) :=
  have _h79 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h80 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDV54MVCRK2QE («conditional_rule.product-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factEFAJTBFTXMCW : ¬(LocallyCompactSpace (spIJT7K3TOWDDG)) :=
  have _h83 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h84 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factOVEFNQJPGESP («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factGVSKFBNO5OFZ : ¬(SigmaCompactSpace (spIJT7K3TOWDDG)) :=
  have _h87 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h88 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJM52IIQFXWEG («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factZDOZIKVGMN5K : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
private theorem factXX7CIGDSJ5NI : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ factZDOZIKVGMN5K (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact2ZIIFYJVDB2G : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) :=
  have _h94 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  propLogic27A7SAUGIGCQ _ _ factXX7CIGDSJ5NI (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factT3XPS7BOIRXH : ¬(TopologyByExample.NowhereLocallyCompactSpace (spIJT7K3TOWDDG)) :=
  propLogicJZ4QQWTL2QRT _ _ _ fact2ZIIFYJVDB2G Shared00.factOFFJMPK4Z3FG («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factAVRAQXS2WEOV : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
private theorem factLXTU4YO4MKLM : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ factAVRAQXS2WEOV (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factWZGNVIWTAIWZ : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factLXTU4YO4MKLM (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factLQPFYJF63EQU : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factYHIAP5M4IVUB factWZGNVIWTAIWZ factYSNLRLS5BYJW (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact4CTMOPQ63QXR : ¬(TopologyByExample.HasIsolatedPoint (spIJT7K3TOWDDG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factLQPFYJF63EQU («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4JW7RI4XWYE3 : ¬(WeaklyLocallyCompactSpace (spIJT7K3TOWDDG)) :=
  have _h107 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h108 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEMFMCKBJEJV4 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factEKCZGJSGSN75 : ¬(TopologyByExample.HomogeneousSpace (spIJT7K3TOWDDG)) :=
  propLogicNBUBIG26CRZ5 _ _ _ fact4JW7RI4XWYE3 factT3XPS7BOIRXH (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (spIJT7K3TOWDDG)) (h2 := h2))
private theorem factZVTDIXHYBV4E : ¬(TopologyByExample.BihomogeneousSpace (spIJT7K3TOWDDG)) :=
  propLogicHSOW4744KAQM _ _ factEKCZGJSGSN75 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spIJT7K3TOWDDG)))
private theorem factH2JAPDY4TALI : TopologyByExample.EuclideanEmbeddable TopologyByExample.ClosedInfiniteBroom := TopologyByExample.EuclideanEmbeddable.planar
private theorem fact2YWOTNH4JLQV : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ factH2JAPDY4TALI (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factPKEEUEEH2MRS : SecondCountableTopology (spIJT7K3TOWDDG) :=
  propLogicNA4FZDH3CX7X _ _ _ fact2YWOTNH4JLQV Shared00.fact6QZCIW6IW26G (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factRL4I6OP25DEC : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogicNA4FZDH3CX7X _ _ _ factAVRAQXS2WEOV factXX7CIGDSJ5NI (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factTZDMAKCWI3V5 : TopologicalSpace.IsCompletelyMetrizableSpace (spIJT7K3TOWDDG) :=
  propLogicNA4FZDH3CX7X _ _ _ factRL4I6OP25DEC Shared00.factPGLCGSRQYCOH (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factTWABIJZGLPI3 : BaireSpace (spIJT7K3TOWDDG) :=
  propLogicOVQ5B3QYRHE2 _ _ factTZDMAKCWI3V5 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (spIJT7K3TOWDDG)))
private theorem factXVEQSNDAPUCZ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spIJT7K3TOWDDG)) :=
  propLogicQOILV35227B2 _ _ _ _ _ factOKYNGM6VRT2T factPKEEUEEH2MRS factTWABIJZGLPI3 factEKCZGJSGSN75 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (spIJT7K3TOWDDG)))
private theorem factSJDMERJ6UES7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spIJT7K3TOWDDG)) :=
  propLogicHSOW4744KAQM _ _ factZVTDIXHYBV4E (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spIJT7K3TOWDDG)))
private theorem fact7PRMTO5M6VMF : ¬(TopologyByExample.RigidSpace (spIJT7K3TOWDDG)) :=
  have _h128 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h129 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicNACS6WE5I6RT _ _ _ fact4V65XDUSHKHJ («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQYLFUUHXDWVJ : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := by
  have h133 : (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) → (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedInfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
  have h132 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) factYHIAP5M4IVUB factMMYQGR4I3M47 h133
  exact h132
private theorem factN7WUNFU6BDQF : ¬(∃ o : LinearOrder (spIJT7K3TOWDDG), @OrderTopology (spIJT7K3TOWDDG) _ o.toPreorder) :=
  have _h134 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h135 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicUDR2UYFCEUGC _ _ _ _ _ factZDOZIKVGMN5K factQYLFUUHXDWVJ («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factTIS4ADJ6CXZG : ¬(TopologyByExample.EmbeddableInRealLine (spIJT7K3TOWDDG)) :=
  have _h138 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h139 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6XSIBGJM5SVG _ _ _ fact323QJ2DC547O Shared00.factANPGXAWWUOK6 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factBPPFDCPFGLRD : ¬(TopologyByExample.DimAtMostOneSpace (spIJT7K3TOWDDG)) :=
  have _h142 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h143 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factRKSCUJ3OCL6O («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factCLOYRZSNZCA3 : ¬(TopologyByExample.FiniteDimensionalSpace (spIJT7K3TOWDDG)) :=
  have _h146 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h147 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact5X32ZFH5WYPG («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7V6A6FZCPA4G : ¬(TopologyByExample.CountableDimensionalSpace (spIJT7K3TOWDDG)) :=
  have _h150 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h151 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factXWM4BUK3ZI7A («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factP4OUDDTMV4BG : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spIJT7K3TOWDDG)) :=
  have _h154 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h155 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factJBC4LEDDAR6J («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factCDF5NOTVWOQ4 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ fact2YWOTNH4JLQV (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factIM64PANC7ARY : TopologicalSpace.SeparableSpace (spIJT7K3TOWDDG) :=
  propLogicNA4FZDH3CX7X _ _ _ factCDF5NOTVWOQ4 Shared00.factE4OOPVUDXAUW (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factHYZID72ZYBQ6 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogicYIQJGPURAYZR _ _ _ _ Shared00.factPGLCGSRQYCOH Shared00.factE4OOPVUDXAUW Shared00.factMZSPRTTZQJQL (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem factXMHQHSSGPHVT : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factMZSPRTTZQJQL (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem factRUSFUSBQG3JA : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factMZSPRTTZQJQL (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
private theorem fact5QZ7VGTVUR24 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogicBTI3WTX5LYSO _ _ factRUSFUSBQG3JA (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
private theorem factPFB66DDDDP4O : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower ∧ TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower :=
  propLogicILAKSUV5ZV37 _ _ _ Shared00.factE4OOPVUDXAUW Shared00.factPGLCGSRQYCOH (fun _ _ ↦ «conditional_rule.conditions-imply-polish» (X := (TopologyByExample.RigidRealPower)))
private theorem factNAN6YP4ZWESJ : ¬(TopologyByExample.UltranormalSpace TopologyByExample.RigidRealPower) :=
  propLogicHSOW4744KAQM _ _ Shared00.factJBC4LEDDAR6J (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
private theorem factCUG2FUSD5RM5 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic35ABAMOZBBM3 _ _ _ factPFB66DDDDP4O factNAN6YP4ZWESJ (fun h1 _ ↦ «conditional_rule.polish-zero-dimensional-implies-ultranormal» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
private theorem factJS4GIGBTLERT : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.fact6QZCIW6IW26G Shared00.factJM52IIQFXWEG (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
private theorem fact7NNBO5TTJONK : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factE4OOPVUDXAUW (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
private theorem factUP7U6LZOFXEK : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogicHSOW4744KAQM _ _ Shared00.factJM52IIQFXWEG (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
private theorem factZUEFUIKFHLBH : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogicHXGCY2TARWSJ _ _ _ fact7NNBO5TTJONK factUP7U6LZOFXEK (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
private theorem factSSMAKOEKOYGT : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogicHSOW4744KAQM _ _ Shared00.factANPGXAWWUOK6 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
private theorem fact36XDJZLN3RLH : T1Space TopologyByExample.RigidRealPower :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.fact6B5O2OM5OXR7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidRealPower)))
private theorem factTLGFU7VMX2RD : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ Shared00.factZCGSKWEGSZHV fact36XDJZLN3RLH Shared00.factILX7OCY2X2AC (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem factUQW7ZXYKPYRW : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
private theorem factOPFJXDC53AYI : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogicPO62FX7M2V75 _ _ _ factUQW7ZXYKPYRW Shared00.factILX7OCY2X2AC (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem factQ64UVRFMDJOY : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogicHSOW4744KAQM _ _ factOPFJXDC53AYI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
private theorem factSNFCRPOWJQ6B : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidRealPower :=
  propLogicOVQ5B3QYRHE2 _ _ factUQW7ZXYKPYRW (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidRealPower)))
private theorem factB2QYYBTVTAZE : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic5BCOJZKOQKEX _ _ _ _ Shared00.factE4OOPVUDXAUW factSNFCRPOWJQ6B factUP7U6LZOFXEK (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidRealPower)))
private theorem factNXOSVPKSS3TW : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidRealPower :=
  propLogicZAO4KPUPURWI _ _ _ factUQW7ZXYKPYRW Shared00.factILX7OCY2X2AC (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)) (h2 := h2))
private theorem factCMV2C2C73JN3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower) :=
  propLogicPO62FX7M2V75 _ _ _ factNXOSVPKSS3TW Shared00.factILX7OCY2X2AC (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCFHCG4QWHKCL : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := by
  have h202 : (ContractibleSpace TopologyByExample.RigidRealPower) → (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) → (SigmaCompactSpace TopologyByExample.RigidRealPower) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidRealPower
    intro h1 h2
    let : ContractibleSpace TopologyByExample.RigidRealPower := h1
    first
    | exact («conditional_rule.contractible-linearly-orderable-implies-sigma-compact» (X := X) (h2 := h2) : SigmaCompactSpace TopologyByExample.RigidRealPower)
    | exact («conditional_rule.contractible-linearly-orderable-implies-sigma-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : SigmaCompactSpace TopologyByExample.RigidRealPower)
  have h201 : ¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) := propLogicZZGHTQPGM6GV (ContractibleSpace TopologyByExample.RigidRealPower) (∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder) (SigmaCompactSpace TopologyByExample.RigidRealPower) Shared00.factM5VMMXL7MMAE Shared00.factJM52IIQFXWEG h202
  exact h201
private theorem factKQX7WANOACE3 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogicHSOW4744KAQM _ _ Shared00.factMZSPRTTZQJQL (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OMHYXXV3FMG : Nonempty Unit := by
  have h206 : Nonempty Unit := inferInstance
  exact h206
private theorem factUJELY3I4DLYJ : ¬(PreconnectedSpace (spUWPEEUEUHNZQ)) :=
  have _h207 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h208 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factZ63J6LKFPKA3 : ¬(TopologyByExample.PathPreconnectedSpace (spUWPEEUEUHNZQ)) :=
  have _h211 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h212 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact33B6UA6XH4TX : LocallyConnectedSpace (spUWPEEUEUHNZQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZQSFFM3NNBZF Shared00.fact2JC6ZII3BEOU («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factQXZO5USCF7OF : ¬(TopologyByExample.BiconnectedSpace (spUWPEEUEUHNZQ)) :=
  propLogicHSOW4744KAQM _ _ factUJELY3I4DLYJ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spUWPEEUEUHNZQ)))
private theorem factK7IZ5ZVUOVZ4 : ¬(TopologyByExample.HasCountableDispersionSet (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMZSPRTTZQJQL («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factUS2KZPPH2VRJ : ¬(TopologyByExample.HasDispersionPoint (spUWPEEUEUHNZQ)) :=
  propLogicBTI3WTX5LYSO _ _ factK7IZ5ZVUOVZ4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spUWPEEUEUHNZQ)))
private theorem fact7DPLJYYPZ24W : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factANPGXAWWUOK6 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factMZSEIPED6R3C : ¬(TotallyDisconnectedSpace (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ factRUSFUSBQG3JA («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factMKZHT4OBPK53 : ¬(TotallySeparatedSpace (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ fact5QZ7VGTVUR24 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factGSXQG2662NMY : ¬(ZeroDimensionalSpace (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ factCUG2FUSD5RM5 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factAZUOIWZ6M6LC : ¬(TopologyByExample.ScatteredSpace (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ factJS4GIGBTLERT («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factFMOEX4DFPPI2 : ¬(DiscreteTopology (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ factZUEFUIKFHLBH («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7WAT6DIH6P7B : ¬(TopologyByExample.PunctiformSpace (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ factSSMAKOEKOYGT («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3RE6LMV576JH : ¬(ContractibleSpace (spUWPEEUEUHNZQ)) :=
  propLogicHSOW4744KAQM _ _ factZ63J6LKFPKA3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spUWPEEUEUHNZQ)))
private theorem factRPFMCMXX7A7U : ¬(TopologyByExample.FixedPointProperty (spUWPEEUEUHNZQ)) :=
  propLogicBTI3WTX5LYSO _ _ factUJELY3I4DLYJ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spUWPEEUEUHNZQ)))
private theorem fact4NAEPBZM6OD7 : ¬(CompactSpace (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDV54MVCRK2QE («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factB6VFPCUE3XZA : ¬(LocallyCompactSpace (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOVEFNQJPGESP («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factDFXSOK4CSTPO : ¬(SigmaCompactSpace (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJM52IIQFXWEG («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factPD7CNWP5YIFE : ¬(TopologyByExample.NowhereLocallyCompactSpace (spUWPEEUEUHNZQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factS5CIHGBI63UB («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factYWFFFKEVPLY4 : TopologyByExample.HasIsolatedPoint (spUWPEEUEUHNZQ) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.fact5DGSR5KVH76M («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factXADWT2GUID4E : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
private theorem factG36JZNA7RK5Y : TopologyByExample.PunctiformSpace Unit :=
  propLogicFAPPPUOKIOFK _ _ _ Shared00.factCQRCTFN4WQS2 factXADWT2GUID4E (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
private theorem fact6RO6MRN2JPXT : TotallyDisconnectedSpace Unit :=
  propLogicVXPYTCAQVOBL _ _ _ Shared00.factUWJ5QALIGAHT factG36JZNA7RK5Y (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionOJ7XZOZEMDYS : Nontrivial TopologyByExample.RigidRealPower := by
  have h256 : Nontrivial TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.nontrivial
  exact h256
private theorem factHDP5MJAEPEK4 : ¬(TopologyByExample.HomogeneousSpace (spUWPEEUEUHNZQ)) :=
  have _h255 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h257 : Nontrivial TopologyByExample.RigidRealPower := conditionOJ7XZOZEMDYS
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ fact6RO6MRN2JPXT Shared00.factZCGSKWEGSZHV («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factMZJGLR6BPBGG : ¬(TopologyByExample.BihomogeneousSpace (spUWPEEUEUHNZQ)) :=
  propLogicHSOW4744KAQM _ _ factHDP5MJAEPEK4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spUWPEEUEUHNZQ)))
private theorem fact25LOYVTJ2V3V : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spUWPEEUEUHNZQ)) :=
  have _h262 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h263 : Nontrivial TopologyByExample.RigidRealPower := conditionOJ7XZOZEMDYS
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ Shared00.factOJZBE3JPJAET Shared00.factE4OOPVUDXAUW fact6RO6MRN2JPXT Shared00.factZCGSKWEGSZHV factB2QYYBTVTAZE («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factGVEHEUKEHSAP : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spUWPEEUEUHNZQ)) :=
  propLogicHSOW4744KAQM _ _ factMZJGLR6BPBGG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spUWPEEUEUHNZQ)))
private theorem fact7S7UTUVVBINV : TopologyByExample.RigidSpace (spUWPEEUEUHNZQ) :=
  have _h268 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h269 : Nontrivial TopologyByExample.RigidRealPower := conditionOJ7XZOZEMDYS
  propLogicVQ3EHAWWT74D _ _ _ _ _ _ _ _ _ _ _ fact6RO6MRN2JPXT Shared00.factZCGSKWEGSZHV factXADWT2GUID4E factUQW7ZXYKPYRW («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCPIZ5MOYHZ45 : ¬(∃ o : LinearOrder (spUWPEEUEUHNZQ), @OrderTopology (spUWPEEUEUHNZQ) _ o.toPreorder) := by
  have h272 : (LocallyConnectedSpace (spUWPEEUEUHNZQ)) → (∃ o : LinearOrder (spUWPEEUEUHNZQ), @OrderTopology (spUWPEEUEUHNZQ) _ o.toPreorder) → (LocallyCompactSpace (spUWPEEUEUHNZQ)) := by
    clear * -
    let X : Type _ := spUWPEEUEUHNZQ
    intro h1 h2
    let : LocallyConnectedSpace (spUWPEEUEUHNZQ) := h1
    first
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace (spUWPEEUEUHNZQ))
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace (spUWPEEUEUHNZQ))
  have h271 : ¬(∃ o : LinearOrder (spUWPEEUEUHNZQ), @OrderTopology (spUWPEEUEUHNZQ) _ o.toPreorder) := propLogicNDFIW4KYMVYV (∃ o : LinearOrder (spUWPEEUEUHNZQ), @OrderTopology (spUWPEEUEUHNZQ) _ o.toPreorder) (LocallyCompactSpace (spUWPEEUEUHNZQ)) (LocallyConnectedSpace (spUWPEEUEUHNZQ)) fact33B6UA6XH4TX factB6VFPCUE3XZA h272
  exact h271
private theorem fact4WVC3EO7VU5K : ¬(TopologyByExample.EmbeddableInRealLine (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ factKQX7WANOACE3 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factLJUYQVAUNFPM : ¬(TopologyByExample.DimAtMostOneSpace (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factRKSCUJ3OCL6O («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factKXORACBCGNM4 : ¬(TopologyByExample.FiniteDimensionalSpace (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5X32ZFH5WYPG («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factLGVT6ZDNWJEZ : ¬(TopologyByExample.CountableDimensionalSpace (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factXWM4BUK3ZI7A («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factCUHYE2OFHUQF : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spUWPEEUEUHNZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJBC4LEDDAR6J («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7OGBNFPDENXB : TopologicalSpace.IsCompletelyMetrizableSpace (spUWPEEUEUHNZQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factCO53UPNO2S7E Shared00.factPGLCGSRQYCOH («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factH4F3LKYLQTQ3 : TopologicalSpace.SeparableSpace (spUWPEEUEUHNZQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOJZBE3JPJAET Shared00.factE4OOPVUDXAUW («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factR3LQWBY5QJFQ : PreconnectedSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.preconnectedSpace
private theorem factZEY3RQDR7ZHK : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
private theorem factRV2ZSS2S5ME7 : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
private theorem factDH3PRB6KSLPP : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
private theorem factJIPJG3ZFYCLA : TopologicalSpace.MetrizableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factDH3PRB6KSLPP (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact42KG7U267Q2Q : T2Space TopologyByExample.TopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factJIPJG3ZFYCLA (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factZBFIZ55SAULY : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem factRAT3FC6YEC2O : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogicPO62FX7M2V75 _ _ _ fact42KG7U267Q2Q factZBFIZ55SAULY (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factED6SCPHSRT6G : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve) :=
  propLogicBTI3WTX5LYSO _ _ factRAT3FC6YEC2O (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factDKZNLBDGRSNP : ¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factZBFIZ55SAULY (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factZUSR366BCJUX : ¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogicBTI3WTX5LYSO _ _ factDKZNLBDGRSNP (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factCNIF7R3RSAN6 : ¬(IndiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factZEY3RQDR7ZHK (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factYSROTHJ4ANVY : ¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic35ABAMOZBBM3 _ _ _ factR3LQWBY5QJFQ factCNIF7R3RSAN6 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factPLJW35JQXYXW : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve) :=
  propLogicYBXLQPAK6EFF _ _ _ factJIPJG3ZFYCLA factYSROTHJ4ANVY (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factRSJPLMWQO6NK : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
private theorem factKVX2AABZLDFV : ¬(DiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factRSJPLMWQO6NK (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factERCYQXIGD64D : ¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factZBFIZ55SAULY (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factHBTFUQMMRHBD : TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_hasCountableDispersionSet
private theorem factC2K7SGEJFOQF : ¬(ContractibleSpace TopologyByExample.TopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factZEY3RQDR7ZHK (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factUU43HJKWLZ7S : TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_fixedPointProperty
private theorem factT25UA5ERG4YO : ¬(CompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factRSJPLMWQO6NK (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factWV6FMQMUE5MJ : ¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factRSJPLMWQO6NK (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factCLIVOJT7Z2EM : SigmaCompactSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
private theorem fact4N2YLMARKPTL : BaireSpace TopologyByExample.TopologistsSineCurve :=
  propLogicOVQ5B3QYRHE2 _ _ factDH3PRB6KSLPP (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factY62PAPKPFZOB : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogicCOYDM4GSPZEB _ _ _ _ _ fact42KG7U267Q2Q fact4N2YLMARKPTL factCLIVOJT7Z2EM factUU43HJKWLZ7S (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factBTIL2KW7P25H : T1Space TopologyByExample.TopologistsSineCurve :=
  propLogicOVQ5B3QYRHE2 _ _ fact42KG7U267Q2Q (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factK4AZWTJ3KQCE : ¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_rigid
private theorem factRWGPUHK7D7PI : ¬(Subsingleton TopologyByExample.TopologistsSineCurve) :=
  propLogicBTI3WTX5LYSO _ _ factK4AZWTJ3KQCE (fun _ ↦ «conditional_rule.subsingleton-implies-rigid» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact3U37FIRSD2RQ : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factR3LQWBY5QJFQ factBTIL2KW7P25H factRWGPUHK7D7PI (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factBNK6HLWCEQT4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_homogeneous
private theorem factPUNRUX47VCQC : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factBNK6HLWCEQT4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact75JIIJYWLICI : TopologyByExample.EuclideanEmbeddable TopologyByExample.TopologistsSineCurve := TopologyByExample.EuclideanEmbeddable.planar
private theorem factM3GOOHPSEV2V : SecondCountableTopology TopologyByExample.TopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ fact75JIIJYWLICI (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factOZDQTGCJETKR : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.TopologistsSineCurve) :=
  propLogicCEAWPNL42FWE _ _ _ factR3LQWBY5QJFQ factBNK6HLWCEQT4 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact4767BMBKBPAQ : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogicNDFIW4KYMVYV _ _ _ factM3GOOHPSEV2V factOZDQTGCJETKR (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factCPY7JCA447QP : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factPUNRUX47VCQC (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7SOTWNNPUESK : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := by
  have h336 : (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.TopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.TopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.TopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
  have h335 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.TopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) factR3LQWBY5QJFQ factRV2ZSS2S5ME7 h336
  exact h335
private theorem factEZV32FOMFTZ6 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_embeddableInRealLine
private theorem factG42B6XMEEZRP : RegularSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factJIPJG3ZFYCLA (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factVMOODXBPXBCW : TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factCLIVOJT7Z2EM factG42B6XMEEZRP factBTIL2KW7P25H factHBTFUQMMRHBD (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factM4LL2G62E57O : TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ fact75JIIJYWLICI (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-finite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factZ4SCV7OJJ754 : TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogicOVQ5B3QYRHE2 _ _ fact75JIIJYWLICI (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-countable-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact5VC7VAS65GKD : ParacompactSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factJIPJG3ZFYCLA (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factA4HJPGP7SPGA : NormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogicNA4FZDH3CX7X _ _ _ fact5VC7VAS65GKD fact42KG7U267Q2Q (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factZUWFU7WDTDJK : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogicIRMZMUXRMMDI _ _ _ factA4HJPGP7SPGA factM4LL2G62E57O (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact4LWYPHZ4LI6S : TopologicalSpace.SeparableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factM3GOOHPSEV2V (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem factZNGIZA6GEUUJ : TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.pathPreconnectedSpace
private theorem factG6XY5FPKPTRD : PreconnectedSpace TopologyByExample.HawaiianEarring :=
  propLogicOVQ5B3QYRHE2 _ _ factZNGIZA6GEUUJ (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem factSOXTTVG4UXJY : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.locallyInjectivelyPathConnectedSpace
private theorem factPMCCONI25T76 : LocallyPathConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogic2ONNXVYZFURY _ _ factSOXTTVG4UXJY (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem factG6OALNJNQXKU : LocallyConnectedSpace TopologyByExample.HawaiianEarring :=
  propLogicOVQ5B3QYRHE2 _ _ factPMCCONI25T76 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem factADESUHHSJ2R4 : ¬(TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.HawaiianEarring)) := TopologyByExample.HomotopyMore.earring
private theorem factESKLQJP2TVIF : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogicHSOW4744KAQM _ _ factADESUHHSJ2R4 (fun _ ↦ «conditional_rule.biconnected-implies-semilocally-simply-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem factZFUDCTUKYJUJ : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring) :=
  propLogicBTI3WTX5LYSO _ _ factESKLQJP2TVIF (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem factTXZDWH5AV6ZD : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogicBTI3WTX5LYSO _ _ factADESUHHSJ2R4 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-semilocally-simply-connected» (X := (TopologyByExample.HawaiianEarring)))
private theorem factSPZE2QGND3TR : ¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring) :=
  propLogicHSOW4744KAQM _ _ factTXZDWH5AV6ZD (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact7FBP4PBOE5JK : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.HawaiianEarring) :=
  propLogicOVQ5B3QYRHE2 _ _ factZNGIZA6GEUUJ (fun _ ↦ «conditional_rule.path-connected-implies-open-path-components» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact6OEWSOR7SOJB : ¬(Finite TopologyByExample.HawaiianEarring) := TopologyByExample.HawaiianEarring.not_finite
private theorem factKCIMOFJW33P7 : TopologyByExample.HasCutPoint TopologyByExample.HawaiianEarring := TopologyByExample.CutMore.earring
private theorem factSY63XA4EDQXJ : ¬(TopologyByExample.TorontoSpace TopologyByExample.HawaiianEarring) :=
  propLogicW2PC5FZ3EFHB _ _ _ fact6OEWSOR7SOJB factKCIMOFJW33P7 (fun h1 _ ↦ «conditional_rule.infinite-toronto-implies-no-cut-point» (X := (TopologyByExample.HawaiianEarring)) (h1 := h1))
private theorem factOK4AYBFI23LM : ¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring) :=
  propLogic35ABAMOZBBM3 _ _ _ fact7FBP4PBOE5JK factSY63XA4EDQXJ (fun h1 _ ↦ «conditional_rule.open-path-components-totally-separated-implies-toronto» (X := (TopologyByExample.HawaiianEarring)) (h1 := h1))
private theorem factYBWAJ5ULXOMU : CompactSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.instCompactSpace
private theorem factH4YURL5ARW4L : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring := TopologyByExample.HawaiianEarring.metrizableSpace
private theorem factPAXDASH3PB2G : T2Space TopologyByExample.HawaiianEarring :=
  propLogic2ONNXVYZFURY _ _ factH4YURL5ARW4L (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HawaiianEarring)))
private theorem factOUJH2VLYZ7RI : ¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder) := TopologyByExample.CompactHausdorff.hawaiianEarring_not_linearlyOrderable
private theorem factTTQNIDTBMVUN : ¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring) :=
  propLogicKOVK2WMUSBS6 _ _ _ _ _ factYBWAJ5ULXOMU factPAXDASH3PB2G factH4YURL5ARW4L factOUJH2VLYZ7RI (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.HawaiianEarring)))
private theorem factOMU675V4FHQG : ¬(TopologyByExample.CWComplexSpace TopologyByExample.HawaiianEarring) := TopologyByExample.CWComplexes.hawaiianEarring_not_cw
private theorem factD642UOKG74A7 : ¬(DiscreteTopology TopologyByExample.HawaiianEarring) :=
  propLogicBTI3WTX5LYSO _ _ factOMU675V4FHQG (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact56D3LCIODK3V : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring) :=
  propLogicHXGCY2TARWSJ _ _ _ factSOXTTVG4UXJY factD642UOKG74A7 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.HawaiianEarring)))
private theorem factC3BHPBW2Z65Z : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring) :=
  propLogicHSOW4744KAQM _ _ factTXZDWH5AV6ZD (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.HawaiianEarring)))
private theorem factNY3S5Z6GF6T4 : TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring := TopologyByExample.PolishSpaces.hawaiianEarring_hasCountableDispersionSet
private theorem fact2X754HHF2CJR : ¬(ContractibleSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_contractible
private theorem factC2H2X2SESUM2 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_fixedPointProperty
private theorem factK7KNPJY4KPCM : RegularSpace TopologyByExample.HawaiianEarring :=
  propLogic2ONNXVYZFURY _ _ factH4YURL5ARW4L (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HawaiianEarring)))
private theorem factWFMFP26C264R : WeaklyLocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic2ONNXVYZFURY _ _ factYBWAJ5ULXOMU (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem factS3EOM3GL4IKV : LocallyCompactSpace TopologyByExample.HawaiianEarring :=
  propLogicNA4FZDH3CX7X _ _ _ factK7KNPJY4KPCM factWFMFP26C264R (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem factN5FCNVPLKHUR : SigmaCompactSpace TopologyByExample.HawaiianEarring :=
  propLogic2ONNXVYZFURY _ _ factYBWAJ5ULXOMU (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HawaiianEarring)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQ2ZQSDJH3BKG : Nonempty TopologyByExample.HawaiianEarring := by
  have h392 : Nonempty TopologyByExample.HawaiianEarring := inferInstance
  exact h392
private theorem fact75TX7G4AFBAD : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring) :=
  have _h393 : Nonempty TopologyByExample.HawaiianEarring := conditionQ2ZQSDJH3BKG
  propLogic27A7SAUGIGCQ _ _ factWFMFP26C264R (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.HawaiianEarring)))
private theorem factQ6QGWGGASJUE : T1Space TopologyByExample.HawaiianEarring :=
  propLogicOVQ5B3QYRHE2 _ _ factPAXDASH3PB2G (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HawaiianEarring)))
private theorem factUPOH56MN6BGG : ¬(Subsingleton TopologyByExample.HawaiianEarring) :=
  have _h399 : Nonempty TopologyByExample.HawaiianEarring := conditionQ2ZQSDJH3BKG
  propLogicBTI3WTX5LYSO _ _ fact2X754HHF2CJR (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.HawaiianEarring)))
private theorem factFLMDTYKE672N : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factG6XY5FPKPTRD factQ6QGWGGASJUE factUPOH56MN6BGG (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HawaiianEarring)))
private theorem factKX2ZSXAS7OYY : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_homogeneous
private theorem factOPXUXVWBXTN4 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogicHSOW4744KAQM _ _ factKX2ZSXAS7OYY (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem factU3266IBPNPZG : TopologyByExample.EuclideanEmbeddable TopologyByExample.HawaiianEarring := TopologyByExample.EuclideanEmbeddable.planar
private theorem fact7ZGNH4223CRW : SecondCountableTopology TopologyByExample.HawaiianEarring :=
  propLogic2ONNXVYZFURY _ _ factU3266IBPNPZG (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.HawaiianEarring)))
private theorem factDG74EHK55ZWC : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.HawaiianEarring) :=
  propLogicCEAWPNL42FWE _ _ _ factG6XY5FPKPTRD factKX2ZSXAS7OYY (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem factGYIJK3HTXOJV : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring) :=
  propLogicNDFIW4KYMVYV _ _ _ fact7ZGNH4223CRW factDG74EHK55ZWC (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.HawaiianEarring)))
private theorem factCCDS4IITHKNH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring) :=
  propLogicHSOW4744KAQM _ _ factOPXUXVWBXTN4 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HawaiianEarring)))
private theorem fact34VDY2YYUVSJ : ¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_rigid
private theorem factWTSVJBDV3S6U : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring) := TopologyByExample.PolishSpaces.hawaiianEarring_not_embeddableInRealLine
private theorem factOEMPTZ3FQN4E : TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factN5FCNVPLKHUR factK7KNPJY4KPCM factQ6QGWGGASJUE factNY3S5Z6GF6T4 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.HawaiianEarring)))
private theorem factWAQ54ACPE2EH : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogic2ONNXVYZFURY _ _ factU3266IBPNPZG (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-finite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem factIF4Q7TCWDUQL : TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogicOVQ5B3QYRHE2 _ _ factU3266IBPNPZG (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-countable-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem factKFWRFY3UJN52 : NormalSpace TopologyByExample.HawaiianEarring :=
  propLogicB6XQEAJICZUX _ _ _ factYBWAJ5ULXOMU factPAXDASH3PB2G (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.HawaiianEarring)))
private theorem factQGI5SJAAX7EF : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring :=
  propLogicIRMZMUXRMMDI _ _ _ factKFWRFY3UJN52 factWAQ54ACPE2EH (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HawaiianEarring)))
private theorem factAA7AS2TLCAQY : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HawaiianEarring :=
  propLogicNA4FZDH3CX7X _ _ _ factH4YURL5ARW4L factWFMFP26C264R (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HawaiianEarring)))
private theorem factGDGO5PXWBHW5 : TopologicalSpace.SeparableSpace TopologyByExample.HawaiianEarring :=
  propLogic2ONNXVYZFURY _ _ fact7ZGNH4223CRW (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HawaiianEarring)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h427 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h427
private theorem factDBY6PRG5QFYJ : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h428 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h429 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem factYO5K7OO6UYJN : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h432 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h433 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (Unit)))
private theorem factNCUUCPWFE5YB : LocallyConnectedSpace (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.fact7DCE5OJAYXNO Shared00.factZQSFFM3NNBZF («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (Unit)))
private theorem factW6HX7BFTJHR2 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit)) :=
  propLogicHSOW4744KAQM _ _ factDBY6PRG5QFYJ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact7DBIP4Q6K5A2 : T1Space (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factX7E4JT5B7UY7 Shared00.factGXCD5IOTW6PQ («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact4NPV5SNHVOC4 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem factTSK5YDFJHTRX : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit)) :=
  propLogicNXLAYIACK4BU _ _ _ fact7DBIP4Q6K5A2 fact4NPV5SNHVOC4 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ Unit)))
private theorem fact25ISFNLOIPN5 : ¬(TotallyDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem factM3SN5RYPRBPN : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem factATFKNSQ4VY4C : ¬(ZeroDimensionalSpace (ℝ ⊕ Unit)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem factTVVIC4FOFDOD : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.fact42CRUXESDCYZ («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (Unit)))
private theorem factB2KP4QDS4MQD : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem factJJXGBTJP675O : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (Unit)))
private theorem factMFJMA6SOIJLO : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factELSCXGGM4ND5 Shared00.factW5C6AGMQFP6V («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (Unit)))
private theorem factNO5EIDIWSHLO : ¬(ContractibleSpace (ℝ ⊕ Unit)) :=
  propLogicHSOW4744KAQM _ _ factYO5K7OO6UYJN (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ Unit)))
private theorem factIZVVKHPQC5MG : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit)) :=
  propLogicBTI3WTX5LYSO _ _ factDBY6PRG5QFYJ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem factPGNZBXHWEOP6 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact5PDAVUEDPEWE : TopologyByExample.OrdinalTopologySpace Unit := TopologyByExample.point_ordinalTopology
private theorem fact6B6LTIIW27LS : PrespectralSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ fact5PDAVUEDPEWE (fun _ ↦ «conditional_rule.ordinal-space-implies-compact-open-basis» (X := (Unit)))
private theorem factPLUE6QZGIF57 : LocallyCompactSpace Unit :=
  propLogic2ONNXVYZFURY _ _ fact6B6LTIIW27LS (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (Unit)))
private theorem factDZVBITY6K3HA : LocallyCompactSpace (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factR2WCL74NM3XT factPLUE6QZGIF57 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem factUXDVQONVP5FV : SigmaCompactSpace (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factEFEUQ6U46UPG Shared00.factOWEHMMPA37ID («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (Unit)))
private theorem factQUI3TRMVQUC2 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit)) :=
  propLogic7WTFSRG6QWBW _ _ _ Shared00.factS5CIHGBI63UB («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem factYUN2TCJCGMRZ : TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit) :=
  propLogicI2HCZLX5IAUO _ _ _ Shared00.fact5DGSR5KVH76M («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem factRGRRXICV6CBI : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h478 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h479 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicFMZQVVX55HZD _ _ _ _ _ Shared00.factNL6WZINCSBOQ fact6RO6MRN2JPXT («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem factKNP7X77PS4AT : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogicHSOW4744KAQM _ _ factRGRRXICV6CBI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem factMX2RCWVFLGQL : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.fact56263QZYBQ4A (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
private theorem factRDTUKPMMWG2A : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factQAHQQ64WXGSH factMX2RCWVFLGQL (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem factXPHQUCLEEUC2 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogicHSOW4744KAQM _ _ factKNP7X77PS4AT (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem factOJ2A6VYGELRQ : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.fact35ERTFUR3A7U («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem factACC65EAROD2Z : ¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder) :=
  have _h492 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogic24Q66QM3P5G6 _ _ _ _ _ Shared00.factGL3NJRTX2I7V Shared00.fact2DAQQPSB2EQA Shared00.factUWJ5QALIGAHT Shared00.factORBRTPO755C3 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (Unit)))
private theorem factUBCTKLLKCOM6 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.fact3HSLZOPX4KLE Shared00.factCQRCTFN4WQS2 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (Unit)))
private theorem fact4ERJTWS3NJSM : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factOL5GHQGFV5EW Shared00.factT4ZJQN437INL («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (Unit)))
private theorem factS5QEOEH74ITG : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factSER6WPROXDCR Shared00.factUTGELA6WK3LE («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem factLYO5IZKA3SWB : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factEHKAO3LN3XCQ Shared00.factXBB3FB6T4XVQ («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem factXH37JXKRORLV : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factJ25XQY3ORFHA Shared00.factP4XW25DR3NVD («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact3PX4SZO2IJEI : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factEBUKQLY4W6LC Shared00.factCO53UPNO2S7E («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem factX3K7KJ6GCYVF : TopologicalSpace.SeparableSpace (ℝ ⊕ Unit) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factYCIQSXHZHR55 Shared00.factOJZBE3JPJAET («conditional_rule.sum-separable» (X := (ℝ)) (Y := (Unit)))
private theorem factPQWXIH3LK5XU : ¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_preconnected_space
private theorem factABX2ZBCZPFVQ : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicBTI3WTX5LYSO _ _ factPQWXIH3LK5XU (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factP4A4SGJ4V2MN : TopologyByExample.CWComplexSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.CWComplexes.closedRealRaySums_cw
private theorem factTFJ2QYW4OVMR : LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2ONNXVYZFURY _ _ factP4A4SGJ4V2MN (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factVVCXZNCKMOIV : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicHSOW4744KAQM _ _ factPQWXIH3LK5XU (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact4EV4VEPAQZDE : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicBTI3WTX5LYSO _ _ factVVCXZNCKMOIV (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factP5SEZNRY6EVL : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_totallyPathDisconnected_space
private theorem factVR7T3NA5APLR : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicHSOW4744KAQM _ _ factP5SEZNRY6EVL (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factIUYBYMUF2OSH : ¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicBTI3WTX5LYSO _ _ factVR7T3NA5APLR (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factV3NMNWGPPQB3 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.metrizable_space
private theorem factQBVT2ZLJEDB3 : T2Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2ONNXVYZFURY _ _ factV3NMNWGPPQB3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factQVK5FJCPK3PO : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicHSOW4744KAQM _ _ factP5SEZNRY6EVL (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factJDRVTLBGZTFE : ¬(ExtremallyDisconnected TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factQBVT2ZLJEDB3 factQVK5FJCPK3PO (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factYAXA5JJNGYNQ : ¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ factTFJ2QYW4OVMR factJDRVTLBGZTFE (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-extremally-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factH6N6YMREGI2F : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.locallyInjectivelyPathConnected_space
private theorem factYTHLWEUESRGD : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_countableDenseHomogeneous
private theorem factOQDNJKFWRAP4 : ¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicBTI3WTX5LYSO _ _ factYTHLWEUESRGD (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factVJ4HHVNI3DXQ : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ factH6N6YMREGI2F factOQDNJKFWRAP4 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact4G64ZUI32AK7 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicHSOW4744KAQM _ _ factP5SEZNRY6EVL (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factHMOZ5NDTYFQ6 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_embeddableInRealLine
private theorem fact4MPERM6DRGPL : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2ONNXVYZFURY _ _ factHMOZ5NDTYFQ6 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factMDTI22TAFADR : ¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicHSOW4744KAQM _ _ factABX2ZBCZPFVQ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factKZ4ANGY6RFQU : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicBTI3WTX5LYSO _ _ factPQWXIH3LK5XU (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact3HSKEVY4D2DI : ¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_compact_space
private theorem factIITK5FVMIASB : RegularSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2ONNXVYZFURY _ _ factV3NMNWGPPQB3 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factOQF2ECYH2QME : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
private theorem factW7HGPOYBZK3P : WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2ONNXVYZFURY _ _ factOQF2ECYH2QME (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact3NJWRSWETGHH : LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factIITK5FVMIASB factW7HGPOYBZK3P (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factCWFSVJMDOJ44 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factOQF2ECYH2QME (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionF76BGJCNKG3H : Nonempty TopologyByExample.ClosedRealRaySums.Space := by
  have h549 : Nonempty TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.nonempty_space
  exact h549
private theorem factCPNJ7BVIBXJF : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) :=
  have _h550 : Nonempty TopologyByExample.ClosedRealRaySums.Space := conditionF76BGJCNKG3H
  propLogic27A7SAUGIGCQ _ _ factW7HGPOYBZK3P (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact3KHTDEU77HGW : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_hasIsolatedPoint
private theorem factWULAR5ENEO6R : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_homogeneous
private theorem factGEDPQN7LDFC5 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicHSOW4744KAQM _ _ factWULAR5ENEO6R (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factRZNXLNMEWQGH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space) :=
  propLogicHSOW4744KAQM _ _ factGEDPQN7LDFC5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact7KFHBUCNA3SM : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_rigid
private theorem fact7KBOBBDBZED3 : ∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_linearlyOrderable
private theorem factVVZ7J7FMCCAR : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factHMOZ5NDTYFQ6 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factABGPKJG6D5J7 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2ONNXVYZFURY _ _ factVVZ7J7FMCCAR (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factCYIIYUEZGEYI : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factP4A4SGJ4V2MN (fun _ ↦ «conditional_rule.cw-complex-implies-countable-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factFTUOTQ4DDOXH : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2ONNXVYZFURY _ _ factP4A4SGJ4V2MN (fun _ ↦ «conditional_rule.cw-complex-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factAZTZH5DNR62O : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factV3NMNWGPPQB3 factW7HGPOYBZK3P (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem factLXOAVNVQX4MY : TopologicalSpace.SeparableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic4SX2UIMPHRR6 _ _ factYTHLWEUESRGD (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h569 : Nonempty unitInterval := inferInstance
  exact h569
private theorem factANAKCQ2QTE2Y : ¬(PreconnectedSpace (spROBJVJRRFLPH)) :=
  have _h570 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h571 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factHQA5UIVTQAW7 : ¬(TopologyByExample.PathPreconnectedSpace (spROBJVJRRFLPH)) :=
  have _h574 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h575 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factOOKSCZWNQAIM : LocallyConnectedSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factMXZWGAOPM7Z6 Shared00.factMXZWGAOPM7Z6 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact6FSJPLEFJ5RG : ¬(TopologyByExample.BiconnectedSpace (spROBJVJRRFLPH)) :=
  propLogicHSOW4744KAQM _ _ factANAKCQ2QTE2Y (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spROBJVJRRFLPH)))
private theorem factMLPD466NQS6Z : T1Space (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factG5PJV4MCKXPT Shared00.factG5PJV4MCKXPT («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factA4T7HMTVZYEU : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact7IVDMND56V3Z («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factMHJNS7NZIBOM : ¬(TopologyByExample.HasDispersionPoint (spROBJVJRRFLPH)) :=
  propLogicNXLAYIACK4BU _ _ _ factMLPD466NQS6Z factA4T7HMTVZYEU (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spROBJVJRRFLPH)))
private theorem factLB6UEXUWG2E2 : ¬(TotallyDisconnectedSpace (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factV37E7SMVNWYK («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factPFYDJMPD67SI : ¬(TotallySeparatedSpace (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factE2CNKZ7YCZ4Q («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factSMTSV6VQK7TM : ¬(ZeroDimensionalSpace (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact62JPNCBVRHQM («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact2VS6WH6N4HCF : ¬(TopologyByExample.ScatteredSpace (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factLZJEORGIEESC («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factD2ZUD7QERTTY : ¬(DiscreteTopology (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact2ITWKRYHGREN («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factBUGOGJRWPEWP : ¬(TopologyByExample.PunctiformSpace (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact525DNL55A5AQ («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factWYR3GMYBKZLY : TopologyByExample.HasCountableDispersionSet (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.fact3KRTAGDIALHW Shared00.fact3KRTAGDIALHW («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factUS3A5Z5WPH6P : ¬(ContractibleSpace (spROBJVJRRFLPH)) :=
  propLogicHSOW4744KAQM _ _ factHQA5UIVTQAW7 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spROBJVJRRFLPH)))
private theorem fact3H3LCD6UQUXH : ¬(TopologyByExample.FixedPointProperty (spROBJVJRRFLPH)) :=
  propLogicBTI3WTX5LYSO _ _ factANAKCQ2QTE2Y (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spROBJVJRRFLPH)))
private theorem factTXJCZ2WMHPEY : CompactSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.fact4WUNBJAIIFDP Shared00.fact4WUNBJAIIFDP («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact23LF3NWRJWS4 : LocallyCompactSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.fact2EQETW5VIBJO Shared00.fact2EQETW5VIBJO («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factEOYSLB5SQIAM : SigmaCompactSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factC36UFTQHDI3D Shared00.factC36UFTQHDI3D («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factFPFZKIEGL5P7 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factN7EF5XARPYFI («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact4GMZYMHA5ABI : ¬(TopologyByExample.HasIsolatedPoint (spROBJVJRRFLPH)) :=
  propLogicUJMSL3HGKMLX _ _ Shared00.factJWK5HB6SLX2M Shared00.factJWK5HB6SLX2M («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact5FIKGQ4RWS4G : ¬(TopologyByExample.OpenOrbitsSpace (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factA5JIJKCBSY3V («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factLF65HBAJWCFI : ¬(TopologyByExample.HomogeneousSpace (spROBJVJRRFLPH)) :=
  propLogicHSOW4744KAQM _ _ fact5FIKGQ4RWS4G (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (spROBJVJRRFLPH)))
private theorem factYPZCJSNRDANQ : ¬(TopologyByExample.BihomogeneousSpace (spROBJVJRRFLPH)) :=
  propLogicHSOW4744KAQM _ _ factLF65HBAJWCFI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spROBJVJRRFLPH)))
private theorem factDHQIGSLAB3LU : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spROBJVJRRFLPH)) := TopologyByExample.PolishSpaces.twoClosedIntervals_not_cdh
private theorem fact7PT4OGZFBFQQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spROBJVJRRFLPH)) :=
  propLogicHSOW4744KAQM _ _ factYPZCJSNRDANQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spROBJVJRRFLPH)))
private theorem factK6TJTFDBRZSB : ¬(TopologyByExample.RigidSpace (spROBJVJRRFLPH)) :=
  propLogic2A4QOZ2YRGUV _ _ Shared00.factGFZSDJJIK2FV («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTSDVCMEN3FYK : ∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h626 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h625 : ∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder := propLogicGN6HEYSAUIFX (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder) Shared00.fact4WUNBJAIIFDP Shared00.fact4WUNBJAIIFDP Shared00.fact3J46DJHMDNEY Shared00.fact3J46DJHMDNEY h626
    exact h625
private theorem factPSLKJYO2OUCW : TopologyByExample.EmbeddableInRealLine (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factCXLT2KSOIZ5H Shared00.factCXLT2KSOIZ5H («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factEWI3FRULZDWM : TopologyByExample.DimAtMostOneSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factDQ6VXZR7LGYD Shared00.factDQ6VXZR7LGYD («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factVTORTH7ASKEQ : TopologyByExample.FiniteDimensionalSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factA3VAMV4VKWC2 Shared00.factA3VAMV4VKWC2 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact6EHDT536KYOK : TopologyByExample.CountableDimensionalSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factNRKZDHSKALHY Shared00.factNRKZDHSKALHY («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factWULR5P42XD7G : TopologyByExample.WeaklyInfiniteDimensionalSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factQERQMLTT6EXC Shared00.factQERQMLTT6EXC («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factILCBC5PT26R3 : TopologicalSpace.IsCompletelyMetrizableSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factDRIPGJVWVZKG Shared00.factDRIPGJVWVZKG («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact4CI4WLUYZKQG : TopologicalSpace.SeparableSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factT7JRU7IEPCOS Shared00.factT7JRU7IEPCOS («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factSXO5AB43I5XU : ¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_preconnected_closure
private theorem factKRYMPCKTYWHP : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogicBTI3WTX5LYSO _ _ factSXO5AB43I5XU (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factLDWCSMXFL3RU : ¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_locallyConnected_closure
private theorem factAOZGR4XHE3DB : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogicHSOW4744KAQM _ _ factSXO5AB43I5XU (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact6ZMN7NN3XZHK : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogicBTI3WTX5LYSO _ _ factAOZGR4XHE3DB (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factYM3AMKFWBXTR : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := TopologyByExample.ClosureComplementSubsets.not_totallyPathDisconnected_closure
private theorem factSFYEB4M7YK4E : ¬(TotallyDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogicHSOW4744KAQM _ _ factYM3AMKFWBXTR (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factEH5BTNGX75ZX : ¬(TotallySeparatedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogicBTI3WTX5LYSO _ _ factSFYEB4M7YK4E (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factVMLM6VTLQMCU : TopologicalSpace.MetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.ClosureComplementSubsets.metrizable_closure
private theorem factPKZGXYFIVK22 : T2Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2ONNXVYZFURY _ _ factVMLM6VTLQMCU (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factMXO73KJJUCQG : T1Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factPKZGXYFIVK22 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factYFHBMBHQWH22 : T0Space TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factMXO73KJJUCQG (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factHGP6WA3O3AJZ : ¬(ZeroDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogicCEAWPNL42FWE _ _ _ factYFHBMBHQWH22 factEH5BTNGX75ZX (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factJH5JOI7WHKPZ : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogicPO62FX7M2V75 _ _ _ factMXO73KJJUCQG factSFYEB4M7YK4E (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factRLG5VB6FW4BG : ¬(DiscreteTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogicHSOW4744KAQM _ _ factLDWCSMXFL3RU (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factFKRDD2GJWXK7 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogicHSOW4744KAQM _ _ factYM3AMKFWBXTR (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factPPBLCS2R4J6N : CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.ClosureComplementSubsets.compact_closure
private theorem fact7VBWFBOO7QR7 : ∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder := TopologyByExample.CompactHausdorff.closureFourteenSetExample_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3OY22Q5P46GD : Nonempty TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  have h667 : Nonempty TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.ClosureComplementSubsets.nonempty_closure
  exact h667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFJ7B2ZGLNPEM : ∃ o : CompleteLinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace inferInstance o.toLinearOrder.toPartialOrder.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h668 : Nonempty TopologyByExample.ClosureComplementSubsets.ClosureSpace := condition3OY22Q5P46GD
    have h669 : (CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) → (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (∃ o : CompleteLinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace inferInstance o.toLinearOrder.toPartialOrder.toPreorder) := by
      clear * - h668
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      let : Nonempty TopologyByExample.ClosureComplementSubsets.ClosureSpace := h668
      intro h1 h2
      let : CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := h1
      first
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := h2) : ∃ o : CompleteLinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace inferInstance o.toLinearOrder.toPartialOrder.toPreorder)
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : ∃ o : CompleteLinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace inferInstance o.toLinearOrder.toPartialOrder.toPreorder)
    have h666 : ∃ o : CompleteLinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace inferInstance o.toLinearOrder.toPartialOrder.toPreorder := propLogicB6XQEAJICZUX (CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) (∃ o : CompleteLinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace inferInstance o.toLinearOrder.toPartialOrder.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) factPPBLCS2R4J6N fact7VBWFBOO7QR7 h669
    exact h666
private theorem factXRVHJOVIAOEL : TopologyByExample.Develop.Developable TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factVMLM6VTLQMCU (fun _ ↦ «conditional_rule.metrizable-implies-developable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factDQCPSTWAPNMC : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2ONNXVYZFURY _ _ factXRVHJOVIAOEL (fun _ ↦ «conditional_rule.developable-implies-sigma-locally-finite-network» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNXPRMLPXQH5X : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  first
  | infer_instance
  |
    have h674 : (∃ o : CompleteLinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace inferInstance o.toLinearOrder.toPartialOrder.toPreorder) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ClosureComplementSubsets.ClosureSpace) → (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      intro h1 h2
      let : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ClosureComplementSubsets.ClosureSpace := h2
      first
      | exact («conditional_rule.complete-linearly-orderable-sigma-locally-finite-network-implies-has-countable-dispersion-set» (X := X) (h1 := h1) : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace)
      | exact («conditional_rule.complete-linearly-orderable-sigma-locally-finite-network-implies-has-countable-dispersion-set» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    have h665 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace := propLogicB6XQEAJICZUX (∃ o : CompleteLinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace inferInstance o.toLinearOrder.toPartialOrder.toPreorder) (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ClosureComplementSubsets.ClosureSpace) factFJ7B2ZGLNPEM factDQCPSTWAPNMC h674
    exact h665
private theorem fact2NU5H7GRB2CO : ¬(ContractibleSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogicHSOW4744KAQM _ _ factKRYMPCKTYWHP (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factBZXFUKAIPKDO : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogicBTI3WTX5LYSO _ _ factSXO5AB43I5XU (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factTHN6VLN5VM3X : RegularSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2ONNXVYZFURY _ _ factVMLM6VTLQMCU (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factCEHCUWLHZZUN : WeaklyLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2ONNXVYZFURY _ _ factPPBLCS2R4J6N (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factG5AWB6X44H5T : LocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factTHN6VLN5VM3X factCEHCUWLHZZUN (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factU4DILHCCAH5E : SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2ONNXVYZFURY _ _ factPPBLCS2R4J6N (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factFFVJUQMFW32C : TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace := TopologyByExample.PolishSpaces.closureFourteenSet_hasIsolatedPoint
private theorem factEJHSKJFWH5VO : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic5WFBFOOQH3TN _ _ factFFVJUQMFW32C (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factCOKZLIFA6QUM : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factFFVJUQMFW32C factRLG5VB6FW4BG (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factJSJBVKFYURHM : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogicHSOW4744KAQM _ _ factCOKZLIFA6QUM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factI3VNKNLVRCHF : CountablyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2ONNXVYZFURY _ _ factPPBLCS2R4J6N (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factFY6AK57TCYS5 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2ONNXVYZFURY _ _ factVMLM6VTLQMCU (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact5O2ERM7KWA33 : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogicB6XQEAJICZUX _ _ _ factI3VNKNLVRCHF factFY6AK57TCYS5 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFGFTIR3TE3MO : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  first
  | infer_instance
  |
    have h701 : (SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) → (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      intro h1 h2
      let : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace := h1
      first
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace)
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    have h694 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace := propLogicZ5QG5UVBVFQI (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace) fact5O2ERM7KWA33 fact7VBWFBOO7QR7 h701
    exact h694
private theorem factROXL6UKWOGFF : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogic2VY7WH4Z3PC5 _ _ _ _ factPPBLCS2R4J6N factFGFTIR3TE3MO factSFYEB4M7YK4E (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factGG53NWAZHKCN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
  propLogicHSOW4744KAQM _ _ factJSJBVKFYURHM (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7KYQYBMACOWH : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
  have h706 : (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
    intro h1 h2
    let : TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-rigid-implies-totally-path-disconnected» (X := X) (h1 := h1) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    | exact («conditional_rule.linearly-orderable-rigid-implies-totally-path-disconnected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
  have h705 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := propLogicZZGHTQPGM6GV (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) (TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) fact7VBWFBOO7QR7 factYM3AMKFWBXTR h706
  exact h705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRCIQ3MNVHWH7 : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := by
  first
  | infer_instance
  |
    have h709 : (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosureComplementSubsets.ClosureSpace
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)
    have h708 : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := propLogicOVQ5B3QYRHE2 (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) fact7VBWFBOO7QR7 h709
    exact h708
private theorem factGISVFU52BUDZ : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factRCIQ3MNVHWH7 (fun _ ↦ «conditional_rule.go-space-implies-dim-at-most-one» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factOTVKUES6EH4I : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2ONNXVYZFURY _ _ factGISVFU52BUDZ (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem fact6PRBSIEOTOQN : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factRCIQ3MNVHWH7 (fun _ ↦ «conditional_rule.go-space-implies-countable-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factKH3PJITRMG6P : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2ONNXVYZFURY _ _ factRCIQ3MNVHWH7 (fun _ ↦ «conditional_rule.go-space-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factYITZVSKEND66 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factVMLM6VTLQMCU factCEHCUWLHZZUN (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factSUOWK44JAC3A : TopologyByExample.SubmetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogic2ONNXVYZFURY _ _ factVMLM6VTLQMCU (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
private theorem factS2X6EVUBUNIN : TopologicalSpace.SeparableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factU4DILHCCAH5E factSUOWK44JAC3A (fun _ _ ↦ «conditional_rule.sigma-compact-submetrizable-implies-separable» (X := (TopologyByExample.ClosureComplementSubsets.ClosureSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2V3MAKSIJR6X : Nonempty (ℕ → ℕ) := by
  have h724 : Nonempty (ℕ → ℕ) := inferInstance
  exact h724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMCNLLKA43VAH : Nonempty (ℝ ⊕ Unit) := by
  have h727 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h727
  have h726 : Nonempty (ℝ ⊕ Unit) := inferInstance
  exact h726
private theorem factLLUESAY24SEY : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h725 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h728 : Nonempty (ℝ ⊕ Unit) := conditionMCNLLKA43VAH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factQM7GBYMCW73A : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h731 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h732 : Nonempty (ℝ ⊕ Unit) := conditionMCNLLKA43VAH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factJOI3GTAAL7ZA : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact2TMGL66ZQTEU : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogicHSOW4744KAQM _ _ factLLUESAY24SEY (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem factPWWQ2RCL7A4D : T1Space ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2BL7I3WPHVZ6 fact7DBIP4Q6K5A2 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factM5EDCFCSQ5XD : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogicFV2LFWBCLOWO _ _ _ fact4NPV5SNHVOC4 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factBTUKT3NGL3GT : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogicNXLAYIACK4BU _ _ _ factPWWQ2RCL7A4D factM5EDCFCSQ5XD (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact56RV4GG4XBN3 : ¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogicFV2LFWBCLOWO _ _ _ fact25ISFNLOIPN5 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factIBRMXTS5NIGE : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogicFV2LFWBCLOWO _ _ _ factM3SN5RYPRBPN («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factQ2TCFKRUMRNR : ¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogicFV2LFWBCLOWO _ _ _ factATFKNSQ4VY4C («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factYOK476BNLDVS : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factFU3E2NL4ECKF : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factBIBULZXZ2WIG : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogicFV2LFWBCLOWO _ _ _ factJJXGBTJP675O («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factG2QCVMGXAD2N : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factRX3P67KREOVR factMFJMA6SOIJLO («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factYDYQDYFK2ZU2 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogicHSOW4744KAQM _ _ factQM7GBYMCW73A (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact33GPQDHWXF6R : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogicBTI3WTX5LYSO _ _ factLLUESAY24SEY (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact2252OSKZLBHN : ¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factQZ44TBE2URTH : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factG6RGRZFP7JOP : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact6J3SV4MGFNZB : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogicFV2LFWBCLOWO _ _ _ factQUI3TRMVQUC2 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factOYTKPPS5FFWJ : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogicJLNDTZPK3LVZ _ _ _ factYUN2TCJCGMRZ («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factX62K7Y7MQURZ : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h773 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h774 : Nonempty (ℝ ⊕ Unit) := conditionMCNLLKA43VAH
  propLogicTFPEMK7M3Q2Y _ _ _ Shared00.factVKESGRVJNIVL factNCUUCPWFE5YB («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factDHVABIIWXUZU : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogicHSOW4744KAQM _ _ factX62K7Y7MQURZ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem factII4VKZB4HY7A : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factRHPS45AXKOVD factRDTUKPMMWG2A (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factKXOLFY4Q5OC6 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogicHSOW4744KAQM _ _ factDHVABIIWXUZU (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem factWNBIYKDL2ZTA : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact2XWDKZC6MN5K : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factBBYOC3E5WOK3 fact3PX4SZO2IJEI («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factEJ4QODXCPLFT : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factI6J5PHW6NQ4D factUBCTKLLKCOM6 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQO6SIFPWRXYM : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h789 : (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → ℕ) ⊕ (ℝ ⊕ Unit)
      intro h1 h2 h3 h4
      let : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h1
      let : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h2
      let : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h3
      exact («conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := X) (h4 := h4) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder)
    have h784 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := propLogicEADUQSXJLRQT (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) (LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) fact2XWDKZC6MN5K factEJ4QODXCPLFT factII4VKZB4HY7A factQZ44TBE2URTH h789
    exact h784
private theorem factWXBQVJH5KDZF : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact37ECF7CLB6QH fact4ERJTWS3NJSM («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact5REAX7WPJ6JW : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFQWOGDOBUFFM factS5QEOEH74ITG («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factGTUGYAUA3XIP : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factIVZVLOMIR6MT factLYO5IZKA3SWB («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factLUA7UDRCSU47 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factODQBWEYKKRH5 factXH37JXKRORLV («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factLUYIUQNN5BN2 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factS3AVZIU5ZFIB factX3K7KJ6GCYVF («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem factPBVHPKIU4UIR : PreconnectedSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact7IOEVKABKI3D Shared00.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact3MF2PTUECTEE : TopologyByExample.PathPreconnectedSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact4KY3B2TUSJY7 Shared00.factAFQNB75WNNXD (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem factAXWW6XADYPZ7 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factBAXPULWZJPXK Shared00.factMXZWGAOPM7Z6 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h807 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h807
private theorem factCD6DEE6FCGJZ : ¬(TopologyByExample.BiconnectedSpace (Circle × unitInterval)) :=
  have _h808 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h809 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factM35NSLEKYFDJ («conditional_rule.product-biconnected-factors» (X := (Circle)) (Y := (unitInterval)))
private theorem factVD6JSFZSMB7T : ¬(TopologyByExample.HasDispersionPoint (Circle × unitInterval)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact2DLSVGBFGUA4 («conditional_rule.product-has-dispersion-point-factors» (X := (Circle)) (Y := (unitInterval)))
private theorem factLGUY7PWXATEW : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × unitInterval)) :=
  have _h814 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h815 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factE5O74DQ6ZXEW («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem factSOG7BMYIJ3UQ : ¬(TotallyDisconnectedSpace (Circle × unitInterval)) :=
  have _h818 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h819 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factSBM5QDAJRNIY («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem factR4LJZUCV6ZKY : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h822 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h823 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
private theorem factDID4HKXPTMJP : ¬(ZeroDimensionalSpace (Circle × unitInterval)) :=
  have _h826 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h827 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (unitInterval)))
private theorem factTFYEWKHJGUS2 : ¬(TopologyByExample.ScatteredSpace (Circle × unitInterval)) :=
  have _h830 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h831 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.product-scattered» (X := (Circle)) (Y := (unitInterval)))
private theorem factVHBR5MCFZ5AJ : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h834 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicAHLBXSEGHYIE _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem factMIYIFANATVGZ : ¬(TopologyByExample.PunctiformSpace (Circle × unitInterval)) :=
  have _h837 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h838 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact5BWAV6W2AMRC : CompletelyRegularSpace Circle :=
  propLogic2ONNXVYZFURY _ _ Shared00.factUGFSLWTW37TR (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Circle)))
private theorem fact2PKR7OFCGQRC : ¬(Countable Circle) :=
  propLogicYBXLQPAK6EFF _ _ _ fact5BWAV6W2AMRC Shared00.factQXCBVKXH47MD (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (Circle)))
private theorem factDZAGH3IYIOVK : ¬(TopologyByExample.HasCountableDispersionSet (Circle × unitInterval)) :=
  propLogicHFT7VIK6DIKV _ _ _ fact2PKR7OFCGQRC Shared00.factV37E7SMVNWYK («conditional_rule.product-not-has-countable-dispersion-set-left» (X := (Circle)) (Y := (unitInterval)))
private theorem factXABSNSHUOLIE : ¬(ContractibleSpace (Circle × unitInterval)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact5BF4YIWU5KYP («conditional_rule.product-contractible» (X := (Circle)) (Y := (unitInterval)))
private theorem factT4YOMQGEXAWJ : ¬(TopologyByExample.FixedPointProperty (Circle × unitInterval)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem factFAFCU67425EM : CompactSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factZDGZINGKFVX6 Shared00.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem factMN6AM77UNZDY : LocallyCompactSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factK6TBV6VPJPSI Shared00.fact2EQETW5VIBJO (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact2WU2X6PBGR2V : SigmaCompactSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factTEVRI4M5X6D6 Shared00.factC36UFTQHDI3D (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem factWKU3SFYY4UWC : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × unitInterval)) :=
  propLogicRHGOBAVQJMDQ _ _ _ Shared00.factK6VRVHNZ5WVX Shared00.factN7EF5XARPYFI («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem fact5MFRNPFVCK63 : ¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factG3RFBMITES34 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (unitInterval)))
private theorem factDLRY25YRGWL5 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
private theorem factZRUOTPVXFVGF : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogicHSOW4744KAQM _ _ factDLRY25YRGWL5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem factQ4ELNGA45CVM : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factKXM4P5V2OUKI Shared00.factDRIPGJVWVZKG (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem factDKELHJR4QY3V : TopologicalSpace.SeparableSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factTGINRJEPPBZW Shared00.factT7JRU7IEPCOS (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact3HJN4DT7BPR7 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogicSP3Q2EB54K4Z _ _ _ _ _ _ factQ4ELNGA45CVM factDKELHJR4QY3V factPBVHPKIU4UIR factMN6AM77UNZDY factZRUOTPVXFVGF (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem factZT3V626TFATM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogicHSOW4744KAQM _ _ factZRUOTPVXFVGF (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem factKRQ4HBG2PRVP : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h871 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h872 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem factM6AMCEM543PK : ¬(∃ o : LinearOrder (Circle × unitInterval), @OrderTopology (Circle × unitInterval) _ o.toPreorder) :=
  have _h875 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h876 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicRY5FAFROD3XM _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factHX7DJF3KQS3K («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (unitInterval)))
private theorem fact5ZU3OHZQ4DXV : ¬(TopologyByExample.EmbeddableInRealLine (Circle × unitInterval)) :=
  have _h879 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h880 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6XSIBGJM5SVG _ _ _ Shared00.factE5O74DQ6ZXEW Shared00.fact7IVDMND56V3Z («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (unitInterval)))
private theorem factCGNHSP4ATBH2 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_dimAtMostOne
private theorem factFVMOQRPCVXTJ : TopologyByExample.EuclideanEmbeddable (Circle × unitInterval) :=
  propLogic6ZNVR5L35SKU _ _ _ Shared00.factUAD6CACWCB55 Shared00.factM346DZUN5ZLY («conditional_rule.product-embeddable-in-euclidean-space» (X := (Circle)) (Y := (unitInterval)))
private theorem factAGWW4G6YADTV : TopologyByExample.FiniteDimensionalSpace (Circle × unitInterval) :=
  propLogic2ONNXVYZFURY _ _ factFVMOQRPCVXTJ (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-finite-dimensional» (X := (Circle × unitInterval)))
private theorem factUUF2DFX7E4XH : TopologyByExample.CountableDimensionalSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factFSQKY2ONKWHO Shared00.factNRKZDHSKALHY (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (unitInterval)))
private theorem factTNS5ZTH2M4CT : TopologyByExample.CWComplexSpace (Circle × unitInterval) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared00.factBWDBZK2R3JOV Shared00.fact6JIIX4VPO64F Shared00.factK6TBV6VPJPSI («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem factWWUY6MCMVRAP : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × unitInterval) :=
  propLogic2ONNXVYZFURY _ _ factTNS5ZTH2M4CT (fun _ ↦ «conditional_rule.cw-complex-implies-weakly-infinite-dimensional» (X := (Circle × unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLFQQM7IGXTRN : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := by
  have h895 : Nonempty Unit := condition5OMHYXXV3FMG
  let : Nonempty Unit := h895
  have h894 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := inferInstance
  exact h894
private theorem factEDDF6SMJGC7T : ¬(PreconnectedSpace (sp2OUDVRARNS5B)) :=
  have _h893 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h896 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := conditionLFQQM7IGXTRN
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factZH2S4JJAG5V3 : ¬(TopologyByExample.PathPreconnectedSpace (sp2OUDVRARNS5B)) :=
  have _h899 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h900 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := conditionLFQQM7IGXTRN
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factUUUCTLI5LWIU : ¬(LocallyConnectedSpace ((Unit) ⊕ (OnePoint (ℕ)))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factIEUOMISJKKDM («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factVP4WKCRGFTPH : ¬(LocallyConnectedSpace (sp2OUDVRARNS5B)) :=
  propLogicAHF5TYLWUN4T _ _ _ factUUUCTLI5LWIU («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factPL6VA4ZXAFTQ : ¬(TopologyByExample.BiconnectedSpace (sp2OUDVRARNS5B)) :=
  propLogicHSOW4744KAQM _ _ factEDDF6SMJGC7T (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2OUDVRARNS5B)))
private theorem factIDJQAUM2JF7D : T1Space ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factGXCD5IOTW6PQ Shared00.factP72PPWU4RBKB («conditional_rule.sum-t1» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact73EUEJLYYMBQ : T1Space (sp2OUDVRARNS5B) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factX7E4JT5B7UY7 factIDJQAUM2JF7D («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factP5CH6Z74B3LM : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2OUDVRARNS5B)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factRUM56FE7PP7D : ¬(TopologyByExample.HasDispersionPoint (sp2OUDVRARNS5B)) :=
  propLogicNXLAYIACK4BU _ _ _ fact73EUEJLYYMBQ factP5CH6Z74B3LM (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2OUDVRARNS5B)))
private theorem fact6J5FGMNIKFJG : ¬(TotallyDisconnectedSpace (sp2OUDVRARNS5B)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact54KVCNBH46HI : ¬(TotallySeparatedSpace (sp2OUDVRARNS5B)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factS5J7DLZRBMLW : ¬(ZeroDimensionalSpace (sp2OUDVRARNS5B)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factECR7INQJQEDU : ¬(TopologyByExample.ScatteredSpace (sp2OUDVRARNS5B)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact42CRUXESDCYZ («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factUT44CV57GQ2K : ¬(DiscreteTopology (sp2OUDVRARNS5B)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factODU3LJVNVCAO : ¬(TopologyByExample.PunctiformSpace (sp2OUDVRARNS5B)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factERLS4JOLT4SL : TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factW5C6AGMQFP6V Shared00.factPEULGKFQDCFQ («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem fact3FXN3QMTWF2M : TopologyByExample.HasCountableDispersionSet (sp2OUDVRARNS5B) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factELSCXGGM4ND5 factERLS4JOLT4SL («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factITMOFGZ4SPPN : ¬(ContractibleSpace (sp2OUDVRARNS5B)) :=
  propLogicHSOW4744KAQM _ _ factZH2S4JJAG5V3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2OUDVRARNS5B)))
private theorem factQGKCD3MAELNW : ¬(TopologyByExample.FixedPointProperty (sp2OUDVRARNS5B)) :=
  propLogicBTI3WTX5LYSO _ _ factEDDF6SMJGC7T (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2OUDVRARNS5B)))
private theorem factX6AK3DXKND27 : ¬(CompactSpace (sp2OUDVRARNS5B)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factYQ4GCYFA26CX : LocallyCompactSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ factPLUE6QZGIF57 Shared00.factH7343SK6NUTW («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factWH4QG75YJ5AQ : LocallyCompactSpace (sp2OUDVRARNS5B) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factR2WCL74NM3XT factYQ4GCYFA26CX («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factM7YBO5YZ2JIO : SigmaCompactSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOWEHMMPA37ID Shared00.factA3X2JY4JT74H («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factZZNMMEIL5LFR : SigmaCompactSpace (sp2OUDVRARNS5B) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEFEUQ6U46UPG factM7YBO5YZ2JIO («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factHK7EZLHHDLHT : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2OUDVRARNS5B)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factMT4LNVY7BDJQ («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factNVYIPQICL32K : Countable (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ Shared00.factHOXYCXMPGV2K («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem factRFFNQI3PJKMM : ¬ IsMeagre (Set.univ : Set (OnePoint (ℕ))) :=
  propLogicQM2ZADIZB74N _ _ Shared00.factAHSVUTKSGPLY («conditional_rule.one-point-compactification-second-category» (X := (ℕ)))
private theorem factH77ULC77DMHQ : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogicDNML6GFQF5Z4 _ _ _ _ factNVYIPQICL32K Shared00.factP72PPWU4RBKB factRFFNQI3PJKMM (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (OnePoint (ℕ))) (h3 := h3))
private theorem factQXW4HB2I2CUB : TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogic6HVVHUFGWDES _ _ _ factH77ULC77DMHQ («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factXZE55BFCBDZP : TopologyByExample.HasIsolatedPoint (sp2OUDVRARNS5B) :=
  propLogicJ4VH2HYOUXGF _ _ _ factQXW4HB2I2CUB («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factA3TVHRBFMJBB : ¬(TopologyByExample.HomogeneousSpace (sp2OUDVRARNS5B)) :=
  have _h959 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h960 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := conditionLFQQM7IGXTRN
  propLogic3ER27UTIWHRY _ _ _ Shared00.fact7DCE5OJAYXNO factUUUCTLI5LWIU («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factY2237LLX6EHR : ¬(TopologyByExample.BihomogeneousSpace (sp2OUDVRARNS5B)) :=
  propLogicHSOW4744KAQM _ _ factA3TVHRBFMJBB (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2OUDVRARNS5B)))
private theorem factGLY5R6VT4IMM : SecondCountableTopology ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOKPNDP4FG3A3 Shared00.factYVTRC3FWFYOI («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factY77Z3LVGWNOF : TopologyByExample.ScatteredSpace Unit :=
  propLogic2ONNXVYZFURY _ _ fact5PDAVUEDPEWE (fun _ ↦ «conditional_rule.ordinal-space-implies-scattered» (X := (Unit)))
private theorem factPTP365HXGWOZ : TopologyByExample.ScatteredSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ factY77Z3LVGWNOF Shared00.factMFLQE2HNUPBX («conditional_rule.sum-scattered» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factDYNTTHYKLJS5 : ¬(DiscreteTopology ((Unit) ⊕ (OnePoint (ℕ)))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factPN2FTHQXD7NN («conditional_rule.sum-discrete» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factZYPTDTW6LBFJ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2OUDVRARNS5B)) :=
  propLogic7N7EBELGY4PW _ _ _ _ _ _ _ Shared00.factLYEEXVTCGFNW factGLY5R6VT4IMM factPTP365HXGWOZ factDYNTTHYKLJS5 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factFUMSORWIWOG3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2OUDVRARNS5B)) :=
  propLogicHSOW4744KAQM _ _ factY2237LLX6EHR (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2OUDVRARNS5B)))
private theorem factK7LIGQPVBKQV : ¬(TopologyByExample.RigidSpace (sp2OUDVRARNS5B)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared00.fact35ERTFUR3A7U («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factM4ANCE7DLPTL : CompactSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factUWJ5QALIGAHT Shared00.factTLLITFECCQSB («conditional_rule.sum-compact» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factVHU7LHWXVNFZ : ¬(∃ o : LinearOrder (sp2OUDVRARNS5B), @OrderTopology (sp2OUDVRARNS5B) _ o.toPreorder) :=
  have _h981 : Nonempty ((Unit) ⊕ (OnePoint (ℕ))) := conditionLFQQM7IGXTRN
  propLogic24Q66QM3P5G6 _ _ _ _ _ Shared00.factGL3NJRTX2I7V Shared00.fact2DAQQPSB2EQA factM4ANCE7DLPTL Shared00.factORBRTPO755C3 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factMOC47B7MRGLX : TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factCQRCTFN4WQS2 Shared00.factIGRGQUIEWV2Y («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factTWXJ4LC2I3P3 : TopologyByExample.EmbeddableInRealLine (sp2OUDVRARNS5B) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.fact3HSLZOPX4KLE factMOC47B7MRGLX («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factOO4AD4BZT2Q2 : TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factT4ZJQN437INL Shared00.factTQ6OAF7PQ67I («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factWL4SHDSTA6U2 : TopologyByExample.DimAtMostOneSpace (sp2OUDVRARNS5B) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factOL5GHQGFV5EW factOO4AD4BZT2Q2 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact2L5MRBTR3HNC : TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factUTGELA6WK3LE Shared00.factAGRDPTRTZ7RO («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factQGNXZM2WQ7E6 : TopologyByExample.FiniteDimensionalSpace (sp2OUDVRARNS5B) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factSER6WPROXDCR fact2L5MRBTR3HNC («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem fact64GZKMMLQK22 : TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXBB3FB6T4XVQ Shared00.factKJGLG433DHP4 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factZCCGMZIFFR52 : TopologyByExample.CountableDimensionalSpace (sp2OUDVRARNS5B) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEHKAO3LN3XCQ fact64GZKMMLQK22 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factDMWL6I6O5FZV : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factP4XW25DR3NVD Shared00.factYXYGYFNYPN64 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factV7SJDFUH3M25 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2OUDVRARNS5B) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factJ25XQY3ORFHA factDMWL6I6O5FZV («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factE46BCMZNPCHF : TopologicalSpace.IsCompletelyMetrizableSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factCO53UPNO2S7E Shared00.factLN4MM4DWQVO4 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factIIPGIFDJH7D2 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2OUDVRARNS5B) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEBUKQLY4W6LC factE46BCMZNPCHF («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
private theorem factOJB2CBPW32HE : TopologicalSpace.SeparableSpace ((Unit) ⊕ (OnePoint (ℕ))) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOJZBE3JPJAET Shared00.fact233J6M3KDARZ («conditional_rule.sum-separable» (X := (Unit)) (Y := (OnePoint (ℕ))))
private theorem factUAZYHZVDBJRW : TopologicalSpace.SeparableSpace (sp2OUDVRARNS5B) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factYCIQSXHZHR55 factOJB2CBPW32HE («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((Unit) ⊕ (OnePoint (ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h1014 : Nonempty (ℕ → Bool) := inferInstance
  exact h1014
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionXYQKMCGT2Y7C : Nonempty ((ℕ → Bool) ⊕ (Unit)) := by
  have h1015 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h1015
  have h1013 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := inferInstance
  exact h1013
private theorem factD5CLYYI7DIAV : ¬(PreconnectedSpace (spEETOXCK73BSL)) :=
  have _h1012 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1016 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := conditionXYQKMCGT2Y7C
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factPEFSNRKGOWPD : ¬(TopologyByExample.PathPreconnectedSpace (spEETOXCK73BSL)) :=
  have _h1019 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1020 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := conditionXYQKMCGT2Y7C
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact4KJLV5ENCX6I : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Unit))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem factCPSKAXTHH2ZR : ¬(LocallyConnectedSpace (spEETOXCK73BSL)) :=
  propLogicAHF5TYLWUN4T _ _ _ fact4KJLV5ENCX6I («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factQCSTP3XDFUYZ : ¬(TopologyByExample.BiconnectedSpace (spEETOXCK73BSL)) :=
  propLogicHSOW4744KAQM _ _ factD5CLYYI7DIAV (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spEETOXCK73BSL)))
private theorem factXTL5DPK5T6CL : T1Space ((ℕ → Bool) ⊕ (Unit)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5GLI347YJ3VN Shared00.factGXCD5IOTW6PQ («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem factHX4CIKWZZXIU : T1Space (spEETOXCK73BSL) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factX7E4JT5B7UY7 factXTL5DPK5T6CL («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factLZMTGGAQGCVC : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spEETOXCK73BSL)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factNGKFLVYPHTXU : ¬(TopologyByExample.HasDispersionPoint (spEETOXCK73BSL)) :=
  propLogicNXLAYIACK4BU _ _ _ factHX4CIKWZZXIU factLZMTGGAQGCVC (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spEETOXCK73BSL)))
private theorem factF7CRGPHE3KGE : ¬(TotallyDisconnectedSpace (spEETOXCK73BSL)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factFZOAASE646TX : ¬(TotallySeparatedSpace (spEETOXCK73BSL)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factUT4QGZN4WMUI : ¬(ZeroDimensionalSpace (spEETOXCK73BSL)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factPDJHHHR3LPCX : ¬(TopologyByExample.ScatteredSpace (spEETOXCK73BSL)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact42CRUXESDCYZ («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factPTC3VO2V5C4S : ¬(DiscreteTopology (spEETOXCK73BSL)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factVLNSX7F6E644 : ¬(TopologyByExample.PunctiformSpace (spEETOXCK73BSL)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact5MUBRE5X2DI6 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Unit)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOILS73XWGSG5 Shared00.factW5C6AGMQFP6V («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact36P3MNSRSBCV : TopologyByExample.HasCountableDispersionSet (spEETOXCK73BSL) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factELSCXGGM4ND5 fact5MUBRE5X2DI6 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact4EYCYMMBO2TF : ¬(ContractibleSpace (spEETOXCK73BSL)) :=
  propLogicHSOW4744KAQM _ _ factPEFSNRKGOWPD (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spEETOXCK73BSL)))
private theorem fact4C35UXLPJKQ6 : ¬(TopologyByExample.FixedPointProperty (spEETOXCK73BSL)) :=
  propLogicBTI3WTX5LYSO _ _ factD5CLYYI7DIAV (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spEETOXCK73BSL)))
private theorem factNQT3PAQL6IJ7 : ¬(CompactSpace (spEETOXCK73BSL)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factUAQB6UEDYXP4 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTTOL2UZI6OBG factPLUE6QZGIF57 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem factVBKWRFHHGAAX : LocallyCompactSpace (spEETOXCK73BSL) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factR2WCL74NM3XT factUAQB6UEDYXP4 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factTOCHS3HFODVF : SigmaCompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factH2QKYGLQH4PR Shared00.factOWEHMMPA37ID («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem factVK2TIG3GY7EL : SigmaCompactSpace (spEETOXCK73BSL) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEFEUQ6U46UPG factTOCHS3HFODVF («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factTUYQ6A76D4VW : ¬(TopologyByExample.NowhereLocallyCompactSpace (spEETOXCK73BSL)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factMT4LNVY7BDJQ («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factFX6PMOR2MRWF : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic6HVVHUFGWDES _ _ _ Shared00.fact5DGSR5KVH76M («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact3R2LCTLNXQPE : TopologyByExample.HasIsolatedPoint (spEETOXCK73BSL) :=
  propLogicJ4VH2HYOUXGF _ _ _ factFX6PMOR2MRWF («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factZA6BOBCPPGHW : ¬(TopologyByExample.HomogeneousSpace (spEETOXCK73BSL)) :=
  have _h1073 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1074 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := conditionXYQKMCGT2Y7C
  propLogic3ER27UTIWHRY _ _ _ Shared00.fact7DCE5OJAYXNO fact4KJLV5ENCX6I («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factPQQWS6WHQMY3 : ¬(TopologyByExample.BihomogeneousSpace (spEETOXCK73BSL)) :=
  propLogicHSOW4744KAQM _ _ factZA6BOBCPPGHW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spEETOXCK73BSL)))
private theorem factH35L3T6UROHF : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factVDT2UMRDJT5N factMX2RCWVFLGQL (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem factEBWQX4TZ2R5U : TopologyByExample.CountableDenseHomogeneousSpace (spEETOXCK73BSL) :=
  propLogicILAKSUV5ZV37 _ _ _ Shared00.factQAHQQ64WXGSH factH35L3T6UROHF (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factQIN7YDVIPA3O : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spEETOXCK73BSL)) :=
  propLogicHSOW4744KAQM _ _ factPQQWS6WHQMY3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spEETOXCK73BSL)))
private theorem factSCUQDUPI73SV : ¬(TopologyByExample.RigidSpace (spEETOXCK73BSL)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared00.fact35ERTFUR3A7U («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factUEOBVZNMUDKS : CompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factD66FVHDWD7OV Shared00.factUWJ5QALIGAHT («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem factJL7TN5VTEODU : ¬(∃ o : LinearOrder (spEETOXCK73BSL), @OrderTopology (spEETOXCK73BSL) _ o.toPreorder) :=
  have _h1089 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := conditionXYQKMCGT2Y7C
  propLogic24Q66QM3P5G6 _ _ _ _ _ Shared00.factGL3NJRTX2I7V Shared00.fact2DAQQPSB2EQA factUEOBVZNMUDKS Shared00.factORBRTPO755C3 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factNLH3R5EPTV5Z : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Unit)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factO6WFHAJMKSQZ Shared00.factCQRCTFN4WQS2 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact2WRS2DUAF44Q : TopologyByExample.EmbeddableInRealLine (spEETOXCK73BSL) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.fact3HSLZOPX4KLE factNLH3R5EPTV5Z («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact2DVRYVRSJ5UV : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5VIXBCMLH6JQ Shared00.factT4ZJQN437INL («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem factGETG3YSNA2KI : TopologyByExample.DimAtMostOneSpace (spEETOXCK73BSL) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factOL5GHQGFV5EW fact2DVRYVRSJ5UV («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact6NUFEF4WKN57 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5SAU2OFNOG4O Shared00.factUTGELA6WK3LE («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact4O5QJBVX42UD : TopologyByExample.FiniteDimensionalSpace (spEETOXCK73BSL) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factSER6WPROXDCR fact6NUFEF4WKN57 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factCIU5GPJWSOKT : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZDS34OKY6BV2 Shared00.factXBB3FB6T4XVQ («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem factB5DZVSIUZFWM : TopologyByExample.CountableDimensionalSpace (spEETOXCK73BSL) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEHKAO3LN3XCQ factCIU5GPJWSOKT («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact23BOQGYSTTOZ : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factHCNIYY7Z4PX2 Shared00.factP4XW25DR3NVD («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem factAGLRYJMXCPKJ : TopologyByExample.WeaklyInfiniteDimensionalSpace (spEETOXCK73BSL) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factJ25XQY3ORFHA fact23BOQGYSTTOZ («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factZDRAZWCVUW55 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factF3TXXHE7LFMZ Shared00.factCO53UPNO2S7E («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem factJGSS3ETZRD2Y : TopologicalSpace.IsCompletelyMetrizableSpace (spEETOXCK73BSL) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEBUKQLY4W6LC factZDRAZWCVUW55 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem factWHGHZMW4XVRC : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factK6ZP6FDQYJS2 Shared00.factOJZBE3JPJAET («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem factOPDLFYGCKCC6 : TopologicalSpace.SeparableSpace (spEETOXCK73BSL) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factYCIQSXHZHR55 factWHGHZMW4XVRC («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionPDZOVKURVXCZ : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := by
  have h1122 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h1122
  have h1121 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := inferInstance
  exact h1121
private theorem factNTYGNH4PLXVM : ¬(PreconnectedSpace (sp4SAVSFTLZMF3)) :=
  have _h1120 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1123 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := conditionPDZOVKURVXCZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factT7Q2GWCOLXJT : ¬(TopologyByExample.PathPreconnectedSpace (sp4SAVSFTLZMF3)) :=
  have _h1126 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1127 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := conditionPDZOVKURVXCZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factKHWAKVRTA5QU : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact2PEDNWMUVGTY : ¬(LocallyConnectedSpace (sp4SAVSFTLZMF3)) :=
  propLogicAHF5TYLWUN4T _ _ _ factKHWAKVRTA5QU («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact6ZUAKEA7NOUN : ¬(TopologyByExample.BiconnectedSpace (sp4SAVSFTLZMF3)) :=
  propLogicHSOW4744KAQM _ _ factNTYGNH4PLXVM (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4SAVSFTLZMF3)))
private theorem factKRN32J5UWQBR : T1Space ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5GLI347YJ3VN Shared00.factG5PJV4MCKXPT («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem factSUJZDITTKNUX : T1Space (sp4SAVSFTLZMF3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factX7E4JT5B7UY7 factKRN32J5UWQBR («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact6JYUIVYUWZZK : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4SAVSFTLZMF3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factYJGTTNBQF7QH : ¬(TopologyByExample.HasDispersionPoint (sp4SAVSFTLZMF3)) :=
  propLogicNXLAYIACK4BU _ _ _ factSUJZDITTKNUX fact6JYUIVYUWZZK (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4SAVSFTLZMF3)))
private theorem factPUVVGB25WWG5 : ¬(TotallyDisconnectedSpace (sp4SAVSFTLZMF3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact23AEY3LEBJFH : ¬(TotallySeparatedSpace (sp4SAVSFTLZMF3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factWVEM23U4JNWM : ¬(ZeroDimensionalSpace (sp4SAVSFTLZMF3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factIGCQWZ2PURE5 : ¬(TopologyByExample.ScatteredSpace (sp4SAVSFTLZMF3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact42CRUXESDCYZ («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factWBQMU7MR6UQ4 : ¬(DiscreteTopology (sp4SAVSFTLZMF3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factBOWC3H3DCNAN : ¬(TopologyByExample.PunctiformSpace (sp4SAVSFTLZMF3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factCDCAYDHLIOTJ : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOILS73XWGSG5 Shared00.fact3KRTAGDIALHW («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem factPQWSNPHJUDLW : TopologyByExample.HasCountableDispersionSet (sp4SAVSFTLZMF3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factELSCXGGM4ND5 factCDCAYDHLIOTJ («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact44X75ESJ5QRW : ¬(ContractibleSpace (sp4SAVSFTLZMF3)) :=
  propLogicHSOW4744KAQM _ _ factT7Q2GWCOLXJT (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4SAVSFTLZMF3)))
private theorem factODJ6OUAJIMQT : ¬(TopologyByExample.FixedPointProperty (sp4SAVSFTLZMF3)) :=
  propLogicBTI3WTX5LYSO _ _ factNTYGNH4PLXVM (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4SAVSFTLZMF3)))
private theorem factMYGGPJEW5QBQ : ¬(CompactSpace (sp4SAVSFTLZMF3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factU34EGMF6DHN3 : LocallyCompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTTOL2UZI6OBG Shared00.fact2EQETW5VIBJO («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem factZT7H6U7DKL6E : LocallyCompactSpace (sp4SAVSFTLZMF3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factR2WCL74NM3XT factU34EGMF6DHN3 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factJLL67LB66DZU : SigmaCompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factH2QKYGLQH4PR Shared00.factC36UFTQHDI3D («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem factX4GH3WQBB6XO : SigmaCompactSpace (sp4SAVSFTLZMF3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEFEUQ6U46UPG factJLL67LB66DZU («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factWB4OKUHGG5XK : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4SAVSFTLZMF3)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factMT4LNVY7BDJQ («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factTPZIZYCAMVX7 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.fact3U4CR55TYHCD Shared00.factJWK5HB6SLX2M («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact2HDOKZ2ZUQN7 : ¬(TopologyByExample.HasIsolatedPoint (sp4SAVSFTLZMF3)) :=
  propLogicHHXNY4GWFWA3 _ _ _ Shared00.factFH3OWNN27C3T factTPZIZYCAMVX7 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factHX7F6MLTM2JM : ¬(TopologyByExample.HomogeneousSpace (sp4SAVSFTLZMF3)) :=
  have _h1180 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1181 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := conditionPDZOVKURVXCZ
  propLogic3ER27UTIWHRY _ _ _ Shared00.fact7DCE5OJAYXNO factKHWAKVRTA5QU («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factHI63KKG24JRQ : ¬(TopologyByExample.BihomogeneousSpace (sp4SAVSFTLZMF3)) :=
  propLogicHSOW4744KAQM _ _ factHX7F6MLTM2JM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4SAVSFTLZMF3)))
private theorem factZP7A3GQU7JPP : SecondCountableTopology ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factBT7MKTLRPNFQ Shared00.factMKMWRJW6O4OG («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem factQZUKAUIK767J : SecondCountableTopology (sp4SAVSFTLZMF3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factLYEEXVTCGFNW factZP7A3GQU7JPP («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact3RESG435NRP6 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (unitInterval))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factA5JIJKCBSY3V («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem factS4LCSUMSX7KE : ¬(TopologyByExample.OpenOrbitsSpace (sp4SAVSFTLZMF3)) :=
  propLogicAHF5TYLWUN4T _ _ _ fact3RESG435NRP6 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact5O3BA3WP2XYO : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4SAVSFTLZMF3)) :=
  propLogicNDFIW4KYMVYV _ _ _ factQZUKAUIK767J factS4LCSUMSX7KE (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp4SAVSFTLZMF3)))
private theorem factNLSW4H2AOINC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4SAVSFTLZMF3)) :=
  propLogicHSOW4744KAQM _ _ factHI63KKG24JRQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4SAVSFTLZMF3)))
private theorem factTKXR576YCW6X : ¬(TopologyByExample.RigidSpace (sp4SAVSFTLZMF3)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared00.fact35ERTFUR3A7U («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factS6ZBS6IA7DWT : CompactSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factD66FVHDWD7OV Shared00.fact4WUNBJAIIFDP («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem factIIMZAGVRSWFU : ¬(∃ o : LinearOrder (sp4SAVSFTLZMF3), @OrderTopology (sp4SAVSFTLZMF3) _ o.toPreorder) :=
  have _h1202 : Nonempty ((ℕ → Bool) ⊕ (unitInterval)) := conditionPDZOVKURVXCZ
  propLogic24Q66QM3P5G6 _ _ _ _ _ Shared00.factGL3NJRTX2I7V Shared00.fact2DAQQPSB2EQA factS6ZBS6IA7DWT Shared00.factORBRTPO755C3 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factQHS4FIJMCCL7 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factO6WFHAJMKSQZ Shared00.factCXLT2KSOIZ5H («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem factG644T7HZ4B36 : TopologyByExample.EmbeddableInRealLine (sp4SAVSFTLZMF3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.fact3HSLZOPX4KLE factQHS4FIJMCCL7 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact466MUJU5QKU2 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5VIXBCMLH6JQ Shared00.factDQ6VXZR7LGYD («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem factKLSFIR2RPQRN : TopologyByExample.DimAtMostOneSpace (sp4SAVSFTLZMF3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factOL5GHQGFV5EW fact466MUJU5QKU2 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factMDTWRCTYCP6F : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5SAU2OFNOG4O Shared00.factA3VAMV4VKWC2 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem factIFD5IVRGYMXY : TopologyByExample.FiniteDimensionalSpace (sp4SAVSFTLZMF3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factSER6WPROXDCR factMDTWRCTYCP6F («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factEK6R46I4USUK : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZDS34OKY6BV2 Shared00.factNRKZDHSKALHY («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem factRML4MB4NTEFQ : TopologyByExample.CountableDimensionalSpace (sp4SAVSFTLZMF3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEHKAO3LN3XCQ factEK6R46I4USUK («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factCKYLRLIDWJ2U : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factHCNIYY7Z4PX2 Shared00.factQERQMLTT6EXC («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact3QKIUOOTWIWI : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4SAVSFTLZMF3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factJ25XQY3ORFHA factCKYLRLIDWJ2U («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem factPT6WSVPVLZDU : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factF3TXXHE7LFMZ Shared00.factDRIPGJVWVZKG («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem factUQCDZFDUWF3A : TopologicalSpace.IsCompletelyMetrizableSpace (sp4SAVSFTLZMF3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEBUKQLY4W6LC factPT6WSVPVLZDU («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
private theorem fact564EADN5GKSM : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (unitInterval)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factK6ZP6FDQYJS2 Shared00.factT7JRU7IEPCOS («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (unitInterval)))
private theorem fact7POPQVIQRJFK : TopologicalSpace.SeparableSpace (sp4SAVSFTLZMF3) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factYCIQSXHZHR55 fact564EADN5GKSM («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (unitInterval))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h1235 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1235
  have h1234 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1235
    exact (inferInstance))
  exact h1234
private theorem factS3EIJEL6TKU5 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h1233 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1236 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem factX74HEFVKYWCV : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h1239 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1240 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem factOQBJHVIUZOSA : LocallyConnectedSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact7DCE5OJAYXNO Shared00.fact276S4DMEXZMQ («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem factOCDDFPDJINQD : ¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factS3EIJEL6TKU5 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem factMPCZAU43AHI5 : T1Space ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factX7E4JT5B7UY7 Shared00.factJLP57V5TYRIU («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ)))
private theorem factVMCAVJY2BHBI : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℕ)))
private theorem factUYP4HOAHNYRH : ¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ))) :=
  propLogicNXLAYIACK4BU _ _ _ factMPCZAU43AHI5 factVMCAVJY2BHBI (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact3UYXUPFMOM2J : ¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℕ)))
private theorem factQBW534QLQGDZ : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ)))
private theorem fact3DMNIYOCSHZM : ¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem factJRDPDSJHTWGE : ¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact42CRUXESDCYZ («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℕ)))
private theorem factJMKBEVJNSE7N : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ)))
private theorem factTE2XLFFX5N3W : ¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℕ)))
private theorem fact3VKRDKLDU45N : TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factELSCXGGM4ND5 Shared00.factMFQIINNMXBMT («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℕ)))
private theorem fact2GYNKVP2FA4L : ¬(ContractibleSpace ((ℝ) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factX74HEFVKYWCV (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact4YCFZPSQMD2D : ¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ factS3EIJEL6TKU5 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ) ⊕ (ℕ))))
private theorem factQBZGSOW2EXU5 : ¬(CompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem factPDWW2ELJ2AAW : LocallyCompactSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factR2WCL74NM3XT Shared00.factD6VHW4RVWGLK («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem factTGFKGKNTPO6S : SigmaCompactSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEFEUQ6U46UPG Shared00.factSEID3ZHK6EUD («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem factJ2ZGEIXE4GVO : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDT647Q4HHE2V («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem factLO6S3QDM7BWP : TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ)) :=
  propLogic6HVVHUFGWDES _ _ _ Shared00.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℕ)))
private theorem factAMP52YROIRVI : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  have _h1281 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1282 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMZQVVX55HZD _ _ _ _ _ Shared00.factNL6WZINCSBOQ Shared00.factUVHLNSEAZAAW («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem factRNNF3WRL736J : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factAMP52YROIRVI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem factDEW7IBQ3TMLS : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factQAHQQ64WXGSH Shared00.fact5KWQUD5MS5TH (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem factGRMLHB45GQ3O : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factRNNF3WRL736J (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem factR3IDZRXQUCV5 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSP3NJSIZJDEP : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1294 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h1293 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic2ONNXVYZFURY (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) Shared00.factRSWT63ZE73VV h1294
    exact h1293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBW5QZBCLRLDV : ∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1295 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℕ) ∨ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := ℕ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℕ) ∨ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder)))
    have h1292 : ∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder := propLogicFWGDZMGCRJBD (CompactSpace ℕ) (CompactSpace ℝ) (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared00.factMJN5IHBHX6WV factSP3NJSIZJDEP Shared00.factORBRTPO755C3 Shared00.factVFGF4EY7LHEF h1295
    exact h1292
private theorem fact56QFMO3N3VY4 : TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3HSLZOPX4KLE Shared00.factBT6N3LDMDCVD («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℕ)))
private theorem factPTTQCHBDHC4C : TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOL5GHQGFV5EW Shared00.factGVG62FCSBBWY («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℕ)))
private theorem factUUJIBS55DTFI : TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSER6WPROXDCR Shared00.factKKXKMMLHL6XY («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem factHYARK3QRL3EK : TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEHKAO3LN3XCQ Shared00.factVHFYU5U3RL45 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem factS56OFYG4NY5Y : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJ25XQY3ORFHA Shared00.factZSJIJK5E2GUL («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℕ)))
private theorem factGNUHORLOSBIV : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEBUKQLY4W6LC Shared00.factAYT723KE6FN7 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℕ)))
private theorem factT5FDKLUWADEZ : TopologicalSpace.SeparableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factYCIQSXHZHR55 Shared00.factDA5EWWZ2Q4L7 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionR64EMQPHMCCL : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h1313 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h1313
  have h1314 : Nonempty ℕ := conditionA2PR2OKYK3HD
  let : Nonempty ℕ := h1314
  have h1312 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h1312
private theorem fact6XVKNM462TJT : ¬(PreconnectedSpace (spBK4OOCJU74GY)) :=
  have _h1311 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1315 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factEF43RKJURSFI : ¬(TopologyByExample.PathPreconnectedSpace (spBK4OOCJU74GY)) :=
  have _h1318 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1319 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factR2XIMVJUD2IS : ¬(LocallyConnectedSpace (spBK4OOCJU74GY)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.factNBY4KUKO3JP4 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factC7CQRZPCS3YQ : ¬(TopologyByExample.BiconnectedSpace (spBK4OOCJU74GY)) :=
  propLogicHSOW4744KAQM _ _ fact6XVKNM462TJT (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spBK4OOCJU74GY)))
private theorem factK3GMJLX72ZKC : T1Space (spBK4OOCJU74GY) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factX7E4JT5B7UY7 Shared00.factK6G255DY5OYT («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factNW5WBGTYOF2R : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spBK4OOCJU74GY)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factV5D4XC6J727X : ¬(TopologyByExample.HasDispersionPoint (spBK4OOCJU74GY)) :=
  propLogicNXLAYIACK4BU _ _ _ factK3GMJLX72ZKC factNW5WBGTYOF2R (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spBK4OOCJU74GY)))
private theorem factKYIOWGJJBFOG : ¬(TotallyDisconnectedSpace (spBK4OOCJU74GY)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factEETWGPVDBMRR : ¬(TotallySeparatedSpace (spBK4OOCJU74GY)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factSD5Q3GI6S6AC : ¬(ZeroDimensionalSpace (spBK4OOCJU74GY)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factQ7TDSWSLYPSY : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1339 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1340 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact46ILDVM2TLDO : ¬(TopologyByExample.ScatteredSpace (spBK4OOCJU74GY)) :=
  propLogicAHF5TYLWUN4T _ _ _ factQ7TDSWSLYPSY («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factCEGEIJM4KEDV : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have _h1345 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMFBO3QBI4TO _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factK4RZX5QRDE76 : ¬(DiscreteTopology (spBK4OOCJU74GY)) :=
  propLogicAHF5TYLWUN4T _ _ _ factCEGEIJM4KEDV («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factXXJ3VYRIDJWI : ¬(TopologyByExample.PunctiformSpace (spBK4OOCJU74GY)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact64KG7NFBZQAV : TopologyByExample.HasCountableDispersionSet (spBK4OOCJU74GY) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factELSCXGGM4ND5 Shared00.factEQOJJX7AEJCB («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factTFWPOK25U7CK : ¬(ContractibleSpace (spBK4OOCJU74GY)) :=
  propLogicHSOW4744KAQM _ _ factEF43RKJURSFI (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spBK4OOCJU74GY)))
private theorem factOOHI5Z7FRZUD : ¬(TopologyByExample.FixedPointProperty (spBK4OOCJU74GY)) :=
  propLogicBTI3WTX5LYSO _ _ fact6XVKNM462TJT (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spBK4OOCJU74GY)))
private theorem fact3C27SWTYGO7A : ¬(CompactSpace (spBK4OOCJU74GY)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared00.fact3G5X7SHKJ2SD («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factQDZDS5J7BYNU : LocallyCompactSpace (spBK4OOCJU74GY) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factR2WCL74NM3XT Shared00.factE3LP2B6PM57H («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factMXJQXYTI23G7 : SigmaCompactSpace (spBK4OOCJU74GY) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEFEUQ6U46UPG Shared00.factRLTR7JEXYFPC («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factMAALP3RX3G2Q : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.fact3AJ6HM64QSIP Shared00.factDT647Q4HHE2V («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factCM47W75YYXHY : ¬(TopologyByExample.NowhereLocallyCompactSpace (spBK4OOCJU74GY)) :=
  propLogicAHF5TYLWUN4T _ _ _ factMAALP3RX3G2Q («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factM7LWUEDEHK2V : ¬(TopologyByExample.HasIsolatedPoint (spBK4OOCJU74GY)) :=
  propLogicHHXNY4GWFWA3 _ _ _ Shared00.factFH3OWNN27C3T Shared00.factX7RQICGJANWX («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factC6NPJMUNOJNN : ¬(TopologyByExample.HomogeneousSpace (spBK4OOCJU74GY)) :=
  have _h1369 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1370 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  propLogic3ER27UTIWHRY _ _ _ Shared00.fact7DCE5OJAYXNO Shared00.factNBY4KUKO3JP4 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factNAEV544GOLR2 : ¬(TopologyByExample.BihomogeneousSpace (spBK4OOCJU74GY)) :=
  propLogicHSOW4744KAQM _ _ factC6NPJMUNOJNN (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spBK4OOCJU74GY)))
private theorem factKQUKIKJXHUD7 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicVEBSKBEKPPNU _ _ _ _ _ Shared00.factVDT2UMRDJT5N Shared00.factRSWT63ZE73VV («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factHNTQ77LVNMZW : TopologyByExample.CountableDenseHomogeneousSpace (spBK4OOCJU74GY) :=
  propLogicILAKSUV5ZV37 _ _ _ Shared00.factQAHQQ64WXGSH factKQUKIKJXHUD7 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factT67Q452WRT7I : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spBK4OOCJU74GY)) :=
  propLogicHSOW4744KAQM _ _ factNAEV544GOLR2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spBK4OOCJU74GY)))
private theorem factP2I7J455T5AA : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h1382 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1383 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicAQEP42RROULG _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact7WGYDYP4UGKV : ¬(TopologyByExample.RigidSpace (spBK4OOCJU74GY)) :=
  propLogicJMRY2EAP4NAE _ _ _ factP2I7J455T5AA («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVJ37NTY4T3EY : ∃ o : LinearOrder (spBK4OOCJU74GY), @OrderTopology (spBK4OOCJU74GY) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1387 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (spBK4OOCJU74GY), @OrderTopology (spBK4OOCJU74GY) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := (ℕ → Bool) × (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (spBK4OOCJU74GY), @OrderTopology (spBK4OOCJU74GY) _ o.toPreorder)))
    have h1386 : ∃ o : LinearOrder (spBK4OOCJU74GY), @OrderTopology (spBK4OOCJU74GY) _ o.toPreorder := propLogicJWH4TIG4ILL7 (CompactSpace ((ℕ → Bool) × (ℕ))) (CompactSpace ℝ) (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (spBK4OOCJU74GY), @OrderTopology (spBK4OOCJU74GY) _ o.toPreorder) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) Shared00.factMJN5IHBHX6WV Shared00.factOJFNUMPB23DV Shared00.factORBRTPO755C3 Shared00.fact3G5X7SHKJ2SD h1387
    exact h1386
private theorem fact2CPTM3Y6SH7A : TopologyByExample.EmbeddableInRealLine (spBK4OOCJU74GY) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.fact3HSLZOPX4KLE Shared00.factXMNFJXYFVZZM («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factTH2VDDECU3MP : TopologyByExample.DimAtMostOneSpace (spBK4OOCJU74GY) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factOL5GHQGFV5EW Shared00.fact2DBZUBWZTTWJ («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factPAIA6CLHAJBW : TopologyByExample.FiniteDimensionalSpace (spBK4OOCJU74GY) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factSER6WPROXDCR Shared00.factOLUPXXK5LMIY («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factHGBB24PKLZ3C : TopologyByExample.CountableDimensionalSpace (spBK4OOCJU74GY) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEHKAO3LN3XCQ Shared00.factKWLNQWTXZMUU («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factXMUPNS2T2UTP : TopologyByExample.WeaklyInfiniteDimensionalSpace (spBK4OOCJU74GY) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factJ25XQY3ORFHA Shared00.factDOMPOONA24JR («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factU4ZAGGJL7UZZ : TopologicalSpace.IsCompletelyMetrizableSpace (spBK4OOCJU74GY) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factEBUKQLY4W6LC Shared00.factDHIEE6Z24UTN («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact44VXGV2MGG7H : TopologicalSpace.SeparableSpace (spBK4OOCJU74GY) :=
  propLogicKINAS5AIREAH _ _ _ Shared00.factYCIQSXHZHR55 Shared00.factCXCBKLNCSJU5 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) × (ℕ))))
-- 1100000000000100000000000000000: product(closed-infinite-broom, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (PreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)))) := ⟨factOKYNGM6VRT2T, factJFYVK7MF2FWO, fact6DMY6BRMCOBR, factWL7GRP2OQ6FL, factPIMBOBCNTRIY, factWBPP3OF773YD, factAAUE2F6V7L3M, factDBCPI737ULFD, factFECAYUDI5YMW, factLWH2OFR5C5RX, factIWPWE5VE3KPC, fact7LAJ2IDLZ6WF, factTVO6V3KCEUTD, factIDOJWVROREJ2, factN2ENT52D6JPE, factOMTBSH6CWQ5R, factEFAJTBFTXMCW, factGVSKFBNO5OFZ, factT3XPS7BOIRXH, fact4CTMOPQ63QXR, factEKCZGJSGSN75, factZVTDIXHYBV4E, factXVEQSNDAPUCZ, factSJDMERJ6UES7, fact7PRMTO5M6VMF, factN7WUNFU6BDQF, factTIS4ADJ6CXZG, factBPPFDCPFGLRD, factCLOYRZSNZCA3, fact7V6A6FZCPA4G, factP4OUDDTMV4BG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8195 : Nat).testBit i.val) :=
  Core.mk_realises 8195 (dec_true factOKYNGM6VRT2T) (dec_true factJFYVK7MF2FWO) (dec_false fact6DMY6BRMCOBR) (dec_false factWL7GRP2OQ6FL) (dec_false factPIMBOBCNTRIY) (dec_false factWBPP3OF773YD) (dec_false factAAUE2F6V7L3M) (dec_false factDBCPI737ULFD) (dec_false factFECAYUDI5YMW) (dec_false factLWH2OFR5C5RX) (dec_false factIWPWE5VE3KPC) (dec_false fact7LAJ2IDLZ6WF) (dec_false factTVO6V3KCEUTD) (dec_true factIDOJWVROREJ2) (dec_false factN2ENT52D6JPE) (dec_false factOMTBSH6CWQ5R) (dec_false factEFAJTBFTXMCW) (dec_false factGVSKFBNO5OFZ) (dec_false factT3XPS7BOIRXH) (dec_false fact4CTMOPQ63QXR) (dec_false factEKCZGJSGSN75) (dec_false factZVTDIXHYBV4E) (dec_false factXVEQSNDAPUCZ) (dec_false factSJDMERJ6UES7) (dec_false fact7PRMTO5M6VMF) (dec_false factN7WUNFU6BDQF) (dec_false factTIS4ADJ6CXZG) (dec_false factBPPFDCPFGLRD) (dec_false factCLOYRZSNZCA3) (dec_false fact7V6A6FZCPA4G) (dec_false factP4OUDDTMV4BG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8195 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedInfiniteBroom) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨factTZDMAKCWI3V5, factIM64PANC7ARY⟩, realises7⟩
-- 1110000000000100000000001000000: rigid-real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (PreconnectedSpace TopologyByExample.RigidRealPower) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower) ∧ (LocallyConnectedSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidRealPower)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower)) ∧ (¬(DiscreteTopology TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower)) ∧ (ContractibleSpace TopologyByExample.RigidRealPower) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower)) ∧ (¬(CompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(LocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(SigmaCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidRealPower)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidRealPower) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidRealPower, @OrderTopology TopologyByExample.RigidRealPower _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower)) := ⟨Shared00.factZCGSKWEGSZHV, Shared00.factYYUS5R4W7LF3, Shared00.fact2JC6ZII3BEOU, factHYZID72ZYBQ6, factXMHQHSSGPHVT, Shared00.factANPGXAWWUOK6, factRUSFUSBQG3JA, fact5QZ7VGTVUR24, factCUG2FUSD5RM5, factJS4GIGBTLERT, factZUEFUIKFHLBH, factSSMAKOEKOYGT, Shared00.factMZSPRTTZQJQL, Shared00.factM5VMMXL7MMAE, Shared00.factYEV5Q5F4WQII, Shared00.factDV54MVCRK2QE, Shared00.factOVEFNQJPGESP, Shared00.factJM52IIQFXWEG, Shared00.factOFFJMPK4Z3FG, factTLGFU7VMX2RD, factOPFJXDC53AYI, factQ64UVRFMDJOY, factB2QYYBTVTAZE, factCMV2C2C73JN3, factUQW7ZXYKPYRW, factCFHCG4QWHKCL, factKQX7WANOACE3, Shared00.factRKSCUJ3OCL6O, Shared00.fact5X32ZFH5WYPG, Shared00.factXWM4BUK3ZI7A, Shared00.factJBC4LEDDAR6J⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (TopologyByExample.RigidRealPower) = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  Core.mk_realises 16785415 (dec_true Shared00.factZCGSKWEGSZHV) (dec_true Shared00.factYYUS5R4W7LF3) (dec_true Shared00.fact2JC6ZII3BEOU) (dec_false factHYZID72ZYBQ6) (dec_false factXMHQHSSGPHVT) (dec_false Shared00.factANPGXAWWUOK6) (dec_false factRUSFUSBQG3JA) (dec_false fact5QZ7VGTVUR24) (dec_false factCUG2FUSD5RM5) (dec_false factJS4GIGBTLERT) (dec_false factZUEFUIKFHLBH) (dec_false factSSMAKOEKOYGT) (dec_false Shared00.factMZSPRTTZQJQL) (dec_true Shared00.factM5VMMXL7MMAE) (dec_false Shared00.factYEV5Q5F4WQII) (dec_false Shared00.factDV54MVCRK2QE) (dec_false Shared00.factOVEFNQJPGESP) (dec_false Shared00.factJM52IIQFXWEG) (dec_false Shared00.factOFFJMPK4Z3FG) (dec_false factTLGFU7VMX2RD) (dec_false factOPFJXDC53AYI) (dec_false factQ64UVRFMDJOY) (dec_false factB2QYYBTVTAZE) (dec_false factCMV2C2C73JN3) (dec_true factUQW7ZXYKPYRW) (dec_false factCFHCG4QWHKCL) (dec_false factKQX7WANOACE3) (dec_false Shared00.factRKSCUJ3OCL6O) (dec_false Shared00.fact5X32ZFH5WYPG) (dec_false Shared00.factXWM4BUK3ZI7A) (dec_false Shared00.factJBC4LEDDAR6J)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16785415 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidRealPower), inferInstance, ⟨Shared00.factPGLCGSRQYCOH, Shared00.factE4OOPVUDXAUW⟩, realises49⟩
-- 0010000000000000000100001000000: sum(one-point-space, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidRealPower)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) := ⟨factUJELY3I4DLYJ, factZ63J6LKFPKA3, fact33B6UA6XH4TX, factQXZO5USCF7OF, factUS2KZPPH2VRJ, fact7DPLJYYPZ24W, factMZSEIPED6R3C, factMKZHT4OBPK53, factGSXQG2662NMY, factAZUOIWZ6M6LC, factFMOEX4DFPPI2, fact7WAT6DIH6P7B, factK7IZ5ZVUOVZ4, fact3RE6LMV576JH, factRPFMCMXX7A7U, fact4NAEPBZM6OD7, factB6VFPCUE3XZA, factDFXSOK4CSTPO, factPD7CNWP5YIFE, factYWFFFKEVPLY4, factHDP5MJAEPEK4, factMZJGLR6BPBGG, fact25LOYVTJ2V3V, factGVEHEUKEHSAP, fact7S7UTUVVBINV, factCPIZ5MOYHZ45, fact4WVC3EO7VU5K, factLJUYQVAUNFPM, factKXORACBCGNM4, factLGVT6ZDNWJEZ, factCUHYE2OFHUQF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidRealPower)) = (fun i ↦ (17301508 : Nat).testBit i.val) :=
  Core.mk_realises 17301508 (dec_false factUJELY3I4DLYJ) (dec_false factZ63J6LKFPKA3) (dec_true fact33B6UA6XH4TX) (dec_false factQXZO5USCF7OF) (dec_false factUS2KZPPH2VRJ) (dec_false fact7DPLJYYPZ24W) (dec_false factMZSEIPED6R3C) (dec_false factMKZHT4OBPK53) (dec_false factGSXQG2662NMY) (dec_false factAZUOIWZ6M6LC) (dec_false factFMOEX4DFPPI2) (dec_false fact7WAT6DIH6P7B) (dec_false factK7IZ5ZVUOVZ4) (dec_false fact3RE6LMV576JH) (dec_false factRPFMCMXX7A7U) (dec_false fact4NAEPBZM6OD7) (dec_false factB6VFPCUE3XZA) (dec_false factDFXSOK4CSTPO) (dec_false factPD7CNWP5YIFE) (dec_true factYWFFFKEVPLY4) (dec_false factHDP5MJAEPEK4) (dec_false factMZJGLR6BPBGG) (dec_false fact25LOYVTJ2V3V) (dec_false factGVEHEUKEHSAP) (dec_true fact7S7UTUVVBINV) (dec_false factCPIZ5MOYHZ45) (dec_false fact4WVC3EO7VU5K) (dec_false factLJUYQVAUNFPM) (dec_false factKXORACBCGNM4) (dec_false factLGVT6ZDNWJEZ) (dec_false factCUHYE2OFHUQF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17301508 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact7OGBNFPDENXB, factH4F3LKYLQTQ3⟩, realises51⟩
-- 1000000000001010010000000001111: topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (PreconnectedSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve) ∧ (¬(CompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (SigmaCompactSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) := ⟨factR3LQWBY5QJFQ, factZEY3RQDR7ZHK, factRV2ZSS2S5ME7, factRAT3FC6YEC2O, factED6SCPHSRT6G, factZBFIZ55SAULY, factDKZNLBDGRSNP, factZUSR366BCJUX, factYSROTHJ4ANVY, factPLJW35JQXYXW, factKVX2AABZLDFV, factERCYQXIGD64D, factHBTFUQMMRHBD, factC2K7SGEJFOQF, factUU43HJKWLZ7S, factT25UA5ERG4YO, factWV6FMQMUE5MJ, factCLIVOJT7Z2EM, factY62PAPKPFZOB, fact3U37FIRSD2RQ, factBNK6HLWCEQT4, factPUNRUX47VCQC, fact4767BMBKBPAQ, factCPY7JCA447QP, factK4AZWTJ3KQCE, fact7SOTWNNPUESK, factEZV32FOMFTZ6, factVMOODXBPXBCW, factM4LL2G62E57O, factZ4SCV7OJJ754, factZUWFU7WDTDJK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow (TopologyByExample.TopologistsSineCurve) = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  Core.mk_realises 2013417473 (dec_true factR3LQWBY5QJFQ) (dec_false factZEY3RQDR7ZHK) (dec_false factRV2ZSS2S5ME7) (dec_false factRAT3FC6YEC2O) (dec_false factED6SCPHSRT6G) (dec_false factZBFIZ55SAULY) (dec_false factDKZNLBDGRSNP) (dec_false factZUSR366BCJUX) (dec_false factYSROTHJ4ANVY) (dec_false factPLJW35JQXYXW) (dec_false factKVX2AABZLDFV) (dec_false factERCYQXIGD64D) (dec_true factHBTFUQMMRHBD) (dec_false factC2K7SGEJFOQF) (dec_true factUU43HJKWLZ7S) (dec_false factT25UA5ERG4YO) (dec_false factWV6FMQMUE5MJ) (dec_true factCLIVOJT7Z2EM) (dec_false factY62PAPKPFZOB) (dec_false fact3U37FIRSD2RQ) (dec_false factBNK6HLWCEQT4) (dec_false factPUNRUX47VCQC) (dec_false fact4767BMBKBPAQ) (dec_false factCPY7JCA447QP) (dec_false factK4AZWTJ3KQCE) (dec_false fact7SOTWNNPUESK) (dec_false factEZV32FOMFTZ6) (dec_true factVMOODXBPXBCW) (dec_true factM4LL2G62E57O) (dec_true factZ4SCV7OJJ754) (dec_true factZUWFU7WDTDJK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TopologistsSineCurve), inferInstance, ⟨factDH3PRB6KSLPP, fact4LWYPHZ4LI6S⟩, realises110⟩
-- 1110000000001001110000000001111: hawaiian-earring
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (PreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring) ∧ (LocallyConnectedSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HawaiianEarring)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HawaiianEarring)) ∧ (¬(DiscreteTopology TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring) ∧ (¬(ContractibleSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring)) ∧ (CompactSpace TopologyByExample.HawaiianEarring) ∧ (LocallyCompactSpace TopologyByExample.HawaiianEarring) ∧ (SigmaCompactSpace TopologyByExample.HawaiianEarring) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HawaiianEarring)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HawaiianEarring) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HawaiianEarring) := ⟨factG6XY5FPKPTRD, factZNGIZA6GEUUJ, factG6OALNJNQXKU, factESKLQJP2TVIF, factZFUDCTUKYJUJ, factTXZDWH5AV6ZD, factSPZE2QGND3TR, factOK4AYBFI23LM, factTTQNIDTBMVUN, fact56D3LCIODK3V, factD642UOKG74A7, factC3BHPBW2Z65Z, factNY3S5Z6GF6T4, fact2X754HHF2CJR, factC2H2X2SESUM2, factYBWAJ5ULXOMU, factS3EOM3GL4IKV, factN5FCNVPLKHUR, fact75TX7G4AFBAD, factFLMDTYKE672N, factKX2ZSXAS7OYY, factOPXUXVWBXTN4, factGYIJK3HTXOJV, factCCDS4IITHKNH, fact34VDY2YYUVSJ, factOUJH2VLYZ7RI, factWTSVJBDV3S6U, factOEMPTZ3FQN4E, factWAQ54ACPE2EH, factIF4Q7TCWDUQL, factQGI5SJAAX7EF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.HawaiianEarring) = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  Core.mk_realises 2013499399 (dec_true factG6XY5FPKPTRD) (dec_true factZNGIZA6GEUUJ) (dec_true factG6OALNJNQXKU) (dec_false factESKLQJP2TVIF) (dec_false factZFUDCTUKYJUJ) (dec_false factTXZDWH5AV6ZD) (dec_false factSPZE2QGND3TR) (dec_false factOK4AYBFI23LM) (dec_false factTTQNIDTBMVUN) (dec_false fact56D3LCIODK3V) (dec_false factD642UOKG74A7) (dec_false factC3BHPBW2Z65Z) (dec_true factNY3S5Z6GF6T4) (dec_false fact2X754HHF2CJR) (dec_false factC2H2X2SESUM2) (dec_true factYBWAJ5ULXOMU) (dec_true factS3EOM3GL4IKV) (dec_true factN5FCNVPLKHUR) (dec_false fact75TX7G4AFBAD) (dec_false factFLMDTYKE672N) (dec_false factKX2ZSXAS7OYY) (dec_false factOPXUXVWBXTN4) (dec_false factGYIJK3HTXOJV) (dec_false factCCDS4IITHKNH) (dec_false fact34VDY2YYUVSJ) (dec_false factOUJH2VLYZ7RI) (dec_false factWTSVJBDV3S6U) (dec_true factOEMPTZ3FQN4E) (dec_true factWAQ54ACPE2EH) (dec_true factIF4Q7TCWDUQL) (dec_true factQGI5SJAAX7EF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499399 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HawaiianEarring), inferInstance, ⟨factAA7AS2TLCAQY, factGDGO5PXWBHW5⟩, realises120⟩
-- 0010000000001000110100100011111: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit))) ∧ (LocallyConnectedSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit))) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit)) ∧ (¬(ContractibleSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit))) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (LocallyCompactSpace (ℝ ⊕ Unit)) ∧ (SigmaCompactSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit)) := ⟨factDBY6PRG5QFYJ, factYO5K7OO6UYJN, factNCUUCPWFE5YB, factW6HX7BFTJHR2, factTSK5YDFJHTRX, fact4NPV5SNHVOC4, fact25ISFNLOIPN5, factM3SN5RYPRBPN, factATFKNSQ4VY4C, factTVVIC4FOFDOD, factB2KP4QDS4MQD, factJJXGBTJP675O, factMFJMA6SOIJLO, factNO5EIDIWSHLO, factIZVVKHPQC5MG, factPGNZBXHWEOP6, factDZVBITY6K3HA, factUXDVQONVP5FV, factQUI3TRMVQUC2, factYUN2TCJCGMRZ, factRGRRXICV6CBI, factKNP7X77PS4AT, factRDTUKPMMWG2A, factXPHQUCLEEUC2, factOJ2A6VYGELRQ, factACC65EAROD2Z, factUBCTKLLKCOM6, fact4ERJTWS3NJSM, factS5QEOEH74ITG, factLYO5IZKA3SWB, factXH37JXKRORLV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  Core.mk_realises 2085294084 (dec_false factDBY6PRG5QFYJ) (dec_false factYO5K7OO6UYJN) (dec_true factNCUUCPWFE5YB) (dec_false factW6HX7BFTJHR2) (dec_false factTSK5YDFJHTRX) (dec_false fact4NPV5SNHVOC4) (dec_false fact25ISFNLOIPN5) (dec_false factM3SN5RYPRBPN) (dec_false factATFKNSQ4VY4C) (dec_false factTVVIC4FOFDOD) (dec_false factB2KP4QDS4MQD) (dec_false factJJXGBTJP675O) (dec_true factMFJMA6SOIJLO) (dec_false factNO5EIDIWSHLO) (dec_false factIZVVKHPQC5MG) (dec_false factPGNZBXHWEOP6) (dec_true factDZVBITY6K3HA) (dec_true factUXDVQONVP5FV) (dec_false factQUI3TRMVQUC2) (dec_true factYUN2TCJCGMRZ) (dec_false factRGRRXICV6CBI) (dec_false factKNP7X77PS4AT) (dec_true factRDTUKPMMWG2A) (dec_false factXPHQUCLEEUC2) (dec_false factOJ2A6VYGELRQ) (dec_false factACC65EAROD2Z) (dec_true factUBCTKLLKCOM6) (dec_true fact4ERJTWS3NJSM) (dec_true factS5QEOEH74ITG) (dec_true factLYO5IZKA3SWB) (dec_true factXH37JXKRORLV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, ⟨fact3PX4SZO2IJEI, factX3K7KJ6GCYVF⟩, realises158⟩
-- 0010000000001000110000000111111: two-closed-rays-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) := ⟨factPQWXIH3LK5XU, factABX2ZBCZPFVQ, factTFJ2QYW4OVMR, factVVCXZNCKMOIV, fact4EV4VEPAQZDE, factP5SEZNRY6EVL, factVR7T3NA5APLR, factIUYBYMUF2OSH, factYAXA5JJNGYNQ, factVJ4HHVNI3DXQ, factOQDNJKFWRAP4, fact4G64ZUI32AK7, fact4MPERM6DRGPL, factMDTI22TAFADR, factKZ4ANGY6RFQU, fact3HSKEVY4D2DI, fact3NJWRSWETGHH, factCWFSVJMDOJ44, factCPNJ7BVIBXJF, fact3KHTDEU77HGW, factWULAR5ENEO6R, factGEDPQN7LDFC5, factYTHLWEUESRGD, factRZNXLNMEWQGH, fact7KFHBUCNA3SM, fact7KBOBBDBZED3, factHMOZ5NDTYFQ6, factVVZ7J7FMCCAR, factABGPKJG6D5J7, factCYIIYUEZGEYI, factFTUOTQ4DDOXH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.ClosedRealRaySums.Space) = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  Core.mk_realises 2114129924 (dec_false factPQWXIH3LK5XU) (dec_false factABX2ZBCZPFVQ) (dec_true factTFJ2QYW4OVMR) (dec_false factVVCXZNCKMOIV) (dec_false fact4EV4VEPAQZDE) (dec_false factP5SEZNRY6EVL) (dec_false factVR7T3NA5APLR) (dec_false factIUYBYMUF2OSH) (dec_false factYAXA5JJNGYNQ) (dec_false factVJ4HHVNI3DXQ) (dec_false factOQDNJKFWRAP4) (dec_false fact4G64ZUI32AK7) (dec_true fact4MPERM6DRGPL) (dec_false factMDTI22TAFADR) (dec_false factKZ4ANGY6RFQU) (dec_false fact3HSKEVY4D2DI) (dec_true fact3NJWRSWETGHH) (dec_true factCWFSVJMDOJ44) (dec_false factCPNJ7BVIBXJF) (dec_false fact3KHTDEU77HGW) (dec_false factWULAR5ENEO6R) (dec_false factGEDPQN7LDFC5) (dec_false factYTHLWEUESRGD) (dec_false factRZNXLNMEWQGH) (dec_false fact7KFHBUCNA3SM) (dec_true fact7KBOBBDBZED3) (dec_true factHMOZ5NDTYFQ6) (dec_true factVVZ7J7FMCCAR) (dec_true factABGPKJG6D5J7) (dec_true factCYIIYUEZGEYI) (dec_true factFTUOTQ4DDOXH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedRealRaySums.Space), inferInstance, ⟨factAZTZH5DNR62O, factLXOAVNVQX4MY⟩, realises161⟩
-- 0010000000001001110000000111111: two-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(PreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (LocallyConnectedSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval))) ∧ (¬(DiscreteTopology (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval)) ∧ (¬(ContractibleSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (unitInterval ⊕ unitInterval))) ∧ (CompactSpace (unitInterval ⊕ unitInterval)) ∧ (LocallyCompactSpace (unitInterval ⊕ unitInterval)) ∧ (SigmaCompactSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (unitInterval ⊕ unitInterval))) ∧ (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval)) := ⟨factANAKCQ2QTE2Y, factHQA5UIVTQAW7, factOOKSCZWNQAIM, fact6FSJPLEFJ5RG, factMHJNS7NZIBOM, factA4T7HMTVZYEU, factLB6UEXUWG2E2, factPFYDJMPD67SI, factSMTSV6VQK7TM, fact2VS6WH6N4HCF, factD2ZUD7QERTTY, factBUGOGJRWPEWP, factWYR3GMYBKZLY, factUS3A5Z5WPH6P, fact3H3LCD6UQUXH, factTXJCZ2WMHPEY, fact23LF3NWRJWS4, factEOYSLB5SQIAM, factFPFZKIEGL5P7, fact4GMZYMHA5ABI, factLF65HBAJWCFI, factYPZCJSNRDANQ, factDHQIGSLAB3LU, fact7PT4OGZFBFQQ, factK6TJTFDBRZSB, factTSDVCMEN3FYK, factPSLKJYO2OUCW, factEWI3FRULZDWM, factVTORTH7ASKEQ, fact6EHDT536KYOK, factWULR5P42XD7G⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (unitInterval ⊕ unitInterval) = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  Core.mk_realises 2114162692 (dec_false factANAKCQ2QTE2Y) (dec_false factHQA5UIVTQAW7) (dec_true factOOKSCZWNQAIM) (dec_false fact6FSJPLEFJ5RG) (dec_false factMHJNS7NZIBOM) (dec_false factA4T7HMTVZYEU) (dec_false factLB6UEXUWG2E2) (dec_false factPFYDJMPD67SI) (dec_false factSMTSV6VQK7TM) (dec_false fact2VS6WH6N4HCF) (dec_false factD2ZUD7QERTTY) (dec_false factBUGOGJRWPEWP) (dec_true factWYR3GMYBKZLY) (dec_false factUS3A5Z5WPH6P) (dec_false fact3H3LCD6UQUXH) (dec_true factTXJCZ2WMHPEY) (dec_true fact23LF3NWRJWS4) (dec_true factEOYSLB5SQIAM) (dec_false factFPFZKIEGL5P7) (dec_false fact4GMZYMHA5ABI) (dec_false factLF65HBAJWCFI) (dec_false factYPZCJSNRDANQ) (dec_false factDHQIGSLAB3LU) (dec_false fact7PT4OGZFBFQQ) (dec_false factK6TJTFDBRZSB) (dec_true factTSDVCMEN3FYK) (dec_true factPSLKJYO2OUCW) (dec_true factEWI3FRULZDWM) (dec_true factVTORTH7ASKEQ) (dec_true fact6EHDT536KYOK) (dec_true factWULR5P42XD7G)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162692 : Nat).testBit i.val) :=
  ⟨(unitInterval ⊕ unitInterval), inferInstance, ⟨factILCBC5PT26R3, fact4CI4WLUYZKQG⟩, realises164⟩
-- 0000000000001001110100000111111: closure-fourteen-set-example
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(DiscreteTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(ContractibleSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (LocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace)) ∧ (∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) := ⟨factSXO5AB43I5XU, factKRYMPCKTYWHP, factLDWCSMXFL3RU, factAOZGR4XHE3DB, fact6ZMN7NN3XZHK, factYM3AMKFWBXTR, factSFYEB4M7YK4E, factEH5BTNGX75ZX, factHGP6WA3O3AJZ, factJH5JOI7WHKPZ, factRLG5VB6FW4BG, factFKRDD2GJWXK7, factNXPRMLPXQH5X, fact2NU5H7GRB2CO, factBZXFUKAIPKDO, factPPBLCS2R4J6N, factG5AWB6X44H5T, factU4DILHCCAH5E, factEJHSKJFWH5VO, factFFVJUQMFW32C, factCOKZLIFA6QUM, factJSJBVKFYURHM, factROXL6UKWOGFF, factGG53NWAZHKCN, fact7KYQYBMACOWH, fact7VBWFBOO7QR7, factFGFTIR3TE3MO, factGISVFU52BUDZ, factOTVKUES6EH4I, fact6PRBSIEOTOQN, factKH3PJITRMG6P⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow (TopologyByExample.ClosureComplementSubsets.ClosureSpace) = (fun i ↦ (2114686976 : Nat).testBit i.val) :=
  Core.mk_realises 2114686976 (dec_false factSXO5AB43I5XU) (dec_false factKRYMPCKTYWHP) (dec_false factLDWCSMXFL3RU) (dec_false factAOZGR4XHE3DB) (dec_false fact6ZMN7NN3XZHK) (dec_false factYM3AMKFWBXTR) (dec_false factSFYEB4M7YK4E) (dec_false factEH5BTNGX75ZX) (dec_false factHGP6WA3O3AJZ) (dec_false factJH5JOI7WHKPZ) (dec_false factRLG5VB6FW4BG) (dec_false factFKRDD2GJWXK7) (dec_true factNXPRMLPXQH5X) (dec_false fact2NU5H7GRB2CO) (dec_false factBZXFUKAIPKDO) (dec_true factPPBLCS2R4J6N) (dec_true factG5AWB6X44H5T) (dec_true factU4DILHCCAH5E) (dec_false factEJHSKJFWH5VO) (dec_true factFFVJUQMFW32C) (dec_false factCOKZLIFA6QUM) (dec_false factJSJBVKFYURHM) (dec_false factROXL6UKWOGFF) (dec_false factGG53NWAZHKCN) (dec_false fact7KYQYBMACOWH) (dec_true fact7VBWFBOO7QR7) (dec_true factFGFTIR3TE3MO) (dec_true factGISVFU52BUDZ) (dec_true factOTVKUES6EH4I) (dec_true fact6PRBSIEOTOQN) (dec_true factKH3PJITRMG6P)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosureComplementSubsets.ClosureSpace), inferInstance, ⟨factYITZVSKEND66, factS2X6EVUBUNIN⟩, realises172⟩
-- 0000000000001000000100100111111: sum(baire-space, real-line-plus-point)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) := ⟨factLLUESAY24SEY, factQM7GBYMCW73A, factJOI3GTAAL7ZA, fact2TMGL66ZQTEU, factBTUKT3NGL3GT, factM5EDCFCSQ5XD, fact56RV4GG4XBN3, factIBRMXTS5NIGE, factQ2TCFKRUMRNR, factYOK476BNLDVS, factFU3E2NL4ECKF, factBIBULZXZ2WIG, factG2QCVMGXAD2N, factYDYQDYFK2ZU2, fact33GPQDHWXF6R, fact2252OSKZLBHN, factQZ44TBE2URTH, factG6RGRZFP7JOP, fact6J3SV4MGFNZB, factOYTKPPS5FFWJ, factX62K7Y7MQURZ, factDHVABIIWXUZU, factII4VKZB4HY7A, factKXOLFY4Q5OC6, factWNBIYKDL2ZTA, factQO6SIFPWRXYM, factEJ4QODXCPLFT, factWXBQVJH5KDZF, fact5REAX7WPJ6JW, factGTUGYAUA3XIP, factLUA7UDRCSU47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  Core.mk_realises 2118651904 (dec_false factLLUESAY24SEY) (dec_false factQM7GBYMCW73A) (dec_false factJOI3GTAAL7ZA) (dec_false fact2TMGL66ZQTEU) (dec_false factBTUKT3NGL3GT) (dec_false factM5EDCFCSQ5XD) (dec_false fact56RV4GG4XBN3) (dec_false factIBRMXTS5NIGE) (dec_false factQ2TCFKRUMRNR) (dec_false factYOK476BNLDVS) (dec_false factFU3E2NL4ECKF) (dec_false factBIBULZXZ2WIG) (dec_true factG2QCVMGXAD2N) (dec_false factYDYQDYFK2ZU2) (dec_false fact33GPQDHWXF6R) (dec_false fact2252OSKZLBHN) (dec_false factQZ44TBE2URTH) (dec_false factG6RGRZFP7JOP) (dec_false fact6J3SV4MGFNZB) (dec_true factOYTKPPS5FFWJ) (dec_false factX62K7Y7MQURZ) (dec_false factDHVABIIWXUZU) (dec_true factII4VKZB4HY7A) (dec_false factKXOLFY4Q5OC6) (dec_false factWNBIYKDL2ZTA) (dec_true factQO6SIFPWRXYM) (dec_true factEJ4QODXCPLFT) (dec_true factWXBQVJH5KDZF) (dec_true fact5REAX7WPJ6JW) (dec_true factGTUGYAUA3XIP) (dec_true factLUA7UDRCSU47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), inferInstance, ⟨fact2XWDKZC6MN5K, factLUYIUQNN5BN2⟩, realises178⟩
-- 1110000000000001110000000000111: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × unitInterval)) ∧ (LocallyConnectedSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × unitInterval))) ∧ (¬(TotallyDisconnectedSpace (Circle × unitInterval))) ∧ (¬(TotallySeparatedSpace (Circle × unitInterval))) ∧ (¬(ZeroDimensionalSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × unitInterval))) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × unitInterval))) ∧ (¬(ContractibleSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × unitInterval))) ∧ (CompactSpace (Circle × unitInterval)) ∧ (LocallyCompactSpace (Circle × unitInterval)) ∧ (SigmaCompactSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(∃ o : LinearOrder (Circle × unitInterval), @OrderTopology (Circle × unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × unitInterval)) := ⟨factPBVHPKIU4UIR, fact3MF2PTUECTEE, factAXWW6XADYPZ7, factCD6DEE6FCGJZ, factVD6JSFZSMB7T, factLGUY7PWXATEW, factSOG7BMYIJ3UQ, factR4LJZUCV6ZKY, factDID4HKXPTMJP, factTFYEWKHJGUS2, factVHBR5MCFZ5AJ, factMIYIFANATVGZ, factDZAGH3IYIOVK, factXABSNSHUOLIE, factT4YOMQGEXAWJ, factFAFCU67425EM, factMN6AM77UNZDY, fact2WU2X6PBGR2V, factWKU3SFYY4UWC, fact5MFRNPFVCK63, factDLRY25YRGWL5, factZRUOTPVXFVGF, fact3HJN4DT7BPR7, factZT3V626TFATM, factKRQ4HBG2PRVP, factM6AMCEM543PK, fact5ZU3OHZQ4DXV, factCGNHSP4ATBH2, factAGWW4G6YADTV, factUUF2DFX7E4XH, factWWUY6MCMVRAP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (1879277575 : Nat).testBit i.val) :=
  Core.mk_realises 1879277575 (dec_true factPBVHPKIU4UIR) (dec_true fact3MF2PTUECTEE) (dec_true factAXWW6XADYPZ7) (dec_false factCD6DEE6FCGJZ) (dec_false factVD6JSFZSMB7T) (dec_false factLGUY7PWXATEW) (dec_false factSOG7BMYIJ3UQ) (dec_false factR4LJZUCV6ZKY) (dec_false factDID4HKXPTMJP) (dec_false factTFYEWKHJGUS2) (dec_false factVHBR5MCFZ5AJ) (dec_false factMIYIFANATVGZ) (dec_false factDZAGH3IYIOVK) (dec_false factXABSNSHUOLIE) (dec_false factT4YOMQGEXAWJ) (dec_true factFAFCU67425EM) (dec_true factMN6AM77UNZDY) (dec_true fact2WU2X6PBGR2V) (dec_false factWKU3SFYY4UWC) (dec_false fact5MFRNPFVCK63) (dec_false factDLRY25YRGWL5) (dec_false factZRUOTPVXFVGF) (dec_false fact3HJN4DT7BPR7) (dec_false factZT3V626TFATM) (dec_false factKRQ4HBG2PRVP) (dec_false factM6AMCEM543PK) (dec_false fact5ZU3OHZQ4DXV) (dec_false factCGNHSP4ATBH2) (dec_true factAGWW4G6YADTV) (dec_true factUUF2DFX7E4XH) (dec_true factWWUY6MCMVRAP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277575 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, ⟨factQ4ELNGA45CVM, factDKELHJR4QY3V⟩, realises191⟩
-- 0000000000001000110100000011111: sum(real-line, sum(one-point-space, one-point-compactification(discrete-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (¬(PreconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))), @OrderTopology ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ))))) := ⟨factEDDF6SMJGC7T, factZH2S4JJAG5V3, factVP4WKCRGFTPH, factPL6VA4ZXAFTQ, factRUM56FE7PP7D, factP5CH6Z74B3LM, fact6J5FGMNIKFJG, fact54KVCNBH46HI, factS5J7DLZRBMLW, factECR7INQJQEDU, factUT44CV57GQ2K, factODU3LJVNVCAO, fact3FXN3QMTWF2M, factITMOFGZ4SPPN, factQGKCD3MAELNW, factX6AK3DXKND27, factWH4QG75YJ5AQ, factZZNMMEIL5LFR, factHK7EZLHHDLHT, factXZE55BFCBDZP, factA3TVHRBFMJBB, factY2237LLX6EHR, factZYPTDTW6LBFJ, factFUMSORWIWOG3, factK7LIGQPVBKQV, factVHU7LHWXVNFZ, factTWXJ4LC2I3P3, factWL4SHDSTA6U2, factQGNXZM2WQ7E6, factZCCGMZIFFR52, factV7SJDFUH3M25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))) = (fun i ↦ (2081099776 : Nat).testBit i.val) :=
  Core.mk_realises 2081099776 (dec_false factEDDF6SMJGC7T) (dec_false factZH2S4JJAG5V3) (dec_false factVP4WKCRGFTPH) (dec_false factPL6VA4ZXAFTQ) (dec_false factRUM56FE7PP7D) (dec_false factP5CH6Z74B3LM) (dec_false fact6J5FGMNIKFJG) (dec_false fact54KVCNBH46HI) (dec_false factS5J7DLZRBMLW) (dec_false factECR7INQJQEDU) (dec_false factUT44CV57GQ2K) (dec_false factODU3LJVNVCAO) (dec_true fact3FXN3QMTWF2M) (dec_false factITMOFGZ4SPPN) (dec_false factQGKCD3MAELNW) (dec_false factX6AK3DXKND27) (dec_true factWH4QG75YJ5AQ) (dec_true factZZNMMEIL5LFR) (dec_false factHK7EZLHHDLHT) (dec_true factXZE55BFCBDZP) (dec_false factA3TVHRBFMJBB) (dec_false factY2237LLX6EHR) (dec_false factZYPTDTW6LBFJ) (dec_false factFUMSORWIWOG3) (dec_false factK7LIGQPVBKQV) (dec_false factVHU7LHWXVNFZ) (dec_true factTWXJ4LC2I3P3) (dec_true factWL4SHDSTA6U2) (dec_true factQGNXZM2WQ7E6) (dec_true factZCCGMZIFFR52) (dec_true factV7SJDFUH3M25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2081099776 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((Unit) ⊕ (OnePoint (ℕ)))), inferInstance, ⟨factIIPGIFDJH7D2, factUAZYHZVDBJRW⟩, realises214⟩
-- 0000000000001000110100100011111: sum(real-line, sum(cantor-set, one-point-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) := ⟨factD5CLYYI7DIAV, factPEFSNRKGOWPD, factCPSKAXTHH2ZR, factQCSTP3XDFUYZ, factNGKFLVYPHTXU, factLZMTGGAQGCVC, factF7CRGPHE3KGE, factFZOAASE646TX, factUT4QGZN4WMUI, factPDJHHHR3LPCX, factPTC3VO2V5C4S, factVLNSX7F6E644, fact36P3MNSRSBCV, fact4EYCYMMBO2TF, fact4C35UXLPJKQ6, factNQT3PAQL6IJ7, factVBKWRFHHGAAX, factVK2TIG3GY7EL, factTUYQ6A76D4VW, fact3R2LCTLNXQPE, factZA6BOBCPPGHW, factPQQWS6WHQMY3, factEBWQX4TZ2R5U, factQIN7YDVIPA3O, factSCUQDUPI73SV, factJL7TN5VTEODU, fact2WRS2DUAF44Q, factGETG3YSNA2KI, fact4O5QJBVX42UD, factB5DZVSIUZFWM, factAGLRYJMXCPKJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))) = (fun i ↦ (2085294080 : Nat).testBit i.val) :=
  Core.mk_realises 2085294080 (dec_false factD5CLYYI7DIAV) (dec_false factPEFSNRKGOWPD) (dec_false factCPSKAXTHH2ZR) (dec_false factQCSTP3XDFUYZ) (dec_false factNGKFLVYPHTXU) (dec_false factLZMTGGAQGCVC) (dec_false factF7CRGPHE3KGE) (dec_false factFZOAASE646TX) (dec_false factUT4QGZN4WMUI) (dec_false factPDJHHHR3LPCX) (dec_false factPTC3VO2V5C4S) (dec_false factVLNSX7F6E644) (dec_true fact36P3MNSRSBCV) (dec_false fact4EYCYMMBO2TF) (dec_false fact4C35UXLPJKQ6) (dec_false factNQT3PAQL6IJ7) (dec_true factVBKWRFHHGAAX) (dec_true factVK2TIG3GY7EL) (dec_false factTUYQ6A76D4VW) (dec_true fact3R2LCTLNXQPE) (dec_false factZA6BOBCPPGHW) (dec_false factPQQWS6WHQMY3) (dec_true factEBWQX4TZ2R5U) (dec_false factQIN7YDVIPA3O) (dec_false factSCUQDUPI73SV) (dec_false factJL7TN5VTEODU) (dec_true fact2WRS2DUAF44Q) (dec_true factGETG3YSNA2KI) (dec_true fact4O5QJBVX42UD) (dec_true factB5DZVSIUZFWM) (dec_true factAGLRYJMXCPKJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2085294080 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))), inferInstance, ⟨factJGSS3ETZRD2Y, factOPDLFYGCKCC6⟩, realises215⟩
-- 0000000000001000110000000011111: sum(real-line, sum(cantor-set, unit-interval))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval)))) := ⟨factNTYGNH4PLXVM, factT7Q2GWCOLXJT, fact2PEDNWMUVGTY, fact6ZUAKEA7NOUN, factYJGTTNBQF7QH, fact6JYUIVYUWZZK, factPUVVGB25WWG5, fact23AEY3LEBJFH, factWVEM23U4JNWM, factIGCQWZ2PURE5, factWBQMU7MR6UQ4, factBOWC3H3DCNAN, factPQWSNPHJUDLW, fact44X75ESJ5QRW, factODJ6OUAJIMQT, factMYGGPJEW5QBQ, factZT7H6U7DKL6E, factX4GH3WQBB6XO, factWB4OKUHGG5XK, fact2HDOKZ2ZUQN7, factHX7F6MLTM2JM, factHI63KKG24JRQ, fact5O3BA3WP2XYO, factNLSW4H2AOINC, factTKXR576YCW6X, factIIMZAGVRSWFU, factG644T7HZ4B36, factKLSFIR2RPQRN, factIFD5IVRGYMXY, factRML4MB4NTEFQ, fact3QKIUOOTWIWI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))) = (fun i ↦ (2080575488 : Nat).testBit i.val) :=
  Core.mk_realises 2080575488 (dec_false factNTYGNH4PLXVM) (dec_false factT7Q2GWCOLXJT) (dec_false fact2PEDNWMUVGTY) (dec_false fact6ZUAKEA7NOUN) (dec_false factYJGTTNBQF7QH) (dec_false fact6JYUIVYUWZZK) (dec_false factPUVVGB25WWG5) (dec_false fact23AEY3LEBJFH) (dec_false factWVEM23U4JNWM) (dec_false factIGCQWZ2PURE5) (dec_false factWBQMU7MR6UQ4) (dec_false factBOWC3H3DCNAN) (dec_true factPQWSNPHJUDLW) (dec_false fact44X75ESJ5QRW) (dec_false factODJ6OUAJIMQT) (dec_false factMYGGPJEW5QBQ) (dec_true factZT7H6U7DKL6E) (dec_true factX4GH3WQBB6XO) (dec_false factWB4OKUHGG5XK) (dec_false fact2HDOKZ2ZUQN7) (dec_false factHX7F6MLTM2JM) (dec_false factHI63KKG24JRQ) (dec_false fact5O3BA3WP2XYO) (dec_false factNLSW4H2AOINC) (dec_false factTKXR576YCW6X) (dec_false factIIMZAGVRSWFU) (dec_true factG644T7HZ4B36) (dec_true factKLSFIR2RPQRN) (dec_true factIFD5IVRGYMXY) (dec_true factRML4MB4NTEFQ) (dec_true fact3QKIUOOTWIWI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080575488 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (unitInterval))), inferInstance, ⟨factUQCDZFDUWF3A, fact7POPQVIQRJFK⟩, realises216⟩
-- 0010000000001000110100100111111: sum(real-line, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness218 : (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ (ℕ)), @OrderTopology ((ℝ) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (ℕ))) := ⟨factS3EIJEL6TKU5, factX74HEFVKYWCV, factOQBJHVIUZOSA, factOCDDFPDJINQD, factUYP4HOAHNYRH, factVMCAVJY2BHBI, fact3UYXUPFMOM2J, factQBW534QLQGDZ, fact3DMNIYOCSHZM, factJRDPDSJHTWGE, factJMKBEVJNSE7N, factTE2XLFFX5N3W, fact3VKRDKLDU45N, fact2GYNKVP2FA4L, fact4YCFZPSQMD2D, factQBZGSOW2EXU5, factPDWW2ELJ2AAW, factTGFKGKNTPO6S, factJ2ZGEIXE4GVO, factLO6S3QDM7BWP, factAMP52YROIRVI, factRNNF3WRL736J, factDEW7IBQ3TMLS, factGRMLHB45GQ3O, factR3IDZRXQUCV5, factBW5QZBCLRLDV, fact56QFMO3N3VY4, factPTTQCHBDHC4C, factUUJIBS55DTFI, factHYARK3QRL3EK, factS56OFYG4NY5Y⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises218 : Core.studyRow ((ℝ) ⊕ (ℕ)) = (fun i ↦ (2118848516 : Nat).testBit i.val) :=
  Core.mk_realises 2118848516 (dec_false factS3EIJEL6TKU5) (dec_false factX74HEFVKYWCV) (dec_true factOQBJHVIUZOSA) (dec_false factOCDDFPDJINQD) (dec_false factUYP4HOAHNYRH) (dec_false factVMCAVJY2BHBI) (dec_false fact3UYXUPFMOM2J) (dec_false factQBW534QLQGDZ) (dec_false fact3DMNIYOCSHZM) (dec_false factJRDPDSJHTWGE) (dec_false factJMKBEVJNSE7N) (dec_false factTE2XLFFX5N3W) (dec_true fact3VKRDKLDU45N) (dec_false fact2GYNKVP2FA4L) (dec_false fact4YCFZPSQMD2D) (dec_false factQBZGSOW2EXU5) (dec_true factPDWW2ELJ2AAW) (dec_true factTGFKGKNTPO6S) (dec_false factJ2ZGEIXE4GVO) (dec_true factLO6S3QDM7BWP) (dec_false factAMP52YROIRVI) (dec_false factRNNF3WRL736J) (dec_true factDEW7IBQ3TMLS) (dec_false factGRMLHB45GQ3O) (dec_false factR3IDZRXQUCV5) (dec_true factBW5QZBCLRLDV) (dec_true fact56QFMO3N3VY4) (dec_true factPTTQCHBDHC4C) (dec_true factUUJIBS55DTFI) (dec_true factHYARK3QRL3EK) (dec_true factS56OFYG4NY5Y)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118848516 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ)), inferInstance, ⟨factGNUHORLOSBIV, factT5FDKLUWADEZ⟩, realises218⟩
-- 0000000000001000110000100111111: sum(real-line, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨fact6XVKNM462TJT, factEF43RKJURSFI, factR2XIMVJUD2IS, factC7CQRZPCS3YQ, factV5D4XC6J727X, factNW5WBGTYOF2R, factKYIOWGJJBFOG, factEETWGPVDBMRR, factSD5Q3GI6S6AC, fact46ILDVM2TLDO, factK4RZX5QRDE76, factXXJ3VYRIDJWI, fact64KG7NFBZQAV, factTFWPOK25U7CK, factOOHI5Z7FRZUD, fact3C27SWTYGO7A, factQDZDS5J7BYNU, factMXJQXYTI23G7, factCM47W75YYXHY, factM7LWUEDEHK2V, factC6NPJMUNOJNN, factNAEV544GOLR2, factHNTQ77LVNMZW, factT67Q452WRT7I, fact7WGYDYP4UGKV, factVJ37NTY4T3EY, fact2CPTM3Y6SH7A, factTH2VDDECU3MP, factPAIA6CLHAJBW, factHGBB24PKLZ3C, factXMUPNS2T2UTP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2118324224 : Nat).testBit i.val) :=
  Core.mk_realises 2118324224 (dec_false fact6XVKNM462TJT) (dec_false factEF43RKJURSFI) (dec_false factR2XIMVJUD2IS) (dec_false factC7CQRZPCS3YQ) (dec_false factV5D4XC6J727X) (dec_false factNW5WBGTYOF2R) (dec_false factKYIOWGJJBFOG) (dec_false factEETWGPVDBMRR) (dec_false factSD5Q3GI6S6AC) (dec_false fact46ILDVM2TLDO) (dec_false factK4RZX5QRDE76) (dec_false factXXJ3VYRIDJWI) (dec_true fact64KG7NFBZQAV) (dec_false factTFWPOK25U7CK) (dec_false factOOHI5Z7FRZUD) (dec_false fact3C27SWTYGO7A) (dec_true factQDZDS5J7BYNU) (dec_true factMXJQXYTI23G7) (dec_false factCM47W75YYXHY) (dec_false factM7LWUEDEHK2V) (dec_false factC6NPJMUNOJNN) (dec_false factNAEV544GOLR2) (dec_true factHNTQ77LVNMZW) (dec_false factT67Q452WRT7I) (dec_false fact7WGYDYP4UGKV) (dec_true factVJ37NTY4T3EY) (dec_true fact2CPTM3Y6SH7A) (dec_true factTH2VDDECU3MP) (dec_true factPAIA6CLHAJBW) (dec_true factHGBB24PKLZ3C) (dec_true factXMUPNS2T2UTP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118324224 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨factU4ZAGGJL7UZZ, fact44VXGV2MGG7H⟩, realises220⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
