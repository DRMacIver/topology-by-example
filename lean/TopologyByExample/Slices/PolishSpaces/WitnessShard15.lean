/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared01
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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.DiscreteNat
import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SuslinCantorCone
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
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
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
import TopologyByExample.Theorems.DenseFilterExpansion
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.OrderCountablyMetacompact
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
public import TopologyByExample.Theorems.PolishSpacesProperties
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
private noncomputable abbrev spVB44VGBS3TC6 := TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)
private noncomputable abbrev spBK4DKWFQ5CDG := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)
private noncomputable abbrev spU72OM5E27KIY := (ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)
private noncomputable abbrev spLFT56E6AATFK := (ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev spPTDHDALPKFK5 := (ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)
private noncomputable abbrev spWVO55GVNCON5 := (TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev sp4XLUAV3H3GFH := (TopologyByExample.SineInsertionConstruction.Space) × (ℕ)
private noncomputable abbrev spQOEPAG5TC3QS := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)
private noncomputable abbrev spTQ7QWEGU2GKJ := (ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)
private noncomputable abbrev spX4BPJGU5D4AC := ((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev spMCPY5RLKSZK2 := (ℕ → Bool) × (TopologyByExample.RigidSquare)
private noncomputable abbrev spMUEF7UA67D2F := (ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp7GSYA7H4IW6F := (ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))
private noncomputable abbrev spHVXUD3IPB3VP := (OnePoint (ℕ)) ⊕ (ℕ → unitInterval)
private noncomputable abbrev spAPYDCNQKBWQX := (ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))
private noncomputable abbrev spW364AFJCROPQ := (ℕ → Bool) ⊕ (ℕ → unitInterval)
private theorem fact4Y6NCOAQEAI2 : ¬(TopologyByExample.HomogeneousSpace (spLFT56E6AATFK)) :=
  propLogicNBUBIG26CRZ5 _ _ _ Shared01.factXVWYKYBW2HVL Shared01.factFVXMEBFS2ICB (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (spLFT56E6AATFK)) (h2 := h2))
private theorem factF3HLLBAW4WCE : ¬(TopologyByExample.BihomogeneousSpace (spLFT56E6AATFK)) :=
  propLogicHSOW4744KAQM _ _ fact4Y6NCOAQEAI2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spLFT56E6AATFK)))
private theorem factTL3CFGYTMUTG : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spLFT56E6AATFK)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ Shared01.fact5WNBKGRVZXCZ Shared01.factIYIDMNLJPXLY Shared01.factSG6OVWARWEIJ Shared01.factEIJ2DJ74UAWH (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spLFT56E6AATFK)))
private theorem factKF23GZ7XD7F7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spLFT56E6AATFK)) :=
  propLogicHSOW4744KAQM _ _ factF3HLLBAW4WCE (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spLFT56E6AATFK)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAMBQH76BDV23 : Nonempty (ℕ → unitInterval) := by
  have h10 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHVMGW7HRRZW2 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h12 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h12
private theorem factK2K2BONE5AWW : ¬(∃ o : LinearOrder (spLFT56E6AATFK), @OrderTopology (spLFT56E6AATFK) _ o.toPreorder) :=
  have _h11 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h13 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared01.factEL2EPMZAK7SA Shared01.fact4CGH4JKYOKJ2 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factPNGV6Y6CD7OH : T1Space (ℕ → unitInterval) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factG5PJV4MCKXPT («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem factS6X4URLIQ47C : T1Space (spHVXUD3IPB3VP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factP72PPWU4RBKB factPNGV6Y6CD7OH («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factQPSMBFFCGXED : TopologyByExample.HasIsolatedPoint (spHVXUD3IPB3VP) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factH77ULC77DMHQ («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factJVJPC5CUYOLI : ¬(DiscreteTopology (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factYWXVSCYXAMHD («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factL565HFAFNFHF : ¬(Subsingleton (spHVXUD3IPB3VP)) :=
  propLogicBTI3WTX5LYSO _ _ factJVJPC5CUYOLI (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spHVXUD3IPB3VP)))
private theorem fact5KPJU42FLWAT : ¬(PreconnectedSpace (spHVXUD3IPB3VP)) :=
  propLogicDJLSPIFNL3YJ _ _ _ _ factS6X4URLIQ47C factQPSMBFFCGXED factL565HFAFNFHF (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (spHVXUD3IPB3VP)))
private theorem factDAI5BD34DYE4 : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents ((spHVXUD3IPB3VP))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2NOGPH557VSM («conditional_rule.sum-open-path-components» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factSYGXCKHLZHYL : ¬(TopologyByExample.PathPreconnectedSpace (spHVXUD3IPB3VP)) :=
  propLogicBTI3WTX5LYSO _ _ factDAI5BD34DYE4 (fun _ ↦ «conditional_rule.path-connected-implies-open-path-components» (X := (spHVXUD3IPB3VP)))
private theorem factUACPNGO2GCSN : ¬(LocallyConnectedSpace (spHVXUD3IPB3VP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIEUOMISJKKDM («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factLUQ3MGYDVKS7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF3RVZ2P4MIDJ («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factV24VDDYRZ4BF : ¬(TopologyByExample.BiconnectedSpace (spHVXUD3IPB3VP)) :=
  propLogicNXLAYIACK4BU _ _ _ factS6X4URLIQ47C factLUQ3MGYDVKS7 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (spHVXUD3IPB3VP)))
private theorem factBHG7IU24HHSG : ¬(TopologyByExample.HasCountableDispersionSet (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTJBMSXPZJS33 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact7JRIXCIR6GEO : ¬(TopologyByExample.HasDispersionPoint (spHVXUD3IPB3VP)) :=
  propLogicBTI3WTX5LYSO _ _ factBHG7IU24HHSG (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spHVXUD3IPB3VP)))
private theorem factH2OTX6S6TC75 : ¬(TotallyDisconnectedSpace (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2KPDKFJQFP3S («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factQREFBYTWD2UY : ¬(TotallySeparatedSpace (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQI3NFMB45YZB («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factFAYAHEJB4XWY : ¬(ZeroDimensionalSpace (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKA4WW5HVOKBN («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factNEIOAVXNZ4EE : ¬(TopologyByExample.ScatteredSpace (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJ36ZVPYVQGZI («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factDBCVSZK6DZNG : ¬(TopologyByExample.PunctiformSpace (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF7PKZBPFNEF5 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factOVARDVSEDBPF : ¬(ContractibleSpace (spHVXUD3IPB3VP)) :=
  propLogicHSOW4744KAQM _ _ factSYGXCKHLZHYL (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spHVXUD3IPB3VP)))
private theorem fact6W4E5YZLY7LU : ¬(TopologyByExample.FixedPointProperty (spHVXUD3IPB3VP)) :=
  propLogicBTI3WTX5LYSO _ _ fact5KPJU42FLWAT (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spHVXUD3IPB3VP)))
private theorem factSHZRXAI7J4EK : CompactSpace (spHVXUD3IPB3VP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTLLITFECCQSB Shared01.factEL2EPMZAK7SA («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factKFFNCVYFKWFI : LocallyCompactSpace (spHVXUD3IPB3VP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factH7343SK6NUTW Shared01.factARPEQTBSRJEB («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factKHNIVD3QNKE7 : SigmaCompactSpace (spHVXUD3IPB3VP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factA3X2JY4JT74H Shared01.factYRAJRO6SDM3F («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factRCE2BJERAQAV : ¬(TopologyByExample.NowhereLocallyCompactSpace (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQ5ECNQGK56BM («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact4BZR2ERRDJJS : ¬(TopologyByExample.HomogeneousSpace (spHVXUD3IPB3VP)) :=
  propLogicU2O2CJ4MUWNQ _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factH77ULC77DMHQ Shared01.factYWXVSCYXAMHD («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factDKSNQSXEJKOI : ¬(TopologyByExample.BihomogeneousSpace (spHVXUD3IPB3VP)) :=
  propLogicHSOW4744KAQM _ _ fact4BZR2ERRDJJS (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spHVXUD3IPB3VP)))
private theorem factNFS3KLMKJ4DR : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spHVXUD3IPB3VP)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared01.factYVTRC3FWFYOI Shared01.factS5GX4FV7JWLI Shared01.factMFLQE2HNUPBX Shared01.factPN2FTHQXD7NN («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factQ272KD2GQV4P : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spHVXUD3IPB3VP)) :=
  propLogicHSOW4744KAQM _ _ factDKSNQSXEJKOI (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spHVXUD3IPB3VP)))
private theorem fact7VWIM47ZD5IR : ¬(TopologyByExample.RigidSpace (spHVXUD3IPB3VP)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact72APRJYHN4C3 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factCWZWPEQKOTW3 : ¬(∃ o : LinearOrder (spHVXUD3IPB3VP), @OrderTopology (spHVXUD3IPB3VP) _ o.toPreorder) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared01.factTLLITFECCQSB Shared01.factEL2EPMZAK7SA Shared01.fact4CGH4JKYOKJ2 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factLP5CXJJLUXYM : ¬(TopologyByExample.EmbeddableInRealLine (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5RKWKV5355FK («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact7OHIXV4ORNLP : ¬(TopologyByExample.DimAtMostOneSpace (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIYGJA6MDKTFW («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact5VOFBB6XAGU4 : ¬(TopologyByExample.FiniteDimensionalSpace (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF3W4W6S3WKGI («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem fact7KADVCE7JOIZ : ¬(TopologyByExample.CountableDimensionalSpace (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factO2N2KQGDDZQF («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factCG2RSO24KNK4 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spHVXUD3IPB3VP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJLYLL7HX5NB5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factJVYZBUJJUDKF : TopologicalSpace.IsCompletelyMetrizableSpace (spHVXUD3IPB3VP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factLN4MM4DWQVO4 Shared01.factOZOYN7CDL3EK («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
private theorem factPEI3XWTBUTNF : TopologicalSpace.SeparableSpace (spHVXUD3IPB3VP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact233J6M3KDARZ Shared01.factJXJGZP5NLAMX («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h92 : Nonempty (ℕ → Bool) := inferInstance
  exact h92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h95 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h95
  have h94 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h95
    exact (inferInstance))
  exact h94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionR64EMQPHMCCL : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h93 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h93
  have h96 : Nonempty ℕ := conditionA2PR2OKYK3HD
  let : Nonempty ℕ := h96
  have h91 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h91
private theorem factKQMDI6CYTBEG : ¬(PreconnectedSpace (spMUEF7UA67D2F)) :=
  have _h90 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h97 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact7HUUUWOFOTBB : ¬(TopologyByExample.PathPreconnectedSpace (spMUEF7UA67D2F)) :=
  have _h100 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h101 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factGBHHI62UNY6V : ¬(LocallyConnectedSpace (spMUEF7UA67D2F)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factNBY4KUKO3JP4 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factW33P7RRM5UTF : ¬(TopologyByExample.BiconnectedSpace (spMUEF7UA67D2F)) :=
  propLogicHSOW4744KAQM _ _ factKQMDI6CYTBEG (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spMUEF7UA67D2F)))
private theorem factAXIRQUXK3ZVQ : ¬(TopologyByExample.HasCountableDispersionSet (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factTJBMSXPZJS33 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factP6RACV6HCARV : ¬(TopologyByExample.HasDispersionPoint (spMUEF7UA67D2F)) :=
  propLogicBTI3WTX5LYSO _ _ factAXIRQUXK3ZVQ (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spMUEF7UA67D2F)))
private theorem factA6TX7AXVJGR3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factF3RVZ2P4MIDJ («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact7CQCVBX7R5R3 : ¬(TotallyDisconnectedSpace (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact2KPDKFJQFP3S («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factKA675476T56J : ¬(TotallySeparatedSpace (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQI3NFMB45YZB («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factAN3NVFW6C37L : ¬(ZeroDimensionalSpace (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factKA4WW5HVOKBN («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact4UQWEOS7LOVH : ¬(TopologyByExample.ScatteredSpace (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factJ36ZVPYVQGZI («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact2LLHWW4OLRVN : ¬(DiscreteTopology (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factYWXVSCYXAMHD («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factPURSKFJS2ESQ : ¬(TopologyByExample.PunctiformSpace (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factF7PKZBPFNEF5 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factTE3LCMUH6I6W : ¬(ContractibleSpace (spMUEF7UA67D2F)) :=
  propLogicHSOW4744KAQM _ _ fact7HUUUWOFOTBB (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spMUEF7UA67D2F)))
private theorem factXXYHJBWYKIBP : ¬(TopologyByExample.FixedPointProperty (spMUEF7UA67D2F)) :=
  propLogicBTI3WTX5LYSO _ _ factKQMDI6CYTBEG (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spMUEF7UA67D2F)))
private theorem fact6UGJJHPQ3HSC : ¬(CompactSpace (spMUEF7UA67D2F)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact3G5X7SHKJ2SD («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factAY76WY3Q2BRX : LocallyCompactSpace (spMUEF7UA67D2F) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factARPEQTBSRJEB Shared01.factE3LP2B6PM57H («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factN2XTJTGAYKGF : SigmaCompactSpace (spMUEF7UA67D2F) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factYRAJRO6SDM3F Shared01.factRLTR7JEXYFPC («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factVMOMNNN5FEYH : ¬(TopologyByExample.NowhereLocallyCompactSpace (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQ5ECNQGK56BM («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factHDZCA4F2DFMC : ¬(TopologyByExample.HasIsolatedPoint (spMUEF7UA67D2F)) :=
  propLogicHHXNY4GWFWA3 _ _ _ Shared01.factP3LUBKOVAP6F Shared01.factX7RQICGJANWX («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factOJGXB5A6ROY4 : ¬(TopologyByExample.HomogeneousSpace (spMUEF7UA67D2F)) :=
  have _h140 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h141 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  propLogic3ER27UTIWHRY _ _ _ Shared01.factNQDZCFWX5QJK Shared01.factNBY4KUKO3JP4 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factNSYECQ2G2ZPH : ¬(TopologyByExample.BihomogeneousSpace (spMUEF7UA67D2F)) :=
  propLogicHSOW4744KAQM _ _ factOJGXB5A6ROY4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spMUEF7UA67D2F)))
private theorem factBLF5GA53O7YG : TopologyByExample.CountableDenseHomogeneousSpace (spMUEF7UA67D2F) :=
  propLogicILAKSUV5ZV37 _ _ _ Shared01.factGR4MK4YAUWN7 Shared01.factKQUKIKJXHUD7 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factYLARBCKX6FSC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spMUEF7UA67D2F)) :=
  propLogicHSOW4744KAQM _ _ factNSYECQ2G2ZPH (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spMUEF7UA67D2F)))
private theorem fact7VSC36ZDSPN3 : ¬(TopologyByExample.RigidSpace (spMUEF7UA67D2F)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared01.fact72APRJYHN4C3 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factIRGXHH2QIWAC : ¬(TopologyByExample.LocallyOrderableSpace (spMUEF7UA67D2F)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared01.factZUWJIQY3SYHL («conditional_rule.sum-locally-orderable-reflects» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLJ56MKW473WZ : ¬(∃ o : LinearOrder (spMUEF7UA67D2F), @OrderTopology (spMUEF7UA67D2F) _ o.toPreorder) := by
  have h154 : (∃ o : LinearOrder (spMUEF7UA67D2F), @OrderTopology (spMUEF7UA67D2F) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (spMUEF7UA67D2F)) := by
    clear * -
    let X : Type _ := spMUEF7UA67D2F
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (spMUEF7UA67D2F))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (spMUEF7UA67D2F))
  have h151 : ¬(∃ o : LinearOrder (spMUEF7UA67D2F), @OrderTopology (spMUEF7UA67D2F) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (spMUEF7UA67D2F), @OrderTopology (spMUEF7UA67D2F) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (spMUEF7UA67D2F)) factIRGXHH2QIWAC h154
  exact h151
private theorem factZDPRP3XS6VV6 : ¬(TopologyByExample.EmbeddableInRealLine (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact5RKWKV5355FK («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factHKVCBYEVGTU2 : ¬(TopologyByExample.DimAtMostOneSpace (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factIYGJA6MDKTFW («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact2GRLXWM3G244 : ¬(TopologyByExample.FiniteDimensionalSpace (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factF3W4W6S3WKGI («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factIYRME7I4GIHC : ¬(TopologyByExample.CountableDimensionalSpace (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factO2N2KQGDDZQF («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factQKTJLKZRV2ME : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spMUEF7UA67D2F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factJLYLL7HX5NB5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factIAAQZ6XPZBY4 : TopologicalSpace.IsCompletelyMetrizableSpace (spMUEF7UA67D2F) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factOZOYN7CDL3EK Shared01.factDHIEE6Z24UTN («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factHW5DNYSITOXI : TopologicalSpace.SeparableSpace (spMUEF7UA67D2F) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factJXJGZP5NLAMX Shared01.factCXCBKLNCSJU5 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factI7VHKREFCDF7 : ¬(PreconnectedSpace (spW364AFJCROPQ)) :=
  have _h170 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h171 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact5EKL6OVLVMAF : ¬(TopologyByExample.PathPreconnectedSpace (spW364AFJCROPQ)) :=
  have _h174 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h175 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factNFUGFH2P6M2I : ¬(LocallyConnectedSpace (spW364AFJCROPQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factXGWHNDTTRXTC : ¬(TopologyByExample.BiconnectedSpace (spW364AFJCROPQ)) :=
  propLogicHSOW4744KAQM _ _ factI7VHKREFCDF7 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spW364AFJCROPQ)))
private theorem factNNNKR7VUUNKI : ¬(TopologyByExample.HasCountableDispersionSet (spW364AFJCROPQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTJBMSXPZJS33 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factZ6DTDL4OG4IZ : ¬(TopologyByExample.HasDispersionPoint (spW364AFJCROPQ)) :=
  propLogicBTI3WTX5LYSO _ _ factNNNKR7VUUNKI (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spW364AFJCROPQ)))
private theorem fact7G7LNIAO4HTD : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spW364AFJCROPQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF3RVZ2P4MIDJ («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factIF7WHB55B6YW : ¬(TotallyDisconnectedSpace (spW364AFJCROPQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2KPDKFJQFP3S («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factFYZIKY6S55OJ : ¬(TotallySeparatedSpace (spW364AFJCROPQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQI3NFMB45YZB («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact7LZ2FN5E4GPR : ¬(ZeroDimensionalSpace (spW364AFJCROPQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKA4WW5HVOKBN («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact4RJYQZCSNCHB : ¬(TopologyByExample.ScatteredSpace (spW364AFJCROPQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factNTQ75VD2TDZX : ¬(DiscreteTopology (spW364AFJCROPQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factDX3G5SPKMDKP : ¬(TopologyByExample.PunctiformSpace (spW364AFJCROPQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF7PKZBPFNEF5 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factJEGNFSUGL44X : ¬(ContractibleSpace (spW364AFJCROPQ)) :=
  propLogicHSOW4744KAQM _ _ fact5EKL6OVLVMAF (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spW364AFJCROPQ)))
private theorem factB262AGXUPAET : ¬(TopologyByExample.FixedPointProperty (spW364AFJCROPQ)) :=
  propLogicBTI3WTX5LYSO _ _ factI7VHKREFCDF7 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spW364AFJCROPQ)))
private theorem factQUVSP3KO3K4L : CompactSpace (spW364AFJCROPQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factD66FVHDWD7OV Shared01.factEL2EPMZAK7SA («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factMTGWD6EVKSAU : LocallyCompactSpace (spW364AFJCROPQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTTOL2UZI6OBG Shared01.factARPEQTBSRJEB («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factWKUVW7Y74NGO : SigmaCompactSpace (spW364AFJCROPQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factH2QKYGLQH4PR Shared01.factYRAJRO6SDM3F («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factRFUDEBD6L6PM : ¬(TopologyByExample.NowhereLocallyCompactSpace (spW364AFJCROPQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact3TJQJ6OUMXFN : ¬(TopologyByExample.HasIsolatedPoint (spW364AFJCROPQ)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.fact3U4CR55TYHCD Shared01.factP3LUBKOVAP6F («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factECSM7RWK4KKV : ¬(TopologyByExample.HomogeneousSpace (spW364AFJCROPQ)) :=
  have _h214 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h215 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  propLogicTFPEMK7M3Q2Y _ _ _ Shared01.factZ66TQWN3CUB6 Shared01.factNQDZCFWX5QJK («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factGGF4MNPFCCJQ : ¬(TopologyByExample.BihomogeneousSpace (spW364AFJCROPQ)) :=
  propLogicHSOW4744KAQM _ _ factECSM7RWK4KKV (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spW364AFJCROPQ)))
private theorem factSANTPKM34PO7 : TopologyByExample.CountableDenseHomogeneousSpace (spW364AFJCROPQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factVDT2UMRDJT5N Shared01.factGR4MK4YAUWN7 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factSHXUJ53PQILI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spW364AFJCROPQ)) :=
  propLogicHSOW4744KAQM _ _ factGGF4MNPFCCJQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spW364AFJCROPQ)))
private theorem factED4QZEZQBJ4Z : ¬(TopologyByExample.RigidSpace (spW364AFJCROPQ)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factNTAET5JYBYSH : ¬(∃ o : LinearOrder (spW364AFJCROPQ), @OrderTopology (spW364AFJCROPQ) _ o.toPreorder) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factEL2EPMZAK7SA Shared01.fact4CGH4JKYOKJ2 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factNNGRACOUDP7I : ¬(TopologyByExample.EmbeddableInRealLine (spW364AFJCROPQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5RKWKV5355FK («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factK6WTGZEH2RVF : ¬(TopologyByExample.DimAtMostOneSpace (spW364AFJCROPQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIYGJA6MDKTFW («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factSUPOW225UJ5X : ¬(TopologyByExample.FiniteDimensionalSpace (spW364AFJCROPQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF3W4W6S3WKGI («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem fact72K3SQXAZLNN : ¬(TopologyByExample.CountableDimensionalSpace (spW364AFJCROPQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factO2N2KQGDDZQF («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factRNQFCP7WYQO3 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spW364AFJCROPQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJLYLL7HX5NB5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factIBWEVUU3XFJH : TopologicalSpace.IsCompletelyMetrizableSpace (spW364AFJCROPQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.factOZOYN7CDL3EK («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
private theorem factCXURSANGXSRG : TopologicalSpace.SeparableSpace (spW364AFJCROPQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factJXJGZP5NLAMX («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL2R646VZEX5J : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := by
  have h244 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h244
  have h243 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  exact h243
private theorem factVJBZITNNLUSV : ¬(PreconnectedSpace (sp7GSYA7H4IW6F)) :=
  have _h242 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h245 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factIJEBJUT64FRX : ¬(TopologyByExample.PathPreconnectedSpace (sp7GSYA7H4IW6F)) :=
  have _h248 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h249 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact465TE6HFX35A : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factN5SOV2SLXXBG : ¬(LocallyConnectedSpace (sp7GSYA7H4IW6F)) :=
  propLogicAHF5TYLWUN4T _ _ _ fact465TE6HFX35A («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factS7E4SHNNP23R : ¬(TopologyByExample.BiconnectedSpace (sp7GSYA7H4IW6F)) :=
  propLogicHSOW4744KAQM _ _ factVJBZITNNLUSV (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7GSYA7H4IW6F)))
private theorem factADUT5D4ZSBZB : ¬(TopologyByExample.HasCountableDispersionSet (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factTJBMSXPZJS33 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factT3C4X7ADMLOB : ¬(TopologyByExample.HasDispersionPoint (sp7GSYA7H4IW6F)) :=
  propLogicBTI3WTX5LYSO _ _ factADUT5D4ZSBZB (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7GSYA7H4IW6F)))
private theorem factNU3LKPJVIYMN : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factF3RVZ2P4MIDJ («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact5WBS7JGZVYVF : ¬(TotallyDisconnectedSpace (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact2KPDKFJQFP3S («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact6H4YQN3EAGPQ : ¬(TotallySeparatedSpace (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQI3NFMB45YZB («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factPDXYUWB2WKMD : ¬(ZeroDimensionalSpace (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factKA4WW5HVOKBN («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factBMNAKXYFUGJ4 : ¬(TopologyByExample.ScatteredSpace (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factJ36ZVPYVQGZI («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factXOVSR5CJUWYO : ¬(DiscreteTopology (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factYWXVSCYXAMHD («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact7W36PSMOCS2W : ¬(TopologyByExample.PunctiformSpace (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factF7PKZBPFNEF5 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factKUE3POOXJHI7 : ¬(ContractibleSpace (sp7GSYA7H4IW6F)) :=
  propLogicHSOW4744KAQM _ _ factIJEBJUT64FRX (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7GSYA7H4IW6F)))
private theorem factUT2OAJOWZRZC : ¬(TopologyByExample.FixedPointProperty (sp7GSYA7H4IW6F)) :=
  propLogicBTI3WTX5LYSO _ _ factVJBZITNNLUSV (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7GSYA7H4IW6F)))
private theorem factSUKWDB4SKV4D : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factX6H2FKCWKJMZ : ¬(CompactSpace (sp7GSYA7H4IW6F)) :=
  propLogicAHF5TYLWUN4T _ _ _ factSUKWDB4SKV4D («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factY4BPNAGF6XZL : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTTOL2UZI6OBG Shared01.factD6VHW4RVWGLK («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factLGMBF3APAGHE : LocallyCompactSpace (sp7GSYA7H4IW6F) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factARPEQTBSRJEB factY4BPNAGF6XZL («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factG66A6Z3PRNCO : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factH2QKYGLQH4PR Shared01.factSEID3ZHK6EUD («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factKX7TZ23NEZUR : SigmaCompactSpace (sp7GSYA7H4IW6F) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factYRAJRO6SDM3F factG66A6Z3PRNCO («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factN6DVC2BNVC2H : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQ5ECNQGK56BM («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factRWN65DZ5Z2L4 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factFEHEXQSMAEQF : TopologyByExample.HasIsolatedPoint (sp7GSYA7H4IW6F) :=
  propLogicJ4VH2HYOUXGF _ _ _ factRWN65DZ5Z2L4 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factO2X7P3E3PJ77 : ¬(TopologyByExample.HomogeneousSpace (sp7GSYA7H4IW6F)) :=
  have _h298 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h299 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  propLogic3ER27UTIWHRY _ _ _ Shared01.factNQDZCFWX5QJK fact465TE6HFX35A («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factOGJ23URC5GGT : ¬(TopologyByExample.BihomogeneousSpace (sp7GSYA7H4IW6F)) :=
  propLogicHSOW4744KAQM _ _ factO2X7P3E3PJ77 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7GSYA7H4IW6F)))
private theorem factINZF2DEMNNX7 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factVDT2UMRDJT5N Shared01.fact5KWQUD5MS5TH (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factKJJ47MGVTAUO : TopologyByExample.CountableDenseHomogeneousSpace (sp7GSYA7H4IW6F) :=
  propLogicILAKSUV5ZV37 _ _ _ Shared01.factGR4MK4YAUWN7 factINZF2DEMNNX7 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factW4HHWMYRTFX7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7GSYA7H4IW6F)) :=
  propLogicHSOW4744KAQM _ _ factOGJ23URC5GGT (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7GSYA7H4IW6F)))
private theorem fact3SJ77PU25UJQ : ¬(TopologyByExample.RigidSpace (sp7GSYA7H4IW6F)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared01.fact72APRJYHN4C3 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factPJII2YHVNCVF : ¬(TopologyByExample.LocallyOrderableSpace (sp7GSYA7H4IW6F)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared01.factZUWJIQY3SYHL («conditional_rule.sum-locally-orderable-reflects» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWIS26HVVGNI4 : ¬(∃ o : LinearOrder (sp7GSYA7H4IW6F), @OrderTopology (sp7GSYA7H4IW6F) _ o.toPreorder) := by
  have h314 : (∃ o : LinearOrder (sp7GSYA7H4IW6F), @OrderTopology (sp7GSYA7H4IW6F) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (sp7GSYA7H4IW6F)) := by
    clear * -
    let X : Type _ := sp7GSYA7H4IW6F
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (sp7GSYA7H4IW6F))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (sp7GSYA7H4IW6F))
  have h311 : ¬(∃ o : LinearOrder (sp7GSYA7H4IW6F), @OrderTopology (sp7GSYA7H4IW6F) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (sp7GSYA7H4IW6F), @OrderTopology (sp7GSYA7H4IW6F) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (sp7GSYA7H4IW6F)) factPJII2YHVNCVF h314
  exact h311
private theorem fact7JSW2OBZCLDS : ¬(TopologyByExample.EmbeddableInRealLine (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact5RKWKV5355FK («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factEO2DW4OCR5V5 : ¬(TopologyByExample.DimAtMostOneSpace (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factIYGJA6MDKTFW («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factRWGKJWZRQBUN : ¬(TopologyByExample.FiniteDimensionalSpace (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factF3W4W6S3WKGI («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factILJXA2IDXMRZ : ¬(TopologyByExample.CountableDimensionalSpace (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factO2N2KQGDDZQF («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factY5TLBZXMZNKG : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7GSYA7H4IW6F)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factJLYLL7HX5NB5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact5GSDMTWT664V : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.factAYT723KE6FN7 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factFBQR3BQL4OL2 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7GSYA7H4IW6F) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factOZOYN7CDL3EK fact5GSDMTWT664V («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factO6GCY7QBHPJC : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factDA5EWWZ2Q4L7 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact7SRAJQ77LOUX : TopologicalSpace.SeparableSpace (sp7GSYA7H4IW6F) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factJXJGZP5NLAMX factO6GCY7QBHPJC («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWM6LWWO56NMX : Nonempty TopologyByExample.RigidSquare := by
  have h335 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  exact h335
private theorem factAWO7OLON7G3A : ¬(PreconnectedSpace (spX4BPJGU5D4AC)) :=
  have _h334 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  have _h336 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factOPURLCDQ5Z3Y : ¬(TopologyByExample.PathPreconnectedSpace (spX4BPJGU5D4AC)) :=
  have _h339 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  have _h340 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factPSJXIUG3GEGQ : ¬(LocallyConnectedSpace (spX4BPJGU5D4AC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNBY4KUKO3JP4 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factX7TCTSQ2TAKT : ¬(TopologyByExample.BiconnectedSpace (spX4BPJGU5D4AC)) :=
  propLogicHSOW4744KAQM _ _ factAWO7OLON7G3A (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spX4BPJGU5D4AC)))
private theorem factIORQXHOY2PVL : ¬(TopologyByExample.HasCountableDispersionSet (spX4BPJGU5D4AC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factGMTBGSIZPCZE («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factZFU43TYGMLEH : ¬(TopologyByExample.HasDispersionPoint (spX4BPJGU5D4AC)) :=
  propLogicBTI3WTX5LYSO _ _ factIORQXHOY2PVL (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spX4BPJGU5D4AC)))
private theorem factEPFXTI4LXTR6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spX4BPJGU5D4AC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBZIXS7P5OS2R («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factCYIVLV7B5JQH : ¬(TotallyDisconnectedSpace (spX4BPJGU5D4AC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact23LAGY4GUXUY («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factUGPAQFJLJNVH : ¬(TotallySeparatedSpace (spX4BPJGU5D4AC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXSHB6T3VCXDS («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factV4SHUURJGYSD : ¬(ZeroDimensionalSpace (spX4BPJGU5D4AC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJWOUX7XWTHEB («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factB6KT5OTHPHNE : ¬(TopologyByExample.ScatteredSpace (spX4BPJGU5D4AC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQ7TDSWSLYPSY («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factXEPQ7EYFUTXN : ¬(DiscreteTopology (spX4BPJGU5D4AC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCEGEIJM4KEDV («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factNSB23CNOSDIB : ¬(TopologyByExample.PunctiformSpace (spX4BPJGU5D4AC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factN72QGPLBZWXQ («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact2KBIUHP5HQ3K : ¬(ContractibleSpace (spX4BPJGU5D4AC)) :=
  propLogicHSOW4744KAQM _ _ factOPURLCDQ5Z3Y (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spX4BPJGU5D4AC)))
private theorem fact5NK7ZQPF74S7 : ¬(TopologyByExample.FixedPointProperty (spX4BPJGU5D4AC)) :=
  propLogicBTI3WTX5LYSO _ _ factAWO7OLON7G3A (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spX4BPJGU5D4AC)))
private theorem factON4LAAHA5TBF : ¬(CompactSpace (spX4BPJGU5D4AC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3G5X7SHKJ2SD («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact4LYWLCGA62ZQ : LocallyCompactSpace (spX4BPJGU5D4AC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factE3LP2B6PM57H Shared01.factPGHJYHMYAZJO («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factFR3JOHQ4N225 : SigmaCompactSpace (spX4BPJGU5D4AC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factRLTR7JEXYFPC Shared01.factKX45VQAOYXSO («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factBSCOQL76B4CT : ¬(TopologyByExample.NowhereLocallyCompactSpace (spX4BPJGU5D4AC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMAALP3RX3G2Q («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factMEO4TABQCB4Q : ¬(TopologyByExample.HasIsolatedPoint (spX4BPJGU5D4AC)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factX7RQICGJANWX Shared01.factPK5SQBJWZM3G («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWKMCAYL74ZIN : Nontrivial TopologyByExample.RigidSquare := by
  have h380 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  exact h380
private theorem factGYFEBPF7XOFS : ¬(TopologyByExample.HomogeneousSpace (spX4BPJGU5D4AC)) :=
  have _h379 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  have _h381 : Nontrivial TopologyByExample.RigidSquare := conditionWKMCAYL74ZIN
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared01.factYMNPQ3AVDKK4 Shared01.factSZHDPGU4N6ZX («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factDOR6ECQB65F5 : ¬(TopologyByExample.BihomogeneousSpace (spX4BPJGU5D4AC)) :=
  propLogicHSOW4744KAQM _ _ factGYFEBPF7XOFS (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spX4BPJGU5D4AC)))
private theorem factOIDJZVIXKOSM : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spX4BPJGU5D4AC)) :=
  have _h386 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  have _h387 : Nontrivial TopologyByExample.RigidSquare := conditionWKMCAYL74ZIN
  propLogicHN4M3KRVQ3P3 _ _ _ _ _ _ _ _ _ _ _ Shared01.factCXCBKLNCSJU5 Shared01.fact6PRJAVDBNA2P Shared01.factYMNPQ3AVDKK4 Shared01.factSZHDPGU4N6ZX Shared01.factRZLCEUUYAKTS («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factITX2DYOX3JW5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spX4BPJGU5D4AC)) :=
  propLogicHSOW4744KAQM _ _ factDOR6ECQB65F5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spX4BPJGU5D4AC)))
private theorem factFCFHNBTOENKO : ¬(TopologyByExample.RigidSpace (spX4BPJGU5D4AC)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factP2I7J455T5AA («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factA7DR5MYJYMVJ : SecondCountableTopology (spX4BPJGU5D4AC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact62JSLGRCZCB7 Shared01.factTE6CO62U5L7J («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact5BWJ62WINKXP : ¬(TopologyByExample.EmbeddableInRealLine (spX4BPJGU5D4AC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHDIPKDJR7POB («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVQI2NHRWEV2W : ¬(∃ o : LinearOrder (spX4BPJGU5D4AC), @OrderTopology (spX4BPJGU5D4AC) _ o.toPreorder) := by
  have h398 : (SecondCountableTopology (spX4BPJGU5D4AC)) → (∃ o : LinearOrder (spX4BPJGU5D4AC), @OrderTopology (spX4BPJGU5D4AC) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spX4BPJGU5D4AC)) := by
    clear * -
    let X : Type _ := spX4BPJGU5D4AC
    intro h1 h2
    let : SecondCountableTopology (spX4BPJGU5D4AC) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spX4BPJGU5D4AC))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spX4BPJGU5D4AC))
  have h393 : ¬(∃ o : LinearOrder (spX4BPJGU5D4AC), @OrderTopology (spX4BPJGU5D4AC) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spX4BPJGU5D4AC)) (∃ o : LinearOrder (spX4BPJGU5D4AC), @OrderTopology (spX4BPJGU5D4AC) _ o.toPreorder) (SecondCountableTopology (spX4BPJGU5D4AC)) factA7DR5MYJYMVJ fact5BWJ62WINKXP h398
  exact h393
private theorem factQMSP6T4IREM3 : ¬(TopologyByExample.DimAtMostOneSpace (spX4BPJGU5D4AC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXSQCGGVWBCWI («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem fact3IGSE5LIERQF : TopologyByExample.FiniteDimensionalSpace (spX4BPJGU5D4AC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factOLUPXXK5LMIY Shared01.factJLCILHQU55O2 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factBLYV7ME5WRYS : TopologyByExample.CountableDimensionalSpace (spX4BPJGU5D4AC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKWLNQWTXZMUU Shared01.fact2YPTSUVSKELW («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factNXTSG6LO3PHW : TopologyByExample.WeaklyInfiniteDimensionalSpace (spX4BPJGU5D4AC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDOMPOONA24JR Shared01.factZUPP5U53HMLQ («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factB3ROKDNANQOA : TopologicalSpace.IsCompletelyMetrizableSpace (spX4BPJGU5D4AC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDHIEE6Z24UTN Shared01.factHN6K5S4OXV2G («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factKT55YJFL6M7R : TopologicalSpace.SeparableSpace (spX4BPJGU5D4AC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factCXCBKLNCSJU5 Shared01.fact6PRJAVDBNA2P («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.RigidSquare)))
private theorem factXSVDHSTX5TPS : ¬(PreconnectedSpace (spMCPY5RLKSZK2)) :=
  have _h412 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h413 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact23GHAIB2QO5U : ¬(TopologyByExample.PathPreconnectedSpace (spMCPY5RLKSZK2)) :=
  have _h416 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h417 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factU43GAX5HT2PZ («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factHJ5WGWASKSNS : ¬(LocallyConnectedSpace (spMCPY5RLKSZK2)) :=
  have _h420 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h421 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact2KC32BOPVJON : ¬(TopologyByExample.BiconnectedSpace (spMCPY5RLKSZK2)) :=
  have _h424 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h425 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicAQEP42RROULG _ _ _ Shared01.factEEBQX33CKPRJ («conditional_rule.product-biconnected-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factTNYXZICXHOUD : ¬(TopologyByExample.HasDispersionPoint (spMCPY5RLKSZK2)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factFLRVMLW33VNH («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factQ54EW5BC7O2R : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spMCPY5RLKSZK2)) :=
  have _h430 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h431 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBZIXS7P5OS2R («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact7WQIUSD45JBD : ¬(TotallyDisconnectedSpace (spMCPY5RLKSZK2)) :=
  have _h434 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h435 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact23LAGY4GUXUY («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factHH4YTAN5JJQV : ¬(TotallySeparatedSpace (spMCPY5RLKSZK2)) :=
  have _h438 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h439 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXSHB6T3VCXDS («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factSQ4OINP64DUA : ¬(ZeroDimensionalSpace (spMCPY5RLKSZK2)) :=
  have _h442 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h443 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJWOUX7XWTHEB («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factPZHFPPN6KECW : ¬(TopologyByExample.ScatteredSpace (spMCPY5RLKSZK2)) :=
  have _h446 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h447 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factVI5SFOQYH3GM : ¬(DiscreteTopology (spMCPY5RLKSZK2)) :=
  have _h450 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicFMFBO3QBI4TO _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact3ZQTBHVD5HR5 : ¬(TopologyByExample.PunctiformSpace (spMCPY5RLKSZK2)) :=
  have _h453 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h454 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factN72QGPLBZWXQ («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factSVNW55XBNETZ : ¬(TopologyByExample.HasCountableDispersionSet (spMCPY5RLKSZK2)) :=
  have _h457 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h458 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factGMTBGSIZPCZE («conditional_rule.product-has-countable-dispersion-set-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factGOJ37BW4A2DV : ¬(ContractibleSpace (spMCPY5RLKSZK2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factF6K452PFFS6X («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factKFTB3KUHZBZC : ¬(TopologyByExample.FixedPointProperty (spMCPY5RLKSZK2)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.fact5ITE72PPFH2G («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factY6VSWJ6ESWAP : CompactSpace (spMCPY5RLKSZK2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factD66FVHDWD7OV Shared01.factDM6I6SGKD7C6 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factROSGQRFJTFAZ : LocallyCompactSpace (spMCPY5RLKSZK2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factTTOL2UZI6OBG Shared01.factPGHJYHMYAZJO (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factDXU267MVMMQA : SigmaCompactSpace (spMCPY5RLKSZK2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factH2QKYGLQH4PR Shared01.factKX45VQAOYXSO (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factYGLTP2L4B3CC : ¬(TopologyByExample.NowhereLocallyCompactSpace (spMCPY5RLKSZK2)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.fact3AJ6HM64QSIP Shared01.factPWC4K7GJXNT4 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factRQ4XVR7RBMQV : ¬(TopologyByExample.HasIsolatedPoint (spMCPY5RLKSZK2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3U4CR55TYHCD («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factVBSZPLV6CBIV : ¬(TopologyByExample.HomogeneousSpace (spMCPY5RLKSZK2)) :=
  have _h475 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h476 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicS3VQRUU4ERYS _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.factSZHDPGU4N6ZX Shared01.fact5B7LAJITDEH4 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factRDK6GE3XJ3W5 : ¬(TopologyByExample.BihomogeneousSpace (spMCPY5RLKSZK2)) :=
  propLogicHSOW4744KAQM _ _ factVBSZPLV6CBIV (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spMCPY5RLKSZK2)))
private theorem factPVWNSAL6VLDW : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spMCPY5RLKSZK2)) :=
  have _h481 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h482 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicKNIQEDNPRVKS _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.factK6ZP6FDQYJS2 Shared01.factSZHDPGU4N6ZX Shared01.factTE6CO62U5L7J Shared01.fact5B7LAJITDEH4 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factVQZ3R2YQVXXV : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spMCPY5RLKSZK2)) :=
  propLogicHSOW4744KAQM _ _ factRDK6GE3XJ3W5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spMCPY5RLKSZK2)))
private theorem factL6PEFEXHVMME : ¬(TopologyByExample.RigidSpace (spMCPY5RLKSZK2)) :=
  have _h487 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h488 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factKF3PG63K2FJF : ¬(∃ o : LinearOrder (spMCPY5RLKSZK2), @OrderTopology (spMCPY5RLKSZK2) _ o.toPreorder) :=
  have _h491 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h492 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicR6F25WCI4NXW _ _ _ _ _ Shared01.factDM6I6SGKD7C6 Shared01.fact4YJUOTCGMGOU («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factR7UL6YTHOL2M : ¬(TopologyByExample.EmbeddableInRealLine (spMCPY5RLKSZK2)) :=
  have _h495 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h496 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factHDIPKDJR7POB («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factTNJRKEHMJQDR : ¬(TopologyByExample.DimAtMostOneSpace (spMCPY5RLKSZK2)) :=
  have _h499 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h500 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factXSQCGGVWBCWI («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factYD367G7ZD7SS : TopologyByExample.FiniteDimensionalSpace (spMCPY5RLKSZK2) :=
  propLogicVK7VGPMDJUC4 _ _ _ _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factGEQMZFXENIYF Shared01.factDM6I6SGKD7C6 Shared01.factJLCILHQU55O2 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factJEQHCUZBQXTO : TopologyByExample.CountableDimensionalSpace (spMCPY5RLKSZK2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factZDS34OKY6BV2 Shared01.fact2YPTSUVSKELW (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factAUQVL6MNUUDP : PerfectlyNormalSpace TopologyByExample.RigidSquare :=
  propLogic2ONNXVYZFURY _ _ Shared01.factWUZ7RHYB63P6 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidSquare)))
private theorem factHSVOOZGW5X2V : TopologyByExample.CountablyParacompactSpace TopologyByExample.RigidSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factAUQVL6MNUUDP (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RigidSquare)))
private theorem factAZMX6RIULJPG : NormalSpace (spMCPY5RLKSZK2) :=
  propLogicPMY47UV3FY42 _ _ _ _ _ _ _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factXV67EOTIOSKM Shared01.factBT7MKTLRPNFQ Shared01.factNYNLM2I2XZFZ factHSVOOZGW5X2V («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factRVM6PEUHBSWJ : TopologyByExample.WeaklyInfiniteDimensionalSpace (spMCPY5RLKSZK2) :=
  propLogicIRMZMUXRMMDI _ _ _ factAZMX6RIULJPG factYD367G7ZD7SS (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (spMCPY5RLKSZK2)))
private theorem factF5KBZFHQI3PR : TopologicalSpace.IsCompletelyMetrizableSpace (spMCPY5RLKSZK2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.factHN6K5S4OXV2G (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factAX7ABLYW43ZM : TopologicalSpace.SeparableSpace (spMCPY5RLKSZK2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.fact6PRJAVDBNA2P (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidSquare)))
private theorem factPRDY5ZN6X4NT : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare) :=
  propLogicYIQJGPURAYZR _ _ _ _ Shared01.factHN6K5S4OXV2G Shared01.fact6PRJAVDBNA2P Shared01.factGMTBGSIZPCZE (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
private theorem factR4TKHXYRHI5L : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogicHSOW4744KAQM _ _ Shared01.fact5B7LAJITDEH4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidSquare)))
private theorem factKHTX7T3A5KBV : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidSquare :=
  propLogic2ONNXVYZFURY _ _ Shared01.factLHYBP2TRZZT5 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidSquare)))
private theorem factN6PDC36R67UR : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare) :=
  propLogicPO62FX7M2V75 _ _ _ factKHTX7T3A5KBV Shared01.factNWFP2RBWVFVP (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionIH4VXX5LKQPN : Nonempty TopologyByExample.CompleteErdos := by
  have h527 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  exact h527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionR2NSMRIJRRFH : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h530 : Nonempty ℕ := conditionA2PR2OKYK3HD
  let : Nonempty ℕ := h530
  have h529 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h529
private theorem fact6QZP5VLNQYI7 : ¬(PreconnectedSpace (spWVO55GVNCON5)) :=
  have _h528 : Nonempty TopologyByExample.CompleteErdos := conditionIH4VXX5LKQPN
  have _h531 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factDPUS6UWKZ3DA : ¬(TopologyByExample.PathPreconnectedSpace (spWVO55GVNCON5)) :=
  have _h534 : Nonempty TopologyByExample.CompleteErdos := conditionIH4VXX5LKQPN
  have _h535 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factLRSZ74KRNLN5 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
private theorem factDTQI6CRHZTXY : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ factLRSZ74KRNLN5 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
private theorem factIW2V5CS7FLJT : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
private theorem factYVU7MH73ZR4V : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogicHSOW4744KAQM _ _ factIW2V5CS7FLJT (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem factZ4FIF4Q5DCI3 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic4UB2S7LKD7V7 _ _ _ factDTQI6CRHZTXY factYVU7MH73ZR4V (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
private theorem factHZRG375Q4E6N : ¬(LocallyConnectedSpace (spWVO55GVNCON5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factZ4FIF4Q5DCI3 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factGUIEZ7W7DX4J : ¬(TopologyByExample.BiconnectedSpace (spWVO55GVNCON5)) :=
  propLogicHSOW4744KAQM _ _ fact6QZP5VLNQYI7 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spWVO55GVNCON5)))
private theorem factZUMXBSSSH3B4 : ¬(TopologyByExample.HasDispersionPoint (spWVO55GVNCON5)) :=
  propLogicBTI3WTX5LYSO _ _ factGUIEZ7W7DX4J (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spWVO55GVNCON5)))
private theorem factSNRIEUCJEJWH : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic2ONNXVYZFURY _ _ factDTQI6CRHZTXY (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
private theorem fact2BLBL2STOP5H : TopologyByExample.TotallyPathDisconnectedSpace (spWVO55GVNCON5) :=
  propLogicKINAS5AIREAH _ _ _ factSNRIEUCJEJWH Shared01.factVWOYLOAGXUM6 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factMXUQ6F4VQL7W : TotallyDisconnectedSpace (spWVO55GVNCON5) :=
  propLogicKINAS5AIREAH _ _ _ factDTQI6CRHZTXY Shared01.factOSRRHYEQXR2J («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factGPFTS3KF23NX : TotallySeparatedSpace (spWVO55GVNCON5) :=
  propLogicKINAS5AIREAH _ _ _ factLRSZ74KRNLN5 Shared01.factCBQ7TFXV7OEG («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factCA4VAQC5F2VQ : ¬(ZeroDimensionalSpace (spWVO55GVNCON5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factIW2V5CS7FLJT («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factYF7BEMTEIO6M : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
private theorem factXEY2VGCOCJNM : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic2ONNXVYZFURY _ _ factYF7BEMTEIO6M (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
private theorem fact2VLLYFB4N466 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogicYBXLQPAK6EFF _ _ _ factXEY2VGCOCJNM factIW2V5CS7FLJT (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem factFY4WKHBGM734 : ¬(TopologyByExample.ScatteredSpace (spWVO55GVNCON5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ fact2VLLYFB4N466 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact74UUZ62TYPHF : ¬(DiscreteTopology (spWVO55GVNCON5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factYVU7MH73ZR4V («conditional_rule.sum-discrete» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact2YOLV4B4J2B3 : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ factDTQI6CRHZTXY (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.CompleteErdos)))
private theorem factCGSQHU4I2YNG : TopologyByExample.PunctiformSpace (spWVO55GVNCON5) :=
  propLogicKINAS5AIREAH _ _ _ fact2YOLV4B4J2B3 Shared01.fact6EMHM6R5ADSH («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factKXVUPSERQITQ : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ factDTQI6CRHZTXY (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.CompleteErdos)))
private theorem factKF372JKPURHO : TopologyByExample.HasCountableDispersionSet (spWVO55GVNCON5) :=
  propLogicKINAS5AIREAH _ _ _ factKXVUPSERQITQ Shared01.factY2IOVTKXEIDO («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factFWGCJTLIHYZT : ¬(ContractibleSpace (spWVO55GVNCON5)) :=
  propLogicHSOW4744KAQM _ _ factDPUS6UWKZ3DA (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spWVO55GVNCON5)))
private theorem factZFY4UQIR4HCA : ¬(TopologyByExample.FixedPointProperty (spWVO55GVNCON5)) :=
  propLogicBTI3WTX5LYSO _ _ fact6QZP5VLNQYI7 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spWVO55GVNCON5)))
private theorem factI5CFL6PW7EGS : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
private theorem factZ34QH5KXSQCR : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogicHSOW4744KAQM _ _ factI5CFL6PW7EGS (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem factM75ZN3QBXSYR : ¬(CompactSpace (spWVO55GVNCON5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factZ34QH5KXSQCR («conditional_rule.sum-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factYMJUHEECC4SR : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdos := TopologyByExample.PolishSpaces.completeErdos_nowhereLocallyCompact
private theorem factMPVXRAV2M6WA : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdos) :=
  have _h586 : Nonempty TopologyByExample.CompleteErdos := conditionIH4VXX5LKQPN
  propLogicMWKKQGY7A2YT _ _ factYMJUHEECC4SR (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem factIOGLGPTAGWOP : ¬(LocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogicHSOW4744KAQM _ _ factMPVXRAV2M6WA (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact4X2CNWXVJHNX : ¬(LocallyCompactSpace (spWVO55GVNCON5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factIOGLGPTAGWOP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factHBWQDSO4EY6E : ¬(SigmaCompactSpace (spWVO55GVNCON5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factI5CFL6PW7EGS («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factZYVSL37PCJIY : ¬(TopologyByExample.NowhereLocallyCompactSpace (spWVO55GVNCON5)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factKAOLUCBXMVRF («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factRMAXLVYTBXFH : TopologyByExample.HasIsolatedPoint (spWVO55GVNCON5) :=
  propLogicJ4VH2HYOUXGF _ _ _ Shared01.fact3GBY52X4JPVK («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factZTJOYPH2YU35 : ¬(TopologyByExample.HomogeneousSpace (spWVO55GVNCON5)) :=
  have _h597 : Nonempty TopologyByExample.CompleteErdos := conditionIH4VXX5LKQPN
  have _h598 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  propLogic34STBRGUWUMU _ _ _ _ _ factIOGLGPTAGWOP Shared01.factTWZUSZ2CBNCQ («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factMOY2XVNQZGDG : ¬(TopologyByExample.BihomogeneousSpace (spWVO55GVNCON5)) :=
  propLogicHSOW4744KAQM _ _ factZTJOYPH2YU35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spWVO55GVNCON5)))
private theorem factCWOJQEBNC5RM : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos := inferInstance
private theorem factMNM6XD2QTNDB : SecondCountableTopology TopologyByExample.CompleteErdos :=
  propLogicB6XQEAJICZUX _ _ _ factXEY2VGCOCJNM factCWOJQEBNC5RM (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.CompleteErdos)))
private theorem factALEAO4XEUYZ4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spWVO55GVNCON5)) :=
  propLogic7N7EBELGY4PW _ _ _ _ _ _ _ factMNM6XD2QTNDB Shared01.factKBEQPFTFIFYF Shared01.factAWDVYZ2Y7CAJ Shared01.fact7LYMPPBU43T3 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factGT4ZTEXBRLDX : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spWVO55GVNCON5)) :=
  propLogicHSOW4744KAQM _ _ factMOY2XVNQZGDG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spWVO55GVNCON5)))
private theorem factDWADQSNQOG2K : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_rigid
private theorem factFWMCHDWRK2DV : ¬(TopologyByExample.RigidSpace (spWVO55GVNCON5)) :=
  propLogicYFQ2TTAUALNW _ _ _ factDWADQSNQOG2K («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factWZKYEL2ONSU3 : SecondCountableTopology (spWVO55GVNCON5) :=
  propLogicKINAS5AIREAH _ _ _ factMNM6XD2QTNDB Shared01.factKBEQPFTFIFYF («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factIMGF5T24O622 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_embeddableInRealLine
private theorem factA4HP73NWEGY6 : ¬(TopologyByExample.EmbeddableInRealLine (spWVO55GVNCON5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ factIMGF5T24O622 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5EVQ4XHXGIHR : ¬(∃ o : LinearOrder (spWVO55GVNCON5), @OrderTopology (spWVO55GVNCON5) _ o.toPreorder) := by
  have h615 : (SecondCountableTopology (spWVO55GVNCON5)) → (∃ o : LinearOrder (spWVO55GVNCON5), @OrderTopology (spWVO55GVNCON5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spWVO55GVNCON5)) := by
    clear * -
    let X : Type _ := spWVO55GVNCON5
    intro h1 h2
    let : SecondCountableTopology (spWVO55GVNCON5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spWVO55GVNCON5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spWVO55GVNCON5))
  have h610 : ¬(∃ o : LinearOrder (spWVO55GVNCON5), @OrderTopology (spWVO55GVNCON5) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spWVO55GVNCON5)) (∃ o : LinearOrder (spWVO55GVNCON5), @OrderTopology (spWVO55GVNCON5) _ o.toPreorder) (SecondCountableTopology (spWVO55GVNCON5)) factWZKYEL2ONSU3 factA4HP73NWEGY6 h615
  exact h610
private theorem fact2ZR4E4KARKNJ : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdos := TopologyByExample.PolishSpaces.completeErdos_dimAtMostOne
private theorem factXCBGV23GMDDQ : TopologyByExample.DimAtMostOneSpace (spWVO55GVNCON5) :=
  propLogicKINAS5AIREAH _ _ _ fact2ZR4E4KARKNJ Shared01.factX6PKPOXCCO2Y («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factMZ2VO7WXSTUS : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogic2ONNXVYZFURY _ _ fact2ZR4E4KARKNJ (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem factCZFPOFMJV6EE : TopologyByExample.FiniteDimensionalSpace (spWVO55GVNCON5) :=
  propLogicKINAS5AIREAH _ _ _ factMZ2VO7WXSTUS Shared01.factXLQGURAMWDRZ («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factHNBRQCHBTQJX : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic2ONNXVYZFURY _ _ factXEY2VGCOCJNM (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
private theorem factD2QAZVJWBECL : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factMZ2VO7WXSTUS factMNM6XD2QTNDB factHNBRQCHBTQJX (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem factXI7KGIEFNHGH : TopologyByExample.CountableDimensionalSpace (spWVO55GVNCON5) :=
  propLogicKINAS5AIREAH _ _ _ factD2QAZVJWBECL Shared01.factR5AVA5LCXQYV («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factD2UWJNEUFTLS : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic2ONNXVYZFURY _ _ factXEY2VGCOCJNM (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
private theorem fact4IBEL3FCQMRG : T2Space TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ factLRSZ74KRNLN5 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
private theorem factABH2OPS4FEN3 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogicNA4FZDH3CX7X _ _ _ factD2UWJNEUFTLS fact4IBEL3FCQMRG (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
private theorem factBQUV7SHM7RAT : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompleteErdos :=
  propLogicIRMZMUXRMMDI _ _ _ factABH2OPS4FEN3 factMZ2VO7WXSTUS (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdos)))
private theorem factVX5Q7JS4GRKR : TopologyByExample.WeaklyInfiniteDimensionalSpace (spWVO55GVNCON5) :=
  propLogicKINAS5AIREAH _ _ _ factBQUV7SHM7RAT Shared01.factVRYZNRSDMI34 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact6S2B7EWMFXFZ : TopologicalSpace.IsCompletelyMetrizableSpace (spWVO55GVNCON5) :=
  propLogicKINAS5AIREAH _ _ _ factYF7BEMTEIO6M Shared01.factXPFJ3HT7GN76 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factGCFFZ5I4D3FH : TopologicalSpace.SeparableSpace (spWVO55GVNCON5) :=
  propLogicKINAS5AIREAH _ _ _ factCWOJQEBNC5RM Shared01.fact2D6PAETS5VQN («conditional_rule.sum-separable» (X := (TopologyByExample.CompleteErdos)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h646 : Nonempty unitInterval := inferInstance
  exact h646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3OSJAYJWSYZP : Nonempty (unitInterval ⊕ unitInterval) := by
  have h647 : Nonempty unitInterval := conditionVFLEODVY2N7W
  let : Nonempty unitInterval := h647
  have h645 : Nonempty (unitInterval ⊕ unitInterval) := inferInstance
  exact h645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionW4JNRZTCFZBC : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := by
  have h648 : Nonempty (unitInterval ⊕ unitInterval) := condition3OSJAYJWSYZP
  let : Nonempty (unitInterval ⊕ unitInterval) := h648
  have h644 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := inferInstance
  exact h644
private theorem factH3I2AJAWLYSA : ¬(PreconnectedSpace (spPTDHDALPKFK5)) :=
  have _h643 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h649 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := conditionW4JNRZTCFZBC
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factDLGUZU6SYXTS : ¬(TopologyByExample.PathPreconnectedSpace (spPTDHDALPKFK5)) :=
  have _h652 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h653 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := conditionW4JNRZTCFZBC
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factTZ2V47VON4XD : ¬(LocallyConnectedSpace (spPTDHDALPKFK5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factZ4Z7ABKNFJMJ : ¬(TopologyByExample.BiconnectedSpace (spPTDHDALPKFK5)) :=
  propLogicHSOW4744KAQM _ _ factH3I2AJAWLYSA (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spPTDHDALPKFK5)))
private theorem factMLPD466NQS6Z : T1Space (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factG5PJV4MCKXPT Shared01.factG5PJV4MCKXPT («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factNKMITPSN4ZZG : T1Space ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ factMLPD466NQS6Z Shared01.factG5PJV4MCKXPT («conditional_rule.sum-t1» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factKBWBTXAJZGVU : T1Space (spPTDHDALPKFK5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact5GLI347YJ3VN factNKMITPSN4ZZG («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factA4T7HMTVZYEU : ¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.fact7IVDMND56V3Z («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factPRE6VGFQL3DW : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factA4T7HMTVZYEU («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factEA7SELZ5EL5W : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spPTDHDALPKFK5)) :=
  propLogicAHF5TYLWUN4T _ _ _ factPRE6VGFQL3DW («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factDDL5CIX4XOZI : ¬(TopologyByExample.HasDispersionPoint (spPTDHDALPKFK5)) :=
  propLogicNXLAYIACK4BU _ _ _ factKBWBTXAJZGVU factEA7SELZ5EL5W (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spPTDHDALPKFK5)))
private theorem factLB6UEXUWG2E2 : ¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factV37E7SMVNWYK («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact7YSNFW7VEDDX : ¬(TotallyDisconnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factLB6UEXUWG2E2 («conditional_rule.sum-totally-disconnected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact53JC4VTXQA6C : ¬(TotallyDisconnectedSpace (spPTDHDALPKFK5)) :=
  propLogicAHF5TYLWUN4T _ _ _ fact7YSNFW7VEDDX («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factPFYDJMPD67SI : ¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factE2CNKZ7YCZ4Q («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact4ZNCWBTXQPR3 : ¬(TotallySeparatedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factPFYDJMPD67SI («conditional_rule.sum-totally-separated» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factGI5UCNSF6DPN : ¬(TotallySeparatedSpace (spPTDHDALPKFK5)) :=
  propLogicAHF5TYLWUN4T _ _ _ fact4ZNCWBTXQPR3 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factSMTSV6VQK7TM : ¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.fact62JPNCBVRHQM («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factSYVVCWUU55SM : ¬(ZeroDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factSMTSV6VQK7TM («conditional_rule.sum-zero-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact4XPT2FVVEXJH : ¬(ZeroDimensionalSpace (spPTDHDALPKFK5)) :=
  propLogicAHF5TYLWUN4T _ _ _ factSYVVCWUU55SM («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factG5NIWAFU5OSJ : ¬(TopologyByExample.ScatteredSpace (spPTDHDALPKFK5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact5U2Q37BFUJKV : ¬(DiscreteTopology (spPTDHDALPKFK5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factBUGOGJRWPEWP : ¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.fact525DNL55A5AQ («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factMPFLBSV7KME3 : ¬(TopologyByExample.PunctiformSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factBUGOGJRWPEWP («conditional_rule.sum-punctiform» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factANXJVLGCN3RF : ¬(TopologyByExample.PunctiformSpace (spPTDHDALPKFK5)) :=
  propLogicAHF5TYLWUN4T _ _ _ factMPFLBSV7KME3 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factWYR3GMYBKZLY : TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.fact3KRTAGDIALHW Shared01.fact3KRTAGDIALHW («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factMOI2BRZFLFV4 : TopologyByExample.HasCountableDispersionSet ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ factWYR3GMYBKZLY Shared01.fact3KRTAGDIALHW («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factKKOSNKZ6R65U : TopologyByExample.HasCountableDispersionSet (spPTDHDALPKFK5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factOILS73XWGSG5 factMOI2BRZFLFV4 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factIRJUPTTAH7HL : ¬(ContractibleSpace (spPTDHDALPKFK5)) :=
  propLogicHSOW4744KAQM _ _ factDLGUZU6SYXTS (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spPTDHDALPKFK5)))
private theorem factHCHPWDVEUJR2 : ¬(TopologyByExample.FixedPointProperty (spPTDHDALPKFK5)) :=
  propLogicBTI3WTX5LYSO _ _ factH3I2AJAWLYSA (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spPTDHDALPKFK5)))
private theorem factTXJCZ2WMHPEY : CompactSpace (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.fact4WUNBJAIIFDP Shared01.fact4WUNBJAIIFDP («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factYKPOQ57W62DE : CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ factTXJCZ2WMHPEY Shared01.fact4WUNBJAIIFDP («conditional_rule.sum-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact2UTP7VARA4KO : CompactSpace (spPTDHDALPKFK5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factD66FVHDWD7OV factYKPOQ57W62DE («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact23LF3NWRJWS4 : LocallyCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.fact2EQETW5VIBJO Shared01.fact2EQETW5VIBJO («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factQDI3WHTGD2VF : LocallyCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ fact23LF3NWRJWS4 Shared01.fact2EQETW5VIBJO («conditional_rule.sum-locally-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factFE3XWUCOV76S : LocallyCompactSpace (spPTDHDALPKFK5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factTTOL2UZI6OBG factQDI3WHTGD2VF («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factEOYSLB5SQIAM : SigmaCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factC36UFTQHDI3D Shared01.factC36UFTQHDI3D («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factZ6YUKB3CYQBH : SigmaCompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ factEOYSLB5SQIAM Shared01.factC36UFTQHDI3D («conditional_rule.sum-sigma-compact» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact4AR7XGSRNIAL : SigmaCompactSpace (spPTDHDALPKFK5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factH2QKYGLQH4PR factZ6YUKB3CYQBH («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factZLPRIJZ5ZTSY : ¬(TopologyByExample.NowhereLocallyCompactSpace (spPTDHDALPKFK5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factJWK5HB6SLX2M : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic27A7SAUGIGCQ _ _ Shared01.factTIC57WQPOWNC (fun h1 ↦ «conditional_rule.locally-half-line-implies-not-has-isolated-point» (X := (unitInterval)) (h1 := h1))
private theorem fact4GMZYMHA5ABI : ¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval)) :=
  propLogicUJMSL3HGKMLX _ _ factJWK5HB6SLX2M factJWK5HB6SLX2M («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact7UNJ72M2QXSW : ¬(TopologyByExample.HasIsolatedPoint ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogicSDYYPOFVIXUN _ _ _ fact4GMZYMHA5ABI factJWK5HB6SLX2M («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factDWU3ETRYRD7U : ¬(TopologyByExample.HasIsolatedPoint (spPTDHDALPKFK5)) :=
  propLogicHHXNY4GWFWA3 _ _ _ Shared01.fact3U4CR55TYHCD fact7UNJ72M2QXSW («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factOOKSCZWNQAIM : LocallyConnectedSpace (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factMXZWGAOPM7Z6 Shared01.factMXZWGAOPM7Z6 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factXT3GQZJ7T2JL : LocallyConnectedSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ factOOKSCZWNQAIM Shared01.factMXZWGAOPM7Z6 («conditional_rule.sum-locally-connected» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factJGIOJON27XIN : ¬(TopologyByExample.HomogeneousSpace (spPTDHDALPKFK5)) :=
  have _h744 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h745 : Nonempty ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := conditionW4JNRZTCFZBC
  propLogicQWYIEXF7PNPU _ _ _ Shared01.factZ66TQWN3CUB6 factXT3GQZJ7T2JL («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factBBQP2X3NXNVA : ¬(TopologyByExample.BihomogeneousSpace (spPTDHDALPKFK5)) :=
  propLogicHSOW4744KAQM _ _ factJGIOJON27XIN (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spPTDHDALPKFK5)))
private theorem factSIM3XFP5H72W : SecondCountableTopology (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factMKMWRJW6O4OG Shared01.factMKMWRJW6O4OG («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factGMDIXJ7KN4NA : SecondCountableTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ factSIM3XFP5H72W Shared01.factMKMWRJW6O4OG («conditional_rule.sum-second-countable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact47QOL3PJPGN7 : SecondCountableTopology (spPTDHDALPKFK5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factBT7MKTLRPNFQ factGMDIXJ7KN4NA («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact5FIKGQ4RWS4G : ¬(TopologyByExample.OpenOrbitsSpace (unitInterval ⊕ unitInterval)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factA5JIJKCBSY3V («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factF6KLVPGR3GDG : ¬(TopologyByExample.OpenOrbitsSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact5FIKGQ4RWS4G («conditional_rule.sum-open-orbits» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factVWMTYTRYBPMD : ¬(TopologyByExample.OpenOrbitsSpace (spPTDHDALPKFK5)) :=
  propLogicAHF5TYLWUN4T _ _ _ factF6KLVPGR3GDG («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factC2IQRS23NTHZ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spPTDHDALPKFK5)) :=
  propLogicNDFIW4KYMVYV _ _ _ fact47QOL3PJPGN7 factVWMTYTRYBPMD (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (spPTDHDALPKFK5)))
private theorem fact36MIMQVELV7R : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spPTDHDALPKFK5)) :=
  propLogicHSOW4744KAQM _ _ factBBQP2X3NXNVA (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spPTDHDALPKFK5)))
private theorem factVYSLTRM46MME : ¬(TopologyByExample.RigidSpace (spPTDHDALPKFK5)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTSDVCMEN3FYK : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h770 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h769 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := propLogicGN6HEYSAUIFX (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) Shared01.fact4WUNBJAIIFDP Shared01.fact4WUNBJAIIFDP Shared01.fact3J46DJHMDNEY Shared01.fact3J46DJHMDNEY h770
    exact h769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factG2M5WS3LLM5E : ∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h771 : (((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval ⊕ unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace (unitInterval ⊕ unitInterval)) → (CompactSpace unitInterval) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h768 : ∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder := propLogicMARAV6SXHC4R (CompactSpace unitInterval) (CompactSpace (unitInterval ⊕ unitInterval)) (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) factTXJCZ2WMHPEY Shared01.fact4WUNBJAIIFDP factTSDVCMEN3FYK Shared01.fact3J46DJHMDNEY h771
    exact h768
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAB6ODCEIZGPF : ∃ o : LinearOrder (spPTDHDALPKFK5), @OrderTopology (spPTDHDALPKFK5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h772 : (((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (spPTDHDALPKFK5), @OrderTopology (spPTDHDALPKFK5) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (spPTDHDALPKFK5), @OrderTopology (spPTDHDALPKFK5) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (spPTDHDALPKFK5), @OrderTopology (spPTDHDALPKFK5) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := (unitInterval ⊕ unitInterval) ⊕ unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder (spPTDHDALPKFK5), @OrderTopology (spPTDHDALPKFK5) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (spPTDHDALPKFK5), @OrderTopology (spPTDHDALPKFK5) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) → (∃ o : LinearOrder (spPTDHDALPKFK5), @OrderTopology (spPTDHDALPKFK5) _ o.toPreorder) → (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder)))
    have h767 : ∃ o : LinearOrder (spPTDHDALPKFK5), @OrderTopology (spPTDHDALPKFK5) _ o.toPreorder := propLogicWCOUL6QGTS24 (CompactSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval), @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder) (∃ o : LinearOrder (spPTDHDALPKFK5), @OrderTopology (spPTDHDALPKFK5) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared01.factD66FVHDWD7OV factYKPOQ57W62DE Shared01.fact5RWTF7NYENFW factG2M5WS3LLM5E h772
    exact h767
private theorem factPSLKJYO2OUCW : TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factCXLT2KSOIZ5H Shared01.factCXLT2KSOIZ5H («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact4QUQBNP4FL75 : TopologyByExample.EmbeddableInRealLine ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ factPSLKJYO2OUCW Shared01.factCXLT2KSOIZ5H («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factB5JXUNTFOVLO : TopologyByExample.EmbeddableInRealLine (spPTDHDALPKFK5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factO6WFHAJMKSQZ fact4QUQBNP4FL75 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factEWI3FRULZDWM : TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factDQ6VXZR7LGYD Shared01.factDQ6VXZR7LGYD («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factH262CH5JOQ5H : TopologyByExample.DimAtMostOneSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ factEWI3FRULZDWM Shared01.factDQ6VXZR7LGYD («conditional_rule.sum-dim-at-most-one» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factUBOMSRZFAZKB : TopologyByExample.DimAtMostOneSpace (spPTDHDALPKFK5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact5VIXBCMLH6JQ factH262CH5JOQ5H («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factVTORTH7ASKEQ : TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factA3VAMV4VKWC2 Shared01.factA3VAMV4VKWC2 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact6ITIRSE3VVNR : TopologyByExample.FiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ factVTORTH7ASKEQ Shared01.factA3VAMV4VKWC2 («conditional_rule.sum-finite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact4J5SFTJKT7DM : TopologyByExample.FiniteDimensionalSpace (spPTDHDALPKFK5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact5SAU2OFNOG4O fact6ITIRSE3VVNR («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact6EHDT536KYOK : TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factNRKZDHSKALHY Shared01.factNRKZDHSKALHY («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factBLCCNNFLKP7Z : TopologyByExample.CountableDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ fact6EHDT536KYOK Shared01.factNRKZDHSKALHY («conditional_rule.sum-countable-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factDAX6TFXDWG6N : TopologyByExample.CountableDimensionalSpace (spPTDHDALPKFK5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factZDS34OKY6BV2 factBLCCNNFLKP7Z («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factWULR5P42XD7G : TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factQERQMLTT6EXC Shared01.factQERQMLTT6EXC («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factJGHFKGH5HIXK : TopologyByExample.WeaklyInfiniteDimensionalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ factWULR5P42XD7G Shared01.factQERQMLTT6EXC («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factW3M72XXPBNNI : TopologyByExample.WeaklyInfiniteDimensionalSpace (spPTDHDALPKFK5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factHCNIYY7Z4PX2 factJGHFKGH5HIXK («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem factILCBC5PT26R3 : TopologicalSpace.IsCompletelyMetrizableSpace (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factDRIPGJVWVZKG Shared01.factDRIPGJVWVZKG («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factS2ISCTU6CZJJ : TopologicalSpace.IsCompletelyMetrizableSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ factILCBC5PT26R3 Shared01.factDRIPGJVWVZKG («conditional_rule.sum-completely-metrizable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem factIG2Y37REZPWE : TopologicalSpace.IsCompletelyMetrizableSpace (spPTDHDALPKFK5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factF3TXXHE7LFMZ factS2ISCTU6CZJJ («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact4CI4WLUYZKQG : TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factT7JRU7IEPCOS Shared01.factT7JRU7IEPCOS («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factBHCRYJG6VJDD : TopologicalSpace.SeparableSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) :=
  propLogicWZFWVUAVDWQS _ _ _ fact4CI4WLUYZKQG Shared01.factT7JRU7IEPCOS («conditional_rule.sum-separable» (X := (unitInterval ⊕ unitInterval)) (Y := (unitInterval)))
private theorem fact33SR753OI3YV : TopologicalSpace.SeparableSpace (spPTDHDALPKFK5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factK6ZP6FDQYJS2 factBHCRYJG6VJDD («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))
private theorem fact4LSOU5ISUQ6X : ¬(PreconnectedSpace (spAPYDCNQKBWQX)) :=
  have _h816 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h817 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factNAMQSLECDTXA : ¬(TopologyByExample.PathPreconnectedSpace (spAPYDCNQKBWQX)) :=
  have _h820 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h821 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factTNIEFPNOUGUY : ¬(LocallyConnectedSpace (spAPYDCNQKBWQX)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factR7NDMKJJ7PSH : ¬(TopologyByExample.BiconnectedSpace (spAPYDCNQKBWQX)) :=
  propLogicHSOW4744KAQM _ _ fact4LSOU5ISUQ6X (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spAPYDCNQKBWQX)))
private theorem factAFZSB4MBDMR7 : ¬(TopologyByExample.HasDispersionPoint (spAPYDCNQKBWQX)) :=
  propLogicBTI3WTX5LYSO _ _ factR7NDMKJJ7PSH (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spAPYDCNQKBWQX)))
private theorem factFS4DUKEZNKVU : TopologyByExample.TotallyPathDisconnectedSpace (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factJENTAEOU43NR Shared01.factVWOYLOAGXUM6 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factPUMBRDVM4VD7 : TotallyDisconnectedSpace (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.factOSRRHYEQXR2J («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact2YP7OHXHTWDY : TotallySeparatedSpace (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factXVIM4DI57N57 Shared01.factCBQ7TFXV7OEG («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factZMNDDDGDHSYG : ZeroDimensionalSpace (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factGEQMZFXENIYF Shared01.factWDRCGIPUCJBF («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factH7254XEUPKDE : ¬(TopologyByExample.ScatteredSpace (spAPYDCNQKBWQX)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact3AE7XIED2B3H : ¬(DiscreteTopology (spAPYDCNQKBWQX)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factZCMXRT2BO2K2 : TopologyByExample.PunctiformSpace (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factY2RQGTUFGCS6 Shared01.fact6EMHM6R5ADSH («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factDS4S7WZZY5NE : TopologyByExample.HasCountableDispersionSet (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factOILS73XWGSG5 Shared01.factY2IOVTKXEIDO («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factA7F5P7KTQGNU : ¬(ContractibleSpace (spAPYDCNQKBWQX)) :=
  propLogicHSOW4744KAQM _ _ factNAMQSLECDTXA (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spAPYDCNQKBWQX)))
private theorem factXJMSURHX7SM2 : ¬(TopologyByExample.FixedPointProperty (spAPYDCNQKBWQX)) :=
  propLogicBTI3WTX5LYSO _ _ fact4LSOU5ISUQ6X (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spAPYDCNQKBWQX)))
private theorem factWAZ446LRVV3C : ¬(CompactSpace (spAPYDCNQKBWQX)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factDLIWOIMEYZOJ («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factBRU6PUEA67I2 : LocallyCompactSpace (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factTTOL2UZI6OBG Shared01.factTWZUSZ2CBNCQ («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factWOUSEITZSA5B : SigmaCompactSpace (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factH2QKYGLQH4PR Shared01.factAQ6LS4BNMSKJ («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factAITSP7Q5FQUY : ¬(TopologyByExample.NowhereLocallyCompactSpace (spAPYDCNQKBWQX)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factYIWMTDO2VJVQ : TopologyByExample.HasIsolatedPoint (spAPYDCNQKBWQX) :=
  propLogicJ4VH2HYOUXGF _ _ _ Shared01.fact3GBY52X4JPVK («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factLA242642YJLO : ¬(TopologyByExample.HomogeneousSpace (spAPYDCNQKBWQX)) :=
  propLogicTXRQNNLSVJXQ _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factM6MNJHGZ2VKI Shared01.fact3GBY52X4JPVK («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact4D5P23MQF2GE : ¬(TopologyByExample.BihomogeneousSpace (spAPYDCNQKBWQX)) :=
  propLogicHSOW4744KAQM _ _ factLA242642YJLO (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spAPYDCNQKBWQX)))
private theorem fact25VFJIANCV35 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spAPYDCNQKBWQX)) :=
  propLogic7N7EBELGY4PW _ _ _ _ _ _ _ Shared01.factBT7MKTLRPNFQ Shared01.factKBEQPFTFIFYF Shared01.factAWDVYZ2Y7CAJ Shared01.fact7LYMPPBU43T3 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factPGTY6Y3N7PZK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spAPYDCNQKBWQX)) :=
  propLogicHSOW4744KAQM _ _ fact4D5P23MQF2GE (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spAPYDCNQKBWQX)))
private theorem factGGOU6RGALEF6 : ¬(TopologyByExample.RigidSpace (spAPYDCNQKBWQX)) :=
  propLogicYFQ2TTAUALNW _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factR743MTORWSX4 : SecondCountableTopology (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factBT7MKTLRPNFQ Shared01.factKBEQPFTFIFYF («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factTS2BO2SRZUE6 : T1Space (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact5GLI347YJ3VN Shared01.fact7KL3QTTS64OP («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNTLLBPFOXBNI : ∃ o : LinearOrder (spAPYDCNQKBWQX), @OrderTopology (spAPYDCNQKBWQX) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h874 : (ZeroDimensionalSpace (spAPYDCNQKBWQX)) → (SecondCountableTopology (spAPYDCNQKBWQX)) → (T1Space (spAPYDCNQKBWQX)) → (∃ o : LinearOrder (spAPYDCNQKBWQX), @OrderTopology (spAPYDCNQKBWQX) _ o.toPreorder) := by
      clear * -
      let X : Type _ := spAPYDCNQKBWQX
      intro h1 h2 h3
      let : ZeroDimensionalSpace (spAPYDCNQKBWQX) := h1
      let : SecondCountableTopology (spAPYDCNQKBWQX) := h2
      let : T1Space (spAPYDCNQKBWQX) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (spAPYDCNQKBWQX), @OrderTopology (spAPYDCNQKBWQX) _ o.toPreorder)
    have h869 : ∃ o : LinearOrder (spAPYDCNQKBWQX), @OrderTopology (spAPYDCNQKBWQX) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder (spAPYDCNQKBWQX), @OrderTopology (spAPYDCNQKBWQX) _ o.toPreorder) (SecondCountableTopology (spAPYDCNQKBWQX)) (T1Space (spAPYDCNQKBWQX)) (ZeroDimensionalSpace (spAPYDCNQKBWQX)) factZMNDDDGDHSYG factR743MTORWSX4 factTS2BO2SRZUE6 h874
    exact h869
private theorem fact2JDYG57HQQI4 : TopologyByExample.EmbeddableInRealLine (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factO6WFHAJMKSQZ Shared01.factZCA32737QEF6 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factAWO6SGU3IZVB : TopologyByExample.DimAtMostOneSpace (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact5VIXBCMLH6JQ Shared01.factX6PKPOXCCO2Y («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factMOJ7IPKRCVF6 : TopologyByExample.FiniteDimensionalSpace (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact5SAU2OFNOG4O Shared01.factXLQGURAMWDRZ («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factALB3A2E4AG3B : TopologyByExample.CountableDimensionalSpace (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factZDS34OKY6BV2 Shared01.factR5AVA5LCXQYV («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factUXIFQYQAZ5AJ : TopologyByExample.WeaklyInfiniteDimensionalSpace (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factHCNIYY7Z4PX2 Shared01.factVRYZNRSDMI34 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factGQ3EY5NHIHXL : TopologicalSpace.IsCompletelyMetrizableSpace (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.factXPFJ3HT7GN76 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factVZ7VZWG2JIGM : TopologicalSpace.SeparableSpace (spAPYDCNQKBWQX) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.fact2D6PAETS5VQN («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factDC5LFWUXYSWT : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h890 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h891 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact3F4C65CXRAHC : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h894 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h895 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factGRWQWXNKO5WO : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factDC5LFWUXYSWT (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact2FRONINJGANA : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5GLI347YJ3VN Shared01.factJLP57V5TYRIU («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factGFKFR5NLJZ3A : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogicZZGHTQPGM6GV _ _ _ Shared01.factRSWT63ZE73VV Shared01.fact5LENA632WBRE (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
private theorem factBYFEKVPLLGFV : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic7W43GSPUHTQD _ _ _ Shared01.factXMEK3QJDUOQB factGFKFR5NLJZ3A («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factDGUKL46EW3XE : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogicNDFIW4KYMVYV _ _ _ fact2FRONINJGANA factBYFEKVPLLGFV (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact6GQKHPC2KXTE : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJENTAEOU43NR Shared01.factYH63BDNP45YY («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factQBQ34FCQLSQ7 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.factUVHLNSEAZAAW («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factRDDYRZ7UEZOD : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXVIM4DI57N57 Shared01.factELKY6ICUKC7W («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factJHCMLE6LJ6LQ : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGEQMZFXENIYF Shared01.factBDRKDOJASCVW («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factJPWTD2S76Q3F : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factWIUVRP2DMBNB : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factFG4TOUSZY6IF : TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY2RQGTUFGCS6 Shared01.factNHG6CL5TYFXT («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factFECYSSMCUBHK : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOILS73XWGSG5 Shared01.factMFQIINNMXBMT («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact5RJSM6ZSDQEV : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ fact3F4C65CXRAHC (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factY6ZO4KN6AIIP : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ factDC5LFWUXYSWT (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factA3MGTP7YVX2Y : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factXI65RDOQDEWS : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h930 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h931 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicQWYIEXF7PNPU _ _ _ Shared01.factZ66TQWN3CUB6 Shared01.fact276S4DMEXZMQ («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factWTAFR762W3YG : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factXI65RDOQDEWS (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem factYOHSOBBBDW2R : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factWTAFR762W3YG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact7HKQFLJLXFJD : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factE2AKYU7XNLNP : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBT7MKTLRPNFQ Shared01.factQKYQHGSQS6WJ («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factC5DAE5OHRCKL : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h942 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder)
    have h939 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) factJHCMLE6LJ6LQ factE2AKYU7XNLNP fact2FRONINJGANA h942
    exact h939
private theorem factUFDXS6UFKQAK : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factO6WFHAJMKSQZ Shared01.factBT6N3LDMDCVD («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factGOMPEDN2NDWE : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5VIXBCMLH6JQ Shared01.factGVG62FCSBBWY («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factGBYGV7RMWOP3 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5SAU2OFNOG4O Shared01.factKKXKMMLHL6XY («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact7HKMDP2BWA5T : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZDS34OKY6BV2 Shared01.factVHFYU5U3RL45 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factR3LVFXDN6BFP : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHCNIYY7Z4PX2 Shared01.factZSJIJK5E2GUL («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMCTCSG7SBOVM : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h954 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h954
private theorem fact7CAWXUYJSAWH : ¬(PreconnectedSpace (spBK4DKWFQ5CDG)) :=
  have _h955 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h956 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factSXXCCUSHMLS4 : ¬(TopologyByExample.PathPreconnectedSpace (spBK4DKWFQ5CDG)) :=
  have _h959 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h960 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact6CKAFLD5P2KA : ¬(LocallyConnectedSpace (spBK4DKWFQ5CDG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factKKRTZSTH62TP («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factYQCJBV3Q55JI : ¬(TopologyByExample.BiconnectedSpace (spBK4DKWFQ5CDG)) :=
  propLogicHSOW4744KAQM _ _ fact7CAWXUYJSAWH (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spBK4DKWFQ5CDG)))
private theorem fact4DEH7RMWRGIP : ¬(TopologyByExample.HasDispersionPoint (spBK4DKWFQ5CDG)) :=
  propLogicBTI3WTX5LYSO _ _ factYQCJBV3Q55JI (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spBK4DKWFQ5CDG)))
private theorem factOIIX5TFVNQLH : TopologyByExample.TotallyPathDisconnectedSpace (spBK4DKWFQ5CDG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factCW2LSKM4JQHR Shared01.factJENTAEOU43NR («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factDUP74XVHYEGE : ¬(TotallyDisconnectedSpace (spBK4DKWFQ5CDG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJIUE7I6OIGDZ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factB3SX6F27RJAB : ¬(TotallySeparatedSpace (spBK4DKWFQ5CDG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAWRYIDTPCTX7 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factEQ2TELB3UWWC : ¬(ZeroDimensionalSpace (spBK4DKWFQ5CDG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact45E4JUQIXQYQ : ¬(TopologyByExample.ScatteredSpace (spBK4DKWFQ5CDG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factMTFT7SSHCUFK : ¬(DiscreteTopology (spBK4DKWFQ5CDG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact622PVBA4SBBF («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factLXNCLZBOANJH : ¬(TopologyByExample.PunctiformSpace (spBK4DKWFQ5CDG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSEMMC6QQEHLR («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factF5LVIALODTBC : TopologyByExample.HasCountableDispersionSet (spBK4DKWFQ5CDG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXBL5ONLQSMEH Shared01.factOILS73XWGSG5 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factFOIRSRIMDIVP : ¬(ContractibleSpace (spBK4DKWFQ5CDG)) :=
  propLogicHSOW4744KAQM _ _ factSXXCCUSHMLS4 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spBK4DKWFQ5CDG)))
private theorem factBPLRSKJJPMJN : ¬(TopologyByExample.FixedPointProperty (spBK4DKWFQ5CDG)) :=
  propLogicBTI3WTX5LYSO _ _ fact7CAWXUYJSAWH (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spBK4DKWFQ5CDG)))
private theorem factFY7CNDFVZP7Q : CompactSpace (spBK4DKWFQ5CDG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factU7327HKGUHSV Shared01.factD66FVHDWD7OV («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact3ZXUY3VA5SQG : LocallyCompactSpace (spBK4DKWFQ5CDG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXMTYVT6CG4BP Shared01.factTTOL2UZI6OBG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factUAUOFOLGELHR : SigmaCompactSpace (spBK4DKWFQ5CDG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQNTH2ULRXWBF Shared01.factH2QKYGLQH4PR («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factONY4F64KSON4 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spBK4DKWFQ5CDG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJL2QIJHVGCFW («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factH56UBG4MAC4S : ¬(TopologyByExample.HasIsolatedPoint (spBK4DKWFQ5CDG)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factIPLULKJNM5WK Shared01.fact3U4CR55TYHCD («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWNDK3JCD7CCY : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h999 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h999
private theorem factS3VANYCCSVI7 : ¬(TopologyByExample.HomogeneousSpace (spBK4DKWFQ5CDG)) :=
  have _h1000 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := conditionWNDK3JCD7CCY
  have _h1001 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factUV4KA7RV6MZG Shared01.factY4JKAKQJQ4AV («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factXXRHE444EW4M : ¬(TopologyByExample.BihomogeneousSpace (spBK4DKWFQ5CDG)) :=
  propLogicHSOW4744KAQM _ _ factS3VANYCCSVI7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spBK4DKWFQ5CDG)))
private theorem factSJ3SUQGXQA2E : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spBK4DKWFQ5CDG)) :=
  have _h1006 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := conditionWNDK3JCD7CCY
  have _h1007 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factK6ZP6FDQYJS2 Shared01.factUV4KA7RV6MZG Shared01.factY4JKAKQJQ4AV Shared01.factBXU7VZ65J2CQ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factT4EEIIJBNO3I : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spBK4DKWFQ5CDG)) :=
  propLogicHSOW4744KAQM _ _ factXXRHE444EW4M (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spBK4DKWFQ5CDG)))
private theorem factX4OLU7BTEXJR : ¬(TopologyByExample.RigidSpace (spBK4DKWFQ5CDG)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factOUX6JUQ6LUSU : ¬(∃ o : LinearOrder (spBK4DKWFQ5CDG), @OrderTopology (spBK4DKWFQ5CDG) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factU7327HKGUHSV Shared01.factD66FVHDWD7OV Shared01.factMVCELT3VKN66 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factPXEEB3RQPSZK : ¬(TopologyByExample.EmbeddableInRealLine (spBK4DKWFQ5CDG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTPWDQDKYGIOL («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factHRREACB4UK42 : TopologyByExample.DimAtMostOneSpace (spBK4DKWFQ5CDG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factHOOOQU6SHXDD Shared01.fact5VIXBCMLH6JQ («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factIRNGJBFVWFCS : TopologyByExample.FiniteDimensionalSpace (spBK4DKWFQ5CDG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYFHLBKVWAXRK Shared01.fact5SAU2OFNOG4O («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factIAN5NUXM2E3L : TopologyByExample.CountableDimensionalSpace (spBK4DKWFQ5CDG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJZN4CXPUAN5L Shared01.factZDS34OKY6BV2 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact7SLHK63ZLI4U : TopologyByExample.WeaklyInfiniteDimensionalSpace (spBK4DKWFQ5CDG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7B72PTGQDJF6 Shared01.factHCNIYY7Z4PX2 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem fact3MFINYM76EBL : TopologicalSpace.IsCompletelyMetrizableSpace (spBK4DKWFQ5CDG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDWUIPDWQWU43 Shared01.factF3TXXHE7LFMZ («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factXSGHJFS6VWF4 : TopologicalSpace.SeparableSpace (spBK4DKWFQ5CDG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factK6ZP6FDQYJS2 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → Bool)))
private theorem factFKYYU544M6CE : ¬(PreconnectedSpace (sp4XLUAV3H3GFH)) :=
  have _h1030 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1031 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXTPYIX4NOJ7A («conditional_rule.product-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factHWYBUAFS6YW3 : ¬(TopologyByExample.PathPreconnectedSpace (sp4XLUAV3H3GFH)) :=
  have _h1034 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1035 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEXRXTXKZK7VR («conditional_rule.product-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact2Y2FQGHMETPX : ¬(LocallyConnectedSpace (sp4XLUAV3H3GFH)) :=
  have _h1038 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1039 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factKKRTZSTH62TP («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factNCFLTXFHFLJG : ¬(TopologyByExample.BiconnectedSpace (sp4XLUAV3H3GFH)) :=
  have _h1042 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1043 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNACS6WE5I6RT _ _ _ Shared01.factFVQ2UWFRQART («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factVJSQKAUGO4XQ : ¬(TopologyByExample.HasDispersionPoint (sp4XLUAV3H3GFH)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factBGL2FRWGATYC («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact5ISHZ56G3PPD : TopologyByExample.TotallyPathDisconnectedSpace (sp4XLUAV3H3GFH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factCW2LSKM4JQHR Shared01.factYH63BDNP45YY (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact5WPMKQN7EX3E : ¬(TotallyDisconnectedSpace (sp4XLUAV3H3GFH)) :=
  have _h1050 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1051 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJIUE7I6OIGDZ («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factE6GWUIP5HA77 : ¬(TotallySeparatedSpace (sp4XLUAV3H3GFH)) :=
  have _h1054 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1055 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAWRYIDTPCTX7 («conditional_rule.product-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factZ7IPLQ5YBU2F : ¬(ZeroDimensionalSpace (sp4XLUAV3H3GFH)) :=
  have _h1058 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1059 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSFOY7CFT7Z7L («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factYBU5TFV7CWW5 : ¬(TopologyByExample.ScatteredSpace (sp4XLUAV3H3GFH)) :=
  have _h1062 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1063 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEUAVOGUMJNTK («conditional_rule.product-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factZUG7A56S6377 : ¬(DiscreteTopology (sp4XLUAV3H3GFH)) :=
  have _h1066 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMFBO3QBI4TO _ _ Shared01.fact622PVBA4SBBF («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factI54O2FSWOE3N : ¬(TopologyByExample.PunctiformSpace (sp4XLUAV3H3GFH)) :=
  have _h1069 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1070 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNACS6WE5I6RT _ _ _ Shared01.factSEMMC6QQEHLR («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factPMI3HYWVBIMC : TopologyByExample.HasCountableDispersionSet (sp4XLUAV3H3GFH) :=
  have _h1073 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1074 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicQS2ZUSL6F4H4 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factXBL5ONLQSMEH Shared01.factHOXYCXMPGV2K Shared01.factUVHLNSEAZAAW («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factV4VNFF5GHR7L : ¬(ContractibleSpace (sp4XLUAV3H3GFH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2Q674VVHC6XT («conditional_rule.product-contractible» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factPX3M2KKRMB4E : ¬(TopologyByExample.FixedPointProperty (sp4XLUAV3H3GFH)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact5MDG3442QGXJ («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact5ISSIF4AUNUW : ¬(CompactSpace (sp4XLUAV3H3GFH)) :=
  have _h1081 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1082 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factX6ML4XYJ2RDD : LocallyCompactSpace (sp4XLUAV3H3GFH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factXMTYVT6CG4BP Shared01.factD6VHW4RVWGLK (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factAQBZDL6AM2OR : SigmaCompactSpace (sp4XLUAV3H3GFH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factQNTH2ULRXWBF Shared01.factSEID3ZHK6EUD (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factIMZ2CXC4R6K3 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4XLUAV3H3GFH)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factJL2QIJHVGCFW Shared01.factDT647Q4HHE2V («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factIRXD6LZPFAZW : ¬(TopologyByExample.HasIsolatedPoint (sp4XLUAV3H3GFH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIPLULKJNM5WK («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factJDT2SK2QAXCH : ¬(TopologyByExample.HomogeneousSpace (sp4XLUAV3H3GFH)) :=
  have _h1093 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1094 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicGS3PWUSXZLL6 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factUV4KA7RV6MZG Shared01.factLQ7CJ7KOA3HM Shared01.factUVHLNSEAZAAW («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factNSYVGTJAMZ6Y : ¬(TopologyByExample.BihomogeneousSpace (sp4XLUAV3H3GFH)) :=
  propLogicHSOW4744KAQM _ _ factJDT2SK2QAXCH (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4XLUAV3H3GFH)))
private theorem factVJH77KTV6RT3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4XLUAV3H3GFH)) :=
  have _h1099 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1100 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicO6OISYRUEDUH _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factUV4KA7RV6MZG Shared01.factAUU37Q44PXNP Shared01.factLQ7CJ7KOA3HM Shared01.factUVHLNSEAZAAW Shared01.factDA5EWWZ2Q4L7 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factWN267Y4S3EMO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4XLUAV3H3GFH)) :=
  propLogicHSOW4744KAQM _ _ factNSYVGTJAMZ6Y (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4XLUAV3H3GFH)))
private theorem factT2OT6EDHCBI4 : ¬(TopologyByExample.RigidSpace (sp4XLUAV3H3GFH)) :=
  have _h1105 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1106 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicJTINVRQPEKBV _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factCJ6BXVC3K54N : ¬(∃ o : LinearOrder (sp4XLUAV3H3GFH), @OrderTopology (sp4XLUAV3H3GFH) _ o.toPreorder) :=
  have _h1109 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1110 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared01.factU7327HKGUHSV Shared01.factMVCELT3VKN66 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact7OSP7IP22UBE : ¬(TopologyByExample.EmbeddableInRealLine (sp4XLUAV3H3GFH)) :=
  have _h1113 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1114 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNACS6WE5I6RT _ _ _ Shared01.factTPWDQDKYGIOL («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factNNUUC6HDAYDH : CompletelyRegularSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ Shared01.factXOBO2ILNO2ST (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
private theorem fact64RFBAA7DS3F : RegularSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factNNUUC6HDAYDH (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
private theorem factEXM73IXLBKLN : RegularSpace (sp4XLUAV3H3GFH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factHE6LE45Y37F6 fact64RFBAA7DS3F (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factS7VDEFWFMTIL : T1Space (sp4XLUAV3H3GFH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factEQH5WUTUZNOH Shared01.factJLP57V5TYRIU (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factQE4UUDOPDS5J : TopologyByExample.DimAtMostOneSpace (sp4XLUAV3H3GFH) :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factAQBZDL6AM2OR factEXM73IXLBKLN factS7VDEFWFMTIL factPMI3HYWVBIMC (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4XLUAV3H3GFH)))
private theorem factWPUGHQ67NCTX : TopologyByExample.FiniteDimensionalSpace (sp4XLUAV3H3GFH) :=
  propLogic2ONNXVYZFURY _ _ factQE4UUDOPDS5J (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp4XLUAV3H3GFH)))
private theorem fact7KOICXP7FYS6 : TopologyByExample.CountableDimensionalSpace (sp4XLUAV3H3GFH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJZN4CXPUAN5L Shared01.factVHFYU5U3RL45 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact6VRK7DFFJCX6 : SecondCountableTopology (sp4XLUAV3H3GFH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factAUU37Q44PXNP Shared01.factQKYQHGSQS6WJ (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factR4DOXS2NIMO6 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ Shared01.factYCSOWUEIGPXK (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factFY3A2XKDUN2A : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factR4DOXS2NIMO6 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
private theorem factOE2VYPAOUUXS : CompletelyNormalSpace (sp4XLUAV3H3GFH) :=
  have _h1138 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicO42LYDPA36XR _ _ _ Shared01.factRSWT63ZE73VV factFY3A2XKDUN2A («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact5JBWQGSUDIA2 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4XLUAV3H3GFH) :=
  propLogic7TZYYRTXJ2KD _ _ _ _ fact6VRK7DFFJCX6 factOE2VYPAOUUXS fact7KOICXP7FYS6 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4XLUAV3H3GFH)))
private theorem fact3PCCMASQ44C6 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4XLUAV3H3GFH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factDWUIPDWQWU43 Shared01.factAYT723KE6FN7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact3FWJ3GFW7WLP : TopologicalSpace.SeparableSpace (sp4XLUAV3H3GFH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factDA5EWWZ2Q4L7 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact3Q2KZD7OR3IS : ¬(PreconnectedSpace (spQOEPAG5TC3QS)) :=
  have _h1146 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1147 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factKAU67HFPGNMQ : ¬(TopologyByExample.PathPreconnectedSpace (spQOEPAG5TC3QS)) :=
  have _h1150 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1151 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factVBZF2S3RHWV7 : ¬(LocallyConnectedSpace (spQOEPAG5TC3QS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factKKRTZSTH62TP («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact76ZRITIUWMA4 : ¬(TopologyByExample.BiconnectedSpace (spQOEPAG5TC3QS)) :=
  propLogicHSOW4744KAQM _ _ fact3Q2KZD7OR3IS (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spQOEPAG5TC3QS)))
private theorem fact3UHLLJEP3I5S : ¬(TopologyByExample.HasDispersionPoint (spQOEPAG5TC3QS)) :=
  propLogicBTI3WTX5LYSO _ _ fact76ZRITIUWMA4 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spQOEPAG5TC3QS)))
private theorem factENY7ZSGIX3MX : TopologyByExample.TotallyPathDisconnectedSpace (spQOEPAG5TC3QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factCW2LSKM4JQHR Shared01.factYH63BDNP45YY («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factSF6PF2HECLS7 : ¬(TotallyDisconnectedSpace (spQOEPAG5TC3QS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJIUE7I6OIGDZ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factVKAR75FN3XP5 : ¬(TotallySeparatedSpace (spQOEPAG5TC3QS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAWRYIDTPCTX7 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factCIYFG442NNEJ : ¬(ZeroDimensionalSpace (spQOEPAG5TC3QS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factBYDXWV7BODLJ : ¬(TopologyByExample.ScatteredSpace (spQOEPAG5TC3QS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factFPKH6M7QZN5L : ¬(DiscreteTopology (spQOEPAG5TC3QS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact622PVBA4SBBF («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factTNYNOH5FYYQJ : ¬(TopologyByExample.PunctiformSpace (spQOEPAG5TC3QS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSEMMC6QQEHLR («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factTWXRVULZMKAE : TopologyByExample.HasCountableDispersionSet (spQOEPAG5TC3QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXBL5ONLQSMEH Shared01.factMFQIINNMXBMT («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factEP6KE333N4GG : ¬(ContractibleSpace (spQOEPAG5TC3QS)) :=
  propLogicHSOW4744KAQM _ _ factKAU67HFPGNMQ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spQOEPAG5TC3QS)))
private theorem factIPVCNKAHPBDP : ¬(TopologyByExample.FixedPointProperty (spQOEPAG5TC3QS)) :=
  propLogicBTI3WTX5LYSO _ _ fact3Q2KZD7OR3IS (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spQOEPAG5TC3QS)))
private theorem factFJOE4KVZFLZB : ¬(CompactSpace (spQOEPAG5TC3QS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factQEGLDF5NXEQV : LocallyCompactSpace (spQOEPAG5TC3QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXMTYVT6CG4BP Shared01.factD6VHW4RVWGLK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact6ENHYVUBHF5B : SigmaCompactSpace (spQOEPAG5TC3QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQNTH2ULRXWBF Shared01.factSEID3ZHK6EUD («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factQIWYBIM7N4XM : ¬(TopologyByExample.NowhereLocallyCompactSpace (spQOEPAG5TC3QS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJL2QIJHVGCFW («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factOPF5PIZGFRVX : TopologyByExample.HasIsolatedPoint (spQOEPAG5TC3QS) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared01.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factRRJ6EIUZI27B : ¬(TopologyByExample.HomogeneousSpace (spQOEPAG5TC3QS)) :=
  have _h1190 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := conditionWNDK3JCD7CCY
  have _h1191 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factUV4KA7RV6MZG Shared01.factUVHLNSEAZAAW («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact2VWCSSO3XLAU : ¬(TopologyByExample.BihomogeneousSpace (spQOEPAG5TC3QS)) :=
  propLogicHSOW4744KAQM _ _ factRRJ6EIUZI27B (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spQOEPAG5TC3QS)))
private theorem factZPGOIXVSMXI7 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spQOEPAG5TC3QS)) :=
  have _h1196 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := conditionWNDK3JCD7CCY
  have _h1197 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factDA5EWWZ2Q4L7 Shared01.factUV4KA7RV6MZG Shared01.factUVHLNSEAZAAW Shared01.factBXU7VZ65J2CQ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factJHEJOLNSJUDN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQOEPAG5TC3QS)) :=
  propLogicHSOW4744KAQM _ _ fact2VWCSSO3XLAU (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spQOEPAG5TC3QS)))
private theorem fact63H76TPS3RX4 : ¬(TopologyByExample.RigidSpace (spQOEPAG5TC3QS)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact5I346KDIXP56 : SecondCountableTopology (spQOEPAG5TC3QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAUU37Q44PXNP Shared01.factQKYQHGSQS6WJ («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factNRY742QOY6I4 : ¬(TopologyByExample.EmbeddableInRealLine (spQOEPAG5TC3QS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTPWDQDKYGIOL («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4PCZIULIJPX5 : ¬(∃ o : LinearOrder (spQOEPAG5TC3QS), @OrderTopology (spQOEPAG5TC3QS) _ o.toPreorder) := by
  have h1208 : (SecondCountableTopology (spQOEPAG5TC3QS)) → (∃ o : LinearOrder (spQOEPAG5TC3QS), @OrderTopology (spQOEPAG5TC3QS) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spQOEPAG5TC3QS)) := by
    clear * -
    let X : Type _ := spQOEPAG5TC3QS
    intro h1 h2
    let : SecondCountableTopology (spQOEPAG5TC3QS) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spQOEPAG5TC3QS))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spQOEPAG5TC3QS))
  have h1203 : ¬(∃ o : LinearOrder (spQOEPAG5TC3QS), @OrderTopology (spQOEPAG5TC3QS) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spQOEPAG5TC3QS)) (∃ o : LinearOrder (spQOEPAG5TC3QS), @OrderTopology (spQOEPAG5TC3QS) _ o.toPreorder) (SecondCountableTopology (spQOEPAG5TC3QS)) fact5I346KDIXP56 factNRY742QOY6I4 h1208
  exact h1203
private theorem factGKGD6IFZWYEG : TopologyByExample.DimAtMostOneSpace (spQOEPAG5TC3QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factHOOOQU6SHXDD Shared01.factGVG62FCSBBWY («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factN4ZG2TQOH7DD : TopologyByExample.FiniteDimensionalSpace (spQOEPAG5TC3QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYFHLBKVWAXRK Shared01.factKKXKMMLHL6XY («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factMOO5KJTW2BY3 : TopologyByExample.CountableDimensionalSpace (spQOEPAG5TC3QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJZN4CXPUAN5L Shared01.factVHFYU5U3RL45 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factNRYLGLOL4ITT : TopologyByExample.WeaklyInfiniteDimensionalSpace (spQOEPAG5TC3QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7B72PTGQDJF6 Shared01.factZSJIJK5E2GUL («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem fact7SXNSK6W7MYW : TopologicalSpace.IsCompletelyMetrizableSpace (spQOEPAG5TC3QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDWUIPDWQWU43 Shared01.factAYT723KE6FN7 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
private theorem factGYL6TJONNKSU : TopologicalSpace.SeparableSpace (spQOEPAG5TC3QS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factDA5EWWZ2Q4L7 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWXG2Q24YJ7C6 : Nonempty TopologyByExample.FiniteErdosStar.Space := by
  have h1223 : Nonempty TopologyByExample.FiniteErdosStar.Space := ⟨TopologyByExample.FiniteErdosStar.tip⟩
  exact h1223
private theorem factQR7JBJ2KGPEF : ¬(PreconnectedSpace (spTQ7QWEGU2GKJ)) :=
  have _h1222 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1224 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factL5N3DJBVPCYR : ¬(TopologyByExample.PathPreconnectedSpace (spTQ7QWEGU2GKJ)) :=
  have _h1227 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1228 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factCL3UIN33AOI6 : ¬(LocallyConnectedSpace (spTQ7QWEGU2GKJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factK2OBVZCBTDBW : ¬(TopologyByExample.BiconnectedSpace (spTQ7QWEGU2GKJ)) :=
  propLogicHSOW4744KAQM _ _ factQR7JBJ2KGPEF (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spTQ7QWEGU2GKJ)))
private theorem factE74WELBCLCB5 : ¬(TopologyByExample.HasDispersionPoint (spTQ7QWEGU2GKJ)) :=
  propLogicBTI3WTX5LYSO _ _ factK2OBVZCBTDBW (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spTQ7QWEGU2GKJ)))
private theorem factPE3N5DNBZJWO : TopologyByExample.TotallyPathDisconnectedSpace (spTQ7QWEGU2GKJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJENTAEOU43NR Shared01.factX6PWE6IA6AF2 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factRJYDIQCQFCGR : ¬(TotallyDisconnectedSpace (spTQ7QWEGU2GKJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factASDU3EXRFYQA («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact5TCVGIBKQNRG : ¬(TotallySeparatedSpace (spTQ7QWEGU2GKJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2SZPQIRKX6WT («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factTKHANJU6AAPA : ¬(ZeroDimensionalSpace (spTQ7QWEGU2GKJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact66KNXGPLYJV6 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factWMHYB7E3J6HB : ¬(TopologyByExample.ScatteredSpace (spTQ7QWEGU2GKJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factIGYFFQOJFKR3 : ¬(DiscreteTopology (spTQ7QWEGU2GKJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factBGBMD6K52DUS : TopologyByExample.PunctiformSpace (spTQ7QWEGU2GKJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY2RQGTUFGCS6 Shared01.factXH76HORJJVBB («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact6WX7NWL2WOSJ : TopologyByExample.HasCountableDispersionSet (spTQ7QWEGU2GKJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOILS73XWGSG5 Shared01.factHZNGNVDXYXCB («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factXBBLXH5MC65F : ¬(ContractibleSpace (spTQ7QWEGU2GKJ)) :=
  propLogicHSOW4744KAQM _ _ factL5N3DJBVPCYR (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spTQ7QWEGU2GKJ)))
private theorem factHLKWLS3SS66J : ¬(TopologyByExample.FixedPointProperty (spTQ7QWEGU2GKJ)) :=
  propLogicBTI3WTX5LYSO _ _ factQR7JBJ2KGPEF (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spTQ7QWEGU2GKJ)))
private theorem fact4W55IQZ6MMP5 : ¬(CompactSpace (spTQ7QWEGU2GKJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5MEEPXJ76MXA («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact35MDVPPRX4E4 : ¬(LocallyCompactSpace (spTQ7QWEGU2GKJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAT243JXJ5H5D («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factNLGXPICX3TWU : ¬(SigmaCompactSpace (spTQ7QWEGU2GKJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factO5NCFLJJIQSD («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factCRB4HOEBFSC3 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spTQ7QWEGU2GKJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factOQI55H754CVJ : ¬(TopologyByExample.HasIsolatedPoint (spTQ7QWEGU2GKJ)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.fact3U4CR55TYHCD Shared01.fact7MEQLDPDK73G («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factYMODQ2QRJEMF : ¬(TopologyByExample.HomogeneousSpace (spTQ7QWEGU2GKJ)) :=
  have _h1267 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1268 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.factASDU3EXRFYQA («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact7QPNQI4GXDWL : ¬(TopologyByExample.BihomogeneousSpace (spTQ7QWEGU2GKJ)) :=
  propLogicHSOW4744KAQM _ _ factYMODQ2QRJEMF (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spTQ7QWEGU2GKJ)))
private theorem factANY726VXCJNM : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spTQ7QWEGU2GKJ)) :=
  propLogicEMPK6NSFJ7RF _ _ _ _ _ _ _ _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factU5X243DMUWUE Shared01.factTTOL2UZI6OBG Shared01.factCWRGVNO6YHIO Shared01.factKOVFESONC5QQ («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact4P6DMSKHRP6S : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spTQ7QWEGU2GKJ)) :=
  propLogicHSOW4744KAQM _ _ fact7QPNQI4GXDWL (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spTQ7QWEGU2GKJ)))
private theorem fact6KAKM2O2IRC7 : ¬(TopologyByExample.RigidSpace (spTQ7QWEGU2GKJ)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factSHO63G6XTOL3 : SecondCountableTopology (spTQ7QWEGU2GKJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBT7MKTLRPNFQ Shared01.factPP64US3IJVRF («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factSEVVJ63EQM7E : ¬(TopologyByExample.EmbeddableInRealLine (spTQ7QWEGU2GKJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZW3QYSVWOWAB («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factR7D2P2UBUJS3 : ¬(∃ o : LinearOrder (spTQ7QWEGU2GKJ), @OrderTopology (spTQ7QWEGU2GKJ) _ o.toPreorder) := by
  have h1283 : (SecondCountableTopology (spTQ7QWEGU2GKJ)) → (∃ o : LinearOrder (spTQ7QWEGU2GKJ), @OrderTopology (spTQ7QWEGU2GKJ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spTQ7QWEGU2GKJ)) := by
    clear * -
    let X : Type _ := spTQ7QWEGU2GKJ
    intro h1 h2
    let : SecondCountableTopology (spTQ7QWEGU2GKJ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spTQ7QWEGU2GKJ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spTQ7QWEGU2GKJ))
  have h1278 : ¬(∃ o : LinearOrder (spTQ7QWEGU2GKJ), @OrderTopology (spTQ7QWEGU2GKJ) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spTQ7QWEGU2GKJ)) (∃ o : LinearOrder (spTQ7QWEGU2GKJ), @OrderTopology (spTQ7QWEGU2GKJ) _ o.toPreorder) (SecondCountableTopology (spTQ7QWEGU2GKJ)) factSHO63G6XTOL3 factSEVVJ63EQM7E h1283
  exact h1278
private theorem fact3ITEQZNC27XH : ¬(TopologyByExample.DimAtMostOneSpace (spTQ7QWEGU2GKJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTCBHTP2A6ZXP («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factCIN2PO6YUDIG : TopologyByExample.FiniteDimensionalSpace (spTQ7QWEGU2GKJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5SAU2OFNOG4O Shared01.factYDDB7TX3EMPY («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factGQ5G3UC3JLVC : TopologyByExample.CountableDimensionalSpace (spTQ7QWEGU2GKJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZDS34OKY6BV2 Shared01.factRDNBMO6YDZKK («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factI4M67P2NV26S : TopologyByExample.WeaklyInfiniteDimensionalSpace (spTQ7QWEGU2GKJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHCNIYY7Z4PX2 Shared01.factF7ZVWSSOD6A3 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factON63Z7QTO26Z : TopologicalSpace.IsCompletelyMetrizableSpace (spTQ7QWEGU2GKJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.factNVS6DRUNDKVS («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factSMD5XKY65B75 : TopologicalSpace.SeparableSpace (spTQ7QWEGU2GKJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factU5X243DMUWUE («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYO4W6OLHZPDY : Nonempty (OnePoint ℕ) := by
  have h1299 : Nonempty (OnePoint ℕ) := inferInstance
  exact h1299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition35K5G4BI2PVC : Nonempty (ℕ × OnePoint ℕ) := by
  have h1298 : Nonempty ℕ := conditionA2PR2OKYK3HD
  let : Nonempty ℕ := h1298
  have h1300 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  let : Nonempty (OnePoint ℕ) := h1300
  have h1297 : Nonempty (ℕ × OnePoint ℕ) := inferInstance
  exact h1297
private theorem factRT7NFEKIPEP3 : ¬(PreconnectedSpace (spU72OM5E27KIY)) :=
  have _h1301 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1302 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factC4H23OHUEWZ2 : ¬(TopologyByExample.PathPreconnectedSpace (spU72OM5E27KIY)) :=
  have _h1305 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1306 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factVPLAAKWJO67M : ZeroDimensionalSpace (OnePoint ℕ) :=
  propLogicVSDGXN4GWEPC _ _ _ Shared01.factBDRKDOJASCVW Shared01.factCB4WWIUZAGXW («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem factMPGJMDRECSKY : ¬(LocallyPathConnectedSpace (OnePoint ℕ)) :=
  propLogic7P4VMALEVM6E _ _ _ Shared01.factRIOATYKJ23KW Shared01.factKE7NWQH5YH4U (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint ℕ)))
private theorem factQ6OVP5UW4C3O : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factVPLAAKWJO67M factMPGJMDRECSKY (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (OnePoint ℕ)))
private theorem factB6ZIFGLAGZ5V : ¬(LocallyConnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h1316 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1317 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogic7WTFSRG6QWBW _ _ _ factQ6OVP5UW4C3O («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factDQHB4C3CMCUS : ¬(LocallyConnectedSpace (spU72OM5E27KIY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factB6ZIFGLAGZ5V («conditional_rule.sum-locally-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factWZ5PKJEABS35 : ¬(TopologyByExample.BiconnectedSpace (spU72OM5E27KIY)) :=
  propLogicHSOW4744KAQM _ _ factRT7NFEKIPEP3 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spU72OM5E27KIY)))
private theorem factNYRTREZUBIYC : ¬(TopologyByExample.HasDispersionPoint (spU72OM5E27KIY)) :=
  propLogicBTI3WTX5LYSO _ _ factWZ5PKJEABS35 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spU72OM5E27KIY)))
private theorem factSYFIHRKQ3QXY : TopologyByExample.TotallyPathDisconnectedSpace (spU72OM5E27KIY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKD2KDXNWNKB5 Shared01.factX6PWE6IA6AF2 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factWKPIAHHWKYED : ¬(TotallyDisconnectedSpace (spU72OM5E27KIY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factASDU3EXRFYQA («conditional_rule.sum-totally-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factBHBIK6GA4GJH : ¬(TotallySeparatedSpace (spU72OM5E27KIY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2SZPQIRKX6WT («conditional_rule.sum-totally-separated» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factGMHM7QIK3LQ2 : ¬(ZeroDimensionalSpace (spU72OM5E27KIY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact66KNXGPLYJV6 («conditional_rule.sum-zero-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factR6KULNALZ7T7 : ¬(TopologyByExample.ScatteredSpace (spU72OM5E27KIY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPGTW7FUHVHIN («conditional_rule.sum-scattered» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factGTMIOKYY2S5S : ¬(DiscreteTopology (spU72OM5E27KIY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGCM5ISQDUGI5 («conditional_rule.sum-discrete» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact5U2OBOW3O5CX : TopologyByExample.PunctiformSpace (spU72OM5E27KIY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPGKGM6BUP4AX Shared01.factXH76HORJJVBB («conditional_rule.sum-punctiform» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factOA62HPNR3LQT : TopologyByExample.HasCountableDispersionSet (spU72OM5E27KIY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFGDDT4ZYAZ7O Shared01.factHZNGNVDXYXCB («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factBPD7TJK6RTAV : ¬(ContractibleSpace (spU72OM5E27KIY)) :=
  propLogicHSOW4744KAQM _ _ factC4H23OHUEWZ2 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spU72OM5E27KIY)))
private theorem factCQ2WRNPT2B5R : ¬(TopologyByExample.FixedPointProperty (spU72OM5E27KIY)) :=
  propLogicBTI3WTX5LYSO _ _ factRT7NFEKIPEP3 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spU72OM5E27KIY)))
private theorem factEALFXD5NEGMN : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h1346 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1347 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicLPSBYM6D73SM _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factL2UW437FCIOD : ¬(CompactSpace (spU72OM5E27KIY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factEALFXD5NEGMN («conditional_rule.sum-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact7TDAD4SOZ2DA : ¬(LocallyCompactSpace (spU72OM5E27KIY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAT243JXJ5H5D («conditional_rule.sum-locally-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factDJ7EKFBJHZLD : ¬(SigmaCompactSpace (spU72OM5E27KIY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factO5NCFLJJIQSD («conditional_rule.sum-sigma-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact3LJZAYE55AZW : ¬(TopologyByExample.NowhereLocallyCompactSpace (spU72OM5E27KIY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHA2UNB5UQKVP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact5G7XMBBZR426 : TopologyByExample.HasIsolatedPoint (spU72OM5E27KIY) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.fact6BHCMRQNJLOF («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact63YBFG4RYJ6B : ¬(TopologyByExample.HomogeneousSpace (spU72OM5E27KIY)) :=
  have _h1359 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1360 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared01.factIBDRQIKXXKRL Shared01.factASDU3EXRFYQA («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factRETI4AABDGWK : ¬(TopologyByExample.BihomogeneousSpace (spU72OM5E27KIY)) :=
  propLogicHSOW4744KAQM _ _ fact63YBFG4RYJ6B (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spU72OM5E27KIY)))
private theorem factEFQUJEMJSZH5 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spU72OM5E27KIY)) :=
  propLogicO7MRA3QZIUNU _ _ _ _ _ _ _ Shared01.factIUSZZPVZLBLT Shared01.factPP64US3IJVRF Shared01.factEC7ISC5LBEZI Shared01.factGCM5ISQDUGI5 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factL2IR2S75YEQK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spU72OM5E27KIY)) :=
  propLogicHSOW4744KAQM _ _ factRETI4AABDGWK (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spU72OM5E27KIY)))
private theorem factB57HOVINYIEO : ¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ)) :=
  have _h1370 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1371 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factJU4KHHLGQA5Z : ¬(TopologyByExample.RigidSpace (spU72OM5E27KIY)) :=
  propLogicAQEP42RROULG _ _ _ factB57HOVINYIEO («conditional_rule.sum-not-rigid-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factNAXYMAWJXCM6 : SecondCountableTopology (spU72OM5E27KIY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factIUSZZPVZLBLT Shared01.factPP64US3IJVRF («conditional_rule.sum-second-countable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factOHPKZ7VYBHQJ : ¬(TopologyByExample.EmbeddableInRealLine (spU72OM5E27KIY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZW3QYSVWOWAB («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUHQK6CSFGWDX : ¬(∃ o : LinearOrder (spU72OM5E27KIY), @OrderTopology (spU72OM5E27KIY) _ o.toPreorder) := by
  have h1379 : (SecondCountableTopology (spU72OM5E27KIY)) → (∃ o : LinearOrder (spU72OM5E27KIY), @OrderTopology (spU72OM5E27KIY) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spU72OM5E27KIY)) := by
    clear * -
    let X : Type _ := spU72OM5E27KIY
    intro h1 h2
    let : SecondCountableTopology (spU72OM5E27KIY) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spU72OM5E27KIY))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spU72OM5E27KIY))
  have h1374 : ¬(∃ o : LinearOrder (spU72OM5E27KIY), @OrderTopology (spU72OM5E27KIY) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spU72OM5E27KIY)) (∃ o : LinearOrder (spU72OM5E27KIY), @OrderTopology (spU72OM5E27KIY) _ o.toPreorder) (SecondCountableTopology (spU72OM5E27KIY)) factNAXYMAWJXCM6 factOHPKZ7VYBHQJ h1379
  exact h1374
private theorem factOYZWRYS2WN6W : ¬(TopologyByExample.DimAtMostOneSpace (spU72OM5E27KIY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTCBHTP2A6ZXP («conditional_rule.sum-dim-at-most-one» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factYFDK6CI5RPLX : TopologyByExample.FiniteDimensionalSpace (OnePoint ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factKKXKMMLHL6XY (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
private theorem factQXAQI7GBWCND : TopologyByExample.FiniteDimensionalSpace (ℕ × OnePoint ℕ) :=
  propLogicPEIO6K2X23SX _ _ _ _ _ _ _ _ Shared01.factRSWT63ZE73VV factYFDK6CI5RPLX («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factFBCSNKGTXVPT : TopologyByExample.FiniteDimensionalSpace (spU72OM5E27KIY) :=
  propLogicWZFWVUAVDWQS _ _ _ factQXAQI7GBWCND Shared01.factYDDB7TX3EMPY («conditional_rule.sum-finite-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact5QRHF5OVASSD : TopologyByExample.CountableDimensionalSpace (spU72OM5E27KIY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQPSU7SUMK5LZ Shared01.factRDNBMO6YDZKK («conditional_rule.sum-countable-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factY4WNLWU5CPA5 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spU72OM5E27KIY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factN77ET5ENW62D Shared01.factF7ZVWSSOD6A3 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact55JVKWL76SSD : TopologicalSpace.IsCompletelyMetrizableSpace (spU72OM5E27KIY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAZSG2AKP6HRF Shared01.factNVS6DRUNDKVS («conditional_rule.sum-completely-metrizable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factVTS4SSSE37CV : TopologicalSpace.SeparableSpace (spU72OM5E27KIY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7UGBBLVBYPAB Shared01.factU5X243DMUWUE («conditional_rule.sum-separable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factY54MXYEA6DH4 : T1Space TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ fact4IBEL3FCQMRG (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
private theorem factXZCH5RVHZGQG : TopologyByExample.HasClosedPoint TopologyByExample.CompleteErdos :=
  have _h1400 : Nonempty TopologyByExample.CompleteErdos := conditionIH4VXX5LKQPN
  propLogicOVQ5B3QYRHE2 _ _ factY54MXYEA6DH4 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompleteErdos)))
private theorem factWZT7ZFWZ743D : ¬(PreconnectedSpace (spVB44VGBS3TC6)) :=
  propLogic6GPTSBCZLQNZ _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factR65YE3TFKFCS («conditional_rule.wedge-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factSWLKKCHVIKPU : ¬(TopologyByExample.PathPreconnectedSpace (spVB44VGBS3TC6)) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factU43GAX5HT2PZ («conditional_rule.wedge-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact67GMCQQBSHP2 : ¬(LocallyConnectedSpace (spVB44VGBS3TC6)) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factZ66TQWN3CUB6 («conditional_rule.wedge-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact36F6JXBWUSU4 : ¬(TopologyByExample.BiconnectedSpace (spVB44VGBS3TC6)) :=
  propLogicHSOW4744KAQM _ _ factWZT7ZFWZ743D (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spVB44VGBS3TC6)))
private theorem factC5BEL5UDUY2S : ¬(TopologyByExample.HasDispersionPoint (spVB44VGBS3TC6)) :=
  propLogicBTI3WTX5LYSO _ _ fact36F6JXBWUSU4 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spVB44VGBS3TC6)))
private theorem factI4OUZZLQ2YBW : TopologyByExample.TotallyPathDisconnectedSpace (spVB44VGBS3TC6) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factJENTAEOU43NR factSNRIEUCJEJWH («conditional_rule.wedge-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factEAZ6LIG24CFC : TotallyDisconnectedSpace (spVB44VGBS3TC6) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factY4JKAKQJQ4AV factDTQI6CRHZTXY («conditional_rule.wedge-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factB66L2OI5ADP3 : TotallySeparatedSpace (spVB44VGBS3TC6) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factXVIM4DI57N57 factLRSZ74KRNLN5 («conditional_rule.wedge-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact23W6HU4ZCSSS : ¬(ZeroDimensionalSpace (spVB44VGBS3TC6)) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG factIW2V5CS7FLJT («conditional_rule.wedge-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factODOBIGKBZEG2 : ¬(TopologyByExample.ScatteredSpace (spVB44VGBS3TC6)) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factNNXT7O6VL4F6 («conditional_rule.wedge-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factEDRB6ZGRRVHD : ¬(DiscreteTopology (spVB44VGBS3TC6)) :=
  propLogic6GPTSBCZLQNZ _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factM6MNJHGZ2VKI («conditional_rule.wedge-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factGQRUE344T5H2 : TopologyByExample.PunctiformSpace (spVB44VGBS3TC6) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factY2RQGTUFGCS6 fact2YOLV4B4J2B3 («conditional_rule.wedge-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factN2HPYBUNRYJ7 : TopologyByExample.HasCountableDispersionSet (spVB44VGBS3TC6) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factOILS73XWGSG5 factKXVUPSERQITQ («conditional_rule.wedge-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factMFMHVMGC4YKQ : ¬(ContractibleSpace (spVB44VGBS3TC6)) :=
  propLogicBRA6HR2YBC7K _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factF6K452PFFS6X («conditional_rule.wedge-contractible-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factEX4B5CR5JFSJ : ¬(TopologyByExample.FixedPointProperty (spVB44VGBS3TC6)) :=
  propLogic6GPTSBCZLQNZ _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.fact5ITE72PPFH2G («conditional_rule.wedge-fixed-point-property» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factA2HJJK3YZEND : ¬(CompactSpace (spVB44VGBS3TC6)) :=
  propLogicND7UIFLPMVEB _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG factZ34QH5KXSQCR («conditional_rule.wedge-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factTVB2RLMYKUA7 : ¬(LocallyCompactSpace (spVB44VGBS3TC6)) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG factIOGLGPTAGWOP («conditional_rule.wedge-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factH4XFZCZ7RXOC : ¬(SigmaCompactSpace (spVB44VGBS3TC6)) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG factI5CFL6PW7EGS («conditional_rule.wedge-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factOO6RS4SGQ2NG : ¬(TopologyByExample.NowhereLocallyCompactSpace (spVB44VGBS3TC6)) :=
  propLogicE76FKGKXCMYL _ _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factE6LKLEVN3DST Shared01.factTTOL2UZI6OBG Shared01.fact3U4CR55TYHCD («conditional_rule.wedge-not-nlc-lc-crowded» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factOR6A2HT42NHG : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_hasIsolatedPoint
private theorem fact4HK4R527UIPJ : ¬(TopologyByExample.HasIsolatedPoint (spVB44VGBS3TC6)) :=
  propLogic3B3CP5MH2FF6 _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.fact3U4CR55TYHCD factOR6A2HT42NHG («conditional_rule.wedge-no-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factCLKXQOUXGXGO : ¬(TopologyByExample.HomogeneousSpace (spVB44VGBS3TC6)) :=
  propLogicASEOHSQB37IL _ _ _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factE6LKLEVN3DST Shared01.factTTOL2UZI6OBG Shared01.fact3U4CR55TYHCD factYMJUHEECC4SR («conditional_rule.wedge-not-homogeneous-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factFOSGGYOFPINY : ¬(TopologyByExample.BihomogeneousSpace (spVB44VGBS3TC6)) :=
  propLogicHSOW4744KAQM _ _ factCLKXQOUXGXGO (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spVB44VGBS3TC6)))
private theorem factMKI5EUGKV6XC : SecondCountableTopology (spVB44VGBS3TC6) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factBT7MKTLRPNFQ factMNM6XD2QTNDB («conditional_rule.wedge-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factQBMXGRGDTS2F : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spVB44VGBS3TC6)) :=
  propLogicFXB6R2WNAJ3E _ _ _ _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factE6LKLEVN3DST factMKI5EUGKV6XC Shared01.factTTOL2UZI6OBG Shared01.fact3U4CR55TYHCD factYMJUHEECC4SR («conditional_rule.wedge-not-cdh-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factBSZNH56ZYC2H : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spVB44VGBS3TC6)) :=
  propLogicHSOW4744KAQM _ _ factFOSGGYOFPINY (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spVB44VGBS3TC6)))
private theorem factHMJAUIAYAGAG : T2Space (spVB44VGBS3TC6) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factE6LKLEVN3DST fact4IBEL3FCQMRG («conditional_rule.wedge-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem fact3ONGPDA6V6KR : ¬(TopologyByExample.AbelianHomeomorphismGroup (spVB44VGBS3TC6)) :=
  propLogicMNJ2OUKNYPB7 _ _ _ _ _ _ factGQRUE344T5H2 factHMJAUIAYAGAG factMKI5EUGKV6XC fact4HK4R527UIPJ factOO6RS4SGQ2NG (fun _ _ _ _ h5 ↦ «conditional_rule.crowded-punctiform-abelian-homeo-implies-nowhere-locally-compact» (X := (spVB44VGBS3TC6)) (h5 := h5))
private theorem fact35YPUUW56O3D : ¬(TopologyByExample.RigidSpace (spVB44VGBS3TC6)) :=
  propLogicBTI3WTX5LYSO _ _ fact3ONGPDA6V6KR (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (spVB44VGBS3TC6)))
private theorem factRO7YVFLRDAWO : ¬(TopologyByExample.EmbeddableInRealLine (spVB44VGBS3TC6)) :=
  propLogicN4OVQI26BDIL _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG factIMGF5T24O622 («conditional_rule.wedge-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHD2Z7C5C6JNG : ¬(∃ o : LinearOrder (spVB44VGBS3TC6), @OrderTopology (spVB44VGBS3TC6) _ o.toPreorder) := by
  have h1460 : (SecondCountableTopology (spVB44VGBS3TC6)) → (∃ o : LinearOrder (spVB44VGBS3TC6), @OrderTopology (spVB44VGBS3TC6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spVB44VGBS3TC6)) := by
    clear * -
    let X : Type _ := spVB44VGBS3TC6
    intro h1 h2
    let : SecondCountableTopology (spVB44VGBS3TC6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spVB44VGBS3TC6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spVB44VGBS3TC6))
  have h1457 : ¬(∃ o : LinearOrder (spVB44VGBS3TC6), @OrderTopology (spVB44VGBS3TC6) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spVB44VGBS3TC6)) (∃ o : LinearOrder (spVB44VGBS3TC6), @OrderTopology (spVB44VGBS3TC6) _ o.toPreorder) (SecondCountableTopology (spVB44VGBS3TC6)) factMKI5EUGKV6XC factRO7YVFLRDAWO h1460
  exact h1457
private theorem factBWGHAI7F6YZY : TopologyByExample.DimAtMostOneSpace (spVB44VGBS3TC6) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.fact5VIXBCMLH6JQ fact2ZR4E4KARKNJ («conditional_rule.wedge-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factTKR3NTGBOH76 : TopologyByExample.FiniteDimensionalSpace (spVB44VGBS3TC6) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.fact5SAU2OFNOG4O factMZ2VO7WXSTUS («conditional_rule.wedge-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factWCK3KAVVXHTC : TopologyByExample.CountableDimensionalSpace (spVB44VGBS3TC6) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factZDS34OKY6BV2 factD2QAZVJWBECL («conditional_rule.wedge-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factRSNTYPB2JALH : TopologyByExample.WeaklyInfiniteDimensionalSpace (spVB44VGBS3TC6) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factHCNIYY7Z4PX2 factBQUV7SHM7RAT («conditional_rule.wedge-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factXQIQKC2QAM34 : TopologicalSpace.IsCompletelyMetrizableSpace (spVB44VGBS3TC6) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factF3TXXHE7LFMZ factYF7BEMTEIO6M («conditional_rule.wedge-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
private theorem factMBQUGJLTIZ2E : TopologicalSpace.SeparableSpace (spVB44VGBS3TC6) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 factXZCH5RVHZGQG Shared01.factK6ZP6FDQYJS2 factCWOJQEBNC5RM («conditional_rule.wedge-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdos)))
-- 1110000000000100010000000000000: product(hilbert-cube, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (ContractibleSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)))) := ⟨Shared01.factSJLG26TS5YOE, Shared01.factT7BX5CTGDLA4, Shared01.fact3YASZ362B6MH, Shared01.factGVDG54M2HSBO, Shared01.fact3S6JZTEVQ45Y, Shared01.factILCBUHKY26W5, Shared01.fact4PWAS33EEYIX, Shared01.factA3KCLEELXOGX, Shared01.factDK4KPX7NILBM, Shared01.factVKMTDPX37K2W, Shared01.factKOYWHMN6GSDX, Shared01.factRCKFLFLUHYJY, Shared01.factSBHXNWAZXRRZ, Shared01.factILXVSJHL4WWW, Shared01.factPBVP5XFRIUH6, Shared01.factTMA5YXBVYUJZ, Shared01.factEIJ2DJ74UAWH, Shared01.fact5WNBKGRVZXCZ, Shared01.factFVXMEBFS2ICB, Shared01.factH2FC6XN6EVXY, fact4Y6NCOAQEAI2, factF3HLLBAW4WCE, factTL3CFGYTMUTG, factKF23GZ7XD7F7, Shared01.factKJM6VXANJZGI, factK2K2BONE5AWW, Shared01.fact36IBAYFO5PIT, Shared01.factNW5OFE5Z7ZJJ, Shared01.factIN2RS5PTNDN7, Shared01.factHPGBIBNDS6MO, Shared01.factSWZU4OHN2FJX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (139271 : Nat).testBit i.val) :=
  Core.mk_realises 139271 (dec_true Shared01.factSJLG26TS5YOE) (dec_true Shared01.factT7BX5CTGDLA4) (dec_true Shared01.fact3YASZ362B6MH) (dec_false Shared01.factGVDG54M2HSBO) (dec_false Shared01.fact3S6JZTEVQ45Y) (dec_false Shared01.factILCBUHKY26W5) (dec_false Shared01.fact4PWAS33EEYIX) (dec_false Shared01.factA3KCLEELXOGX) (dec_false Shared01.factDK4KPX7NILBM) (dec_false Shared01.factVKMTDPX37K2W) (dec_false Shared01.factKOYWHMN6GSDX) (dec_false Shared01.factRCKFLFLUHYJY) (dec_false Shared01.factSBHXNWAZXRRZ) (dec_true Shared01.factILXVSJHL4WWW) (dec_false Shared01.factPBVP5XFRIUH6) (dec_false Shared01.factTMA5YXBVYUJZ) (dec_false Shared01.factEIJ2DJ74UAWH) (dec_true Shared01.fact5WNBKGRVZXCZ) (dec_false Shared01.factFVXMEBFS2ICB) (dec_false Shared01.factH2FC6XN6EVXY) (dec_false fact4Y6NCOAQEAI2) (dec_false factF3HLLBAW4WCE) (dec_false factTL3CFGYTMUTG) (dec_false factKF23GZ7XD7F7) (dec_false Shared01.factKJM6VXANJZGI) (dec_false factK2K2BONE5AWW) (dec_false Shared01.fact36IBAYFO5PIT) (dec_false Shared01.factNW5OFE5Z7ZJJ) (dec_false Shared01.factIN2RS5PTNDN7) (dec_false Shared01.factHPGBIBNDS6MO) (dec_false Shared01.factSWZU4OHN2FJX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139271 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨Shared01.factIIKCK2F3BDKF, Shared01.fact6DTYSPBH7H5Q⟩, realises15⟩
-- 0000000000000001110100000000000: sum(one-point-compactification(discrete-naturals), hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)))) := ⟨fact5KPJU42FLWAT, factSYGXCKHLZHYL, factUACPNGO2GCSN, factV24VDDYRZ4BF, fact7JRIXCIR6GEO, factLUQ3MGYDVKS7, factH2OTX6S6TC75, factQREFBYTWD2UY, factFAYAHEJB4XWY, factNEIOAVXNZ4EE, factJVJPC5CUYOLI, factDBCVSZK6DZNG, factBHG7IU24HHSG, factOVARDVSEDBPF, fact6W4E5YZLY7LU, factSHZRXAI7J4EK, factKFFNCVYFKWFI, factKHNIVD3QNKE7, factRCE2BJERAQAV, factQPSMBFFCGXED, fact4BZR2ERRDJJS, factDKSNQSXEJKOI, factNFS3KLMKJ4DR, factQ272KD2GQV4P, fact7VWIM47ZD5IR, factCWZWPEQKOTW3, factLP5CXJJLUXYM, fact7OHIXV4ORNLP, fact5VOFBB6XAGU4, fact7KADVCE7JOIZ, factCG2RSO24KNK4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)) = (fun i ↦ (753664 : Nat).testBit i.val) :=
  Core.mk_realises 753664 (dec_false fact5KPJU42FLWAT) (dec_false factSYGXCKHLZHYL) (dec_false factUACPNGO2GCSN) (dec_false factV24VDDYRZ4BF) (dec_false fact7JRIXCIR6GEO) (dec_false factLUQ3MGYDVKS7) (dec_false factH2OTX6S6TC75) (dec_false factQREFBYTWD2UY) (dec_false factFAYAHEJB4XWY) (dec_false factNEIOAVXNZ4EE) (dec_false factJVJPC5CUYOLI) (dec_false factDBCVSZK6DZNG) (dec_false factBHG7IU24HHSG) (dec_false factOVARDVSEDBPF) (dec_false fact6W4E5YZLY7LU) (dec_true factSHZRXAI7J4EK) (dec_true factKFFNCVYFKWFI) (dec_true factKHNIVD3QNKE7) (dec_false factRCE2BJERAQAV) (dec_true factQPSMBFFCGXED) (dec_false fact4BZR2ERRDJJS) (dec_false factDKSNQSXEJKOI) (dec_false factNFS3KLMKJ4DR) (dec_false factQ272KD2GQV4P) (dec_false fact7VWIM47ZD5IR) (dec_false factCWZWPEQKOTW3) (dec_false factLP5CXJJLUXYM) (dec_false fact7OHIXV4ORNLP) (dec_false fact5VOFBB6XAGU4) (dec_false fact7KADVCE7JOIZ) (dec_false factCG2RSO24KNK4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753664 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ → unitInterval)), inferInstance, ⟨factJVYZBUJJUDKF, factPEI3XWTBUTNF⟩, realises33⟩
-- 0000000000000000110000100000000: sum(hilbert-cube, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))))) := ⟨factKQMDI6CYTBEG, fact7HUUUWOFOTBB, factGBHHI62UNY6V, factW33P7RRM5UTF, factP6RACV6HCARV, factA6TX7AXVJGR3, fact7CQCVBX7R5R3, factKA675476T56J, factAN3NVFW6C37L, fact4UQWEOS7LOVH, fact2LLHWW4OLRVN, factPURSKFJS2ESQ, factAXIRQUXK3ZVQ, factTE3LCMUH6I6W, factXXYHJBWYKIBP, fact6UGJJHPQ3HSC, factAY76WY3Q2BRX, factN2XTJTGAYKGF, factVMOMNNN5FEYH, factHDZCA4F2DFMC, factOJGXB5A6ROY4, factNSYECQ2G2ZPH, factBLF5GA53O7YG, factYLARBCKX6FSC, fact7VSC36ZDSPN3, factLJ56MKW473WZ, factZDPRP3XS6VV6, factHKVCBYEVGTU2, fact2GRLXWM3G244, factIYRME7I4GIHC, factQKTJLKZRV2ME⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  Core.mk_realises 4390912 (dec_false factKQMDI6CYTBEG) (dec_false fact7HUUUWOFOTBB) (dec_false factGBHHI62UNY6V) (dec_false factW33P7RRM5UTF) (dec_false factP6RACV6HCARV) (dec_false factA6TX7AXVJGR3) (dec_false fact7CQCVBX7R5R3) (dec_false factKA675476T56J) (dec_false factAN3NVFW6C37L) (dec_false fact4UQWEOS7LOVH) (dec_false fact2LLHWW4OLRVN) (dec_false factPURSKFJS2ESQ) (dec_false factAXIRQUXK3ZVQ) (dec_false factTE3LCMUH6I6W) (dec_false factXXYHJBWYKIBP) (dec_false fact6UGJJHPQ3HSC) (dec_true factAY76WY3Q2BRX) (dec_true factN2XTJTGAYKGF) (dec_false factVMOMNNN5FEYH) (dec_false factHDZCA4F2DFMC) (dec_false factOJGXB5A6ROY4) (dec_false factNSYECQ2G2ZPH) (dec_true factBLF5GA53O7YG) (dec_false factYLARBCKX6FSC) (dec_false fact7VSC36ZDSPN3) (dec_false factLJ56MKW473WZ) (dec_false factZDPRP3XS6VV6) (dec_false factHKVCBYEVGTU2) (dec_false fact2GRLXWM3G244) (dec_false factIYRME7I4GIHC) (dec_false factQKTJLKZRV2ME)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4390912 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨factIAAQZ6XPZBY4, factHW5DNYSITOXI⟩, realises37⟩
-- 0000000000000001110000100000000: sum(cantor-set, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → unitInterval)))) := ⟨factI7VHKREFCDF7, fact5EKL6OVLVMAF, factNFUGFH2P6M2I, factXGWHNDTTRXTC, factZ6DTDL4OG4IZ, fact7G7LNIAO4HTD, factIF7WHB55B6YW, factFYZIKY6S55OJ, fact7LZ2FN5E4GPR, fact4RJYQZCSNCHB, factNTQ75VD2TDZX, factDX3G5SPKMDKP, factNNNKR7VUUNKI, factJEGNFSUGL44X, factB262AGXUPAET, factQUVSP3KO3K4L, factMTGWD6EVKSAU, factWKUVW7Y74NGO, factRFUDEBD6L6PM, fact3TJQJ6OUMXFN, factECSM7RWK4KKV, factGGF4MNPFCCJQ, factSANTPKM34PO7, factSHXUJ53PQILI, factED4QZEZQBJ4Z, factNTAET5JYBYSH, factNNGRACOUDP7I, factK6WTGZEH2RVF, factSUPOW225UJ5X, fact72K3SQXAZLNN, factRNQFCP7WYQO3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  Core.mk_realises 4423680 (dec_false factI7VHKREFCDF7) (dec_false fact5EKL6OVLVMAF) (dec_false factNFUGFH2P6M2I) (dec_false factXGWHNDTTRXTC) (dec_false factZ6DTDL4OG4IZ) (dec_false fact7G7LNIAO4HTD) (dec_false factIF7WHB55B6YW) (dec_false factFYZIKY6S55OJ) (dec_false fact7LZ2FN5E4GPR) (dec_false fact4RJYQZCSNCHB) (dec_false factNTQ75VD2TDZX) (dec_false factDX3G5SPKMDKP) (dec_false factNNNKR7VUUNKI) (dec_false factJEGNFSUGL44X) (dec_false factB262AGXUPAET) (dec_true factQUVSP3KO3K4L) (dec_true factMTGWD6EVKSAU) (dec_true factWKUVW7Y74NGO) (dec_false factRFUDEBD6L6PM) (dec_false fact3TJQJ6OUMXFN) (dec_false factECSM7RWK4KKV) (dec_false factGGF4MNPFCCJQ) (dec_true factSANTPKM34PO7) (dec_false factSHXUJ53PQILI) (dec_false factED4QZEZQBJ4Z) (dec_false factNTAET5JYBYSH) (dec_false factNNGRACOUDP7I) (dec_false factK6WTGZEH2RVF) (dec_false factSUPOW225UJ5X) (dec_false fact72K3SQXAZLNN) (dec_false factRNQFCP7WYQO3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4423680 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨factIBWEVUU3XFJH, factCXURSANGXSRG⟩, realises38⟩
-- 0000000000000000110100100000000: sum(hilbert-cube, sum(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) := ⟨factVJBZITNNLUSV, factIJEBJUT64FRX, factN5SOV2SLXXBG, factS7E4SHNNP23R, factT3C4X7ADMLOB, factNU3LKPJVIYMN, fact5WBS7JGZVYVF, fact6H4YQN3EAGPQ, factPDXYUWB2WKMD, factBMNAKXYFUGJ4, factXOVSR5CJUWYO, fact7W36PSMOCS2W, factADUT5D4ZSBZB, factKUE3POOXJHI7, factUT2OAJOWZRZC, factX6H2FKCWKJMZ, factLGMBF3APAGHE, factKX7TZ23NEZUR, factN6DVC2BNVC2H, factFEHEXQSMAEQF, factO2X7P3E3PJ77, factOGJ23URC5GGT, factKJJ47MGVTAUO, factW4HHWMYRTFX7, fact3SJ77PU25UJQ, factWIS26HVVGNI4, fact7JSW2OBZCLDS, factEO2DW4OCR5V5, factRWGKJWZRQBUN, factILJXA2IDXMRZ, factY5TLBZXMZNKG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))) = (fun i ↦ (4915200 : Nat).testBit i.val) :=
  Core.mk_realises 4915200 (dec_false factVJBZITNNLUSV) (dec_false factIJEBJUT64FRX) (dec_false factN5SOV2SLXXBG) (dec_false factS7E4SHNNP23R) (dec_false factT3C4X7ADMLOB) (dec_false factNU3LKPJVIYMN) (dec_false fact5WBS7JGZVYVF) (dec_false fact6H4YQN3EAGPQ) (dec_false factPDXYUWB2WKMD) (dec_false factBMNAKXYFUGJ4) (dec_false factXOVSR5CJUWYO) (dec_false fact7W36PSMOCS2W) (dec_false factADUT5D4ZSBZB) (dec_false factKUE3POOXJHI7) (dec_false factUT2OAJOWZRZC) (dec_false factX6H2FKCWKJMZ) (dec_true factLGMBF3APAGHE) (dec_true factKX7TZ23NEZUR) (dec_false factN6DVC2BNVC2H) (dec_true factFEHEXQSMAEQF) (dec_false factO2X7P3E3PJ77) (dec_false factOGJ23URC5GGT) (dec_true factKJJ47MGVTAUO) (dec_false factW4HHWMYRTFX7) (dec_false fact3SJ77PU25UJQ) (dec_false factWIS26HVVGNI4) (dec_false fact7JSW2OBZCLDS) (dec_false factEO2DW4OCR5V5) (dec_false factRWGKJWZRQBUN) (dec_false factILJXA2IDXMRZ) (dec_false factY5TLBZXMZNKG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915200 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))), inferInstance, ⟨factFBQR3BQL4OL2, fact7SRAJQ77LOUX⟩, realises42⟩
-- 0000000000000000110000000000111: sum(product(cantor-set, discrete-naturals), rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare))) := ⟨factAWO7OLON7G3A, factOPURLCDQ5Z3Y, factPSJXIUG3GEGQ, factX7TCTSQ2TAKT, factZFU43TYGMLEH, factEPFXTI4LXTR6, factCYIVLV7B5JQH, factUGPAQFJLJNVH, factV4SHUURJGYSD, factB6KT5OTHPHNE, factXEPQ7EYFUTXN, factNSB23CNOSDIB, factIORQXHOY2PVL, fact2KBIUHP5HQ3K, fact5NK7ZQPF74S7, factON4LAAHA5TBF, fact4LYWLCGA62ZQ, factFR3JOHQ4N225, factBSCOQL76B4CT, factMEO4TABQCB4Q, factGYFEBPF7XOFS, factDOR6ECQB65F5, factOIDJZVIXKOSM, factITX2DYOX3JW5, factFCFHNBTOENKO, factVQI2NHRWEV2W, fact5BWJ62WINKXP, factQMSP6T4IREM3, fact3IGSE5LIERQF, factBLYV7ME5WRYS, factNXTSG6LO3PHW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  Core.mk_realises 1879244800 (dec_false factAWO7OLON7G3A) (dec_false factOPURLCDQ5Z3Y) (dec_false factPSJXIUG3GEGQ) (dec_false factX7TCTSQ2TAKT) (dec_false factZFU43TYGMLEH) (dec_false factEPFXTI4LXTR6) (dec_false factCYIVLV7B5JQH) (dec_false factUGPAQFJLJNVH) (dec_false factV4SHUURJGYSD) (dec_false factB6KT5OTHPHNE) (dec_false factXEPQ7EYFUTXN) (dec_false factNSB23CNOSDIB) (dec_false factIORQXHOY2PVL) (dec_false fact2KBIUHP5HQ3K) (dec_false fact5NK7ZQPF74S7) (dec_false factON4LAAHA5TBF) (dec_true fact4LYWLCGA62ZQ) (dec_true factFR3JOHQ4N225) (dec_false factBSCOQL76B4CT) (dec_false factMEO4TABQCB4Q) (dec_false factGYFEBPF7XOFS) (dec_false factDOR6ECQB65F5) (dec_false factOIDJZVIXKOSM) (dec_false factITX2DYOX3JW5) (dec_false factFCFHNBTOENKO) (dec_false factVQI2NHRWEV2W) (dec_false fact5BWJ62WINKXP) (dec_false factQMSP6T4IREM3) (dec_true fact3IGSE5LIERQF) (dec_true factBLYV7ME5WRYS) (dec_true factNXTSG6LO3PHW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244800 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨factB3ROKDNANQOA, factKT55YJFL6M7R⟩, realises74⟩
-- 0000000000000001110000000000111: product(cantor-set, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.RigidSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.RigidSquare))) := ⟨factXSVDHSTX5TPS, fact23GHAIB2QO5U, factHJ5WGWASKSNS, fact2KC32BOPVJON, factTNYXZICXHOUD, factQ54EW5BC7O2R, fact7WQIUSD45JBD, factHH4YTAN5JJQV, factSQ4OINP64DUA, factPZHFPPN6KECW, factVI5SFOQYH3GM, fact3ZQTBHVD5HR5, factSVNW55XBNETZ, factGOJ37BW4A2DV, factKFTB3KUHZBZC, factY6VSWJ6ESWAP, factROSGQRFJTFAZ, factDXU267MVMMQA, factYGLTP2L4B3CC, factRQ4XVR7RBMQV, factVBSZPLV6CBIV, factRDK6GE3XJ3W5, factPVWNSAL6VLDW, factVQZ3R2YQVXXV, factL6PEFEXHVMME, factKF3PG63K2FJF, factR7UL6YTHOL2M, factTNJRKEHMJQDR, factYD367G7ZD7SS, factJEQHCUZBQXTO, factRVM6PEUHBSWJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.RigidSquare)) = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  Core.mk_realises 1879277568 (dec_false factXSVDHSTX5TPS) (dec_false fact23GHAIB2QO5U) (dec_false factHJ5WGWASKSNS) (dec_false fact2KC32BOPVJON) (dec_false factTNYXZICXHOUD) (dec_false factQ54EW5BC7O2R) (dec_false fact7WQIUSD45JBD) (dec_false factHH4YTAN5JJQV) (dec_false factSQ4OINP64DUA) (dec_false factPZHFPPN6KECW) (dec_false factVI5SFOQYH3GM) (dec_false fact3ZQTBHVD5HR5) (dec_false factSVNW55XBNETZ) (dec_false factGOJ37BW4A2DV) (dec_false factKFTB3KUHZBZC) (dec_true factY6VSWJ6ESWAP) (dec_true factROSGQRFJTFAZ) (dec_true factDXU267MVMMQA) (dec_false factYGLTP2L4B3CC) (dec_false factRQ4XVR7RBMQV) (dec_false factVBSZPLV6CBIV) (dec_false factRDK6GE3XJ3W5) (dec_false factPVWNSAL6VLDW) (dec_false factVQZ3R2YQVXXV) (dec_false factL6PEFEXHVMME) (dec_false factKF3PG63K2FJF) (dec_false factR7UL6YTHOL2M) (dec_false factTNJRKEHMJQDR) (dec_true factYD367G7ZD7SS) (dec_true factJEQHCUZBQXTO) (dec_true factRVM6PEUHBSWJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879277568 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.RigidSquare)), inferInstance, ⟨factF5KBZFHQI3PR, factAX7ABLYW43ZM⟩, realises77⟩
-- 1110000000000111110000001000111: rigid-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (PreconnectedSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare) ∧ (LocallyConnectedSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare)) ∧ (¬(DiscreteTopology TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare)) ∧ (ContractibleSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare) ∧ (CompactSpace TopologyByExample.RigidSquare) ∧ (LocallyCompactSpace TopologyByExample.RigidSquare) ∧ (SigmaCompactSpace TopologyByExample.RigidSquare) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidSquare)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidSquare) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare) := ⟨Shared01.factSZHDPGU4N6ZX, Shared01.factUSGR7NVFC6XS, Shared01.factAL3ISVXPI4FE, factPRDY5ZN6X4NT, Shared01.factAHYSGFAYZJKP, Shared01.factBZIXS7P5OS2R, Shared01.fact23LAGY4GUXUY, Shared01.factXSHB6T3VCXDS, Shared01.factJWOUX7XWTHEB, Shared01.factWKNQONNLHSMF, Shared01.factTBARWCBNV3TJ, Shared01.factN72QGPLBZWXQ, Shared01.factGMTBGSIZPCZE, Shared01.factD3U7F5XGOGDW, Shared01.factLHYBP2TRZZT5, Shared01.factDM6I6SGKD7C6, Shared01.factPGHJYHMYAZJO, Shared01.factKX45VQAOYXSO, Shared01.factPWC4K7GJXNT4, Shared01.factPK5SQBJWZM3G, Shared01.fact5B7LAJITDEH4, factR4TKHXYRHI5L, Shared01.factRZLCEUUYAKTS, factN6PDC36R67UR, Shared01.factYXIV3RDQQ2Z2, Shared01.fact4YJUOTCGMGOU, Shared01.factHDIPKDJR7POB, Shared01.factXSQCGGVWBCWI, Shared01.factJLCILHQU55O2, Shared01.fact2YPTSUVSKELW, Shared01.factZUPP5U53HMLQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow (TopologyByExample.RigidSquare) = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  Core.mk_realises 1896079367 (dec_true Shared01.factSZHDPGU4N6ZX) (dec_true Shared01.factUSGR7NVFC6XS) (dec_true Shared01.factAL3ISVXPI4FE) (dec_false factPRDY5ZN6X4NT) (dec_false Shared01.factAHYSGFAYZJKP) (dec_false Shared01.factBZIXS7P5OS2R) (dec_false Shared01.fact23LAGY4GUXUY) (dec_false Shared01.factXSHB6T3VCXDS) (dec_false Shared01.factJWOUX7XWTHEB) (dec_false Shared01.factWKNQONNLHSMF) (dec_false Shared01.factTBARWCBNV3TJ) (dec_false Shared01.factN72QGPLBZWXQ) (dec_false Shared01.factGMTBGSIZPCZE) (dec_true Shared01.factD3U7F5XGOGDW) (dec_true Shared01.factLHYBP2TRZZT5) (dec_true Shared01.factDM6I6SGKD7C6) (dec_true Shared01.factPGHJYHMYAZJO) (dec_true Shared01.factKX45VQAOYXSO) (dec_false Shared01.factPWC4K7GJXNT4) (dec_false Shared01.factPK5SQBJWZM3G) (dec_false Shared01.fact5B7LAJITDEH4) (dec_false factR4TKHXYRHI5L) (dec_false Shared01.factRZLCEUUYAKTS) (dec_false factN6PDC36R67UR) (dec_true Shared01.factYXIV3RDQQ2Z2) (dec_false Shared01.fact4YJUOTCGMGOU) (dec_false Shared01.factHDIPKDJR7POB) (dec_false Shared01.factXSQCGGVWBCWI) (dec_true Shared01.factJLCILHQU55O2) (dec_true Shared01.fact2YPTSUVSKELW) (dec_true Shared01.factZUPP5U53HMLQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896079367 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidSquare), inferInstance, ⟨Shared01.factHN6K5S4OXV2G, Shared01.fact6PRJAVDBNA2P⟩, realises100⟩
-- 0000011100011000000100000001111: sum(complete-erdos-space, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallySeparatedSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact6QZP5VLNQYI7, factDPUS6UWKZ3DA, factHZRG375Q4E6N, factGUIEZ7W7DX4J, factZUMXBSSSH3B4, fact2BLBL2STOP5H, factMXUQ6F4VQL7W, factGPFTS3KF23NX, factCA4VAQC5F2VQ, factFY4WKHBGM734, fact74UUZ62TYPHF, factCGSQHU4I2YNG, factKF372JKPURHO, factFWGCJTLIHYZT, factZFY4UQIR4HCA, factM75ZN3QBXSYR, fact4X2CNWXVJHNX, factHBWQDSO4EY6E, factZYVSL37PCJIY, factRMAXLVYTBXFH, factZTJOYPH2YU35, factMOY2XVNQZGDG, factALEAO4XEUYZ4, factGT4ZTEXBRLDX, factFWMCHDWRK2DV, fact5EVQ4XHXGIHR, factA4HP73NWEGY6, factXCBGV23GMDDQ, factCZFPOFMJV6EE, factXI7KGIEFNHGH, factVX5Q7JS4GRKR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2013796576 : Nat).testBit i.val) :=
  Core.mk_realises 2013796576 (dec_false fact6QZP5VLNQYI7) (dec_false factDPUS6UWKZ3DA) (dec_false factHZRG375Q4E6N) (dec_false factGUIEZ7W7DX4J) (dec_false factZUMXBSSSH3B4) (dec_true fact2BLBL2STOP5H) (dec_true factMXUQ6F4VQL7W) (dec_true factGPFTS3KF23NX) (dec_false factCA4VAQC5F2VQ) (dec_false factFY4WKHBGM734) (dec_false fact74UUZ62TYPHF) (dec_true factCGSQHU4I2YNG) (dec_true factKF372JKPURHO) (dec_false factFWGCJTLIHYZT) (dec_false factZFY4UQIR4HCA) (dec_false factM75ZN3QBXSYR) (dec_false fact4X2CNWXVJHNX) (dec_false factHBWQDSO4EY6E) (dec_false factZYVSL37PCJIY) (dec_true factRMAXLVYTBXFH) (dec_false factZTJOYPH2YU35) (dec_false factMOY2XVNQZGDG) (dec_false factALEAO4XEUYZ4) (dec_false factGT4ZTEXBRLDX) (dec_false factFWMCHDWRK2DV) (dec_false fact5EVQ4XHXGIHR) (dec_false factA4HP73NWEGY6) (dec_true factXCBGV23GMDDQ) (dec_true factCZFPOFMJV6EE) (dec_true factXI7KGIEFNHGH) (dec_true factVX5Q7JS4GRKR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013796576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdos) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨fact6S2B7EWMFXFZ, factGCFFZ5I4D3FH⟩, realises130⟩
-- 0000000000001001110000000111111: sum(cantor-set, three-closed-intervals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), @OrderTopology ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval))) := ⟨factH3I2AJAWLYSA, factDLGUZU6SYXTS, factTZ2V47VON4XD, factZ4Z7ABKNFJMJ, factDDL5CIX4XOZI, factEA7SELZ5EL5W, fact53JC4VTXQA6C, factGI5UCNSF6DPN, fact4XPT2FVVEXJH, factG5NIWAFU5OSJ, fact5U2Q37BFUJKV, factANXJVLGCN3RF, factKKOSNKZ6R65U, factIRJUPTTAH7HL, factHCHPWDVEUJR2, fact2UTP7VARA4KO, factFE3XWUCOV76S, fact4AR7XGSRNIAL, factZLPRIJZ5ZTSY, factDWU3ETRYRD7U, factJGIOJON27XIN, factBBQP2X3NXNVA, factC2IQRS23NTHZ, fact36MIMQVELV7R, factVYSLTRM46MME, factAB6ODCEIZGPF, factB5JXUNTFOVLO, factUBOMSRZFAZKB, fact4J5SFTJKT7DM, factDAX6TFXDWG6N, factW3M72XXPBNNI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  Core.mk_realises 2114162688 (dec_false factH3I2AJAWLYSA) (dec_false factDLGUZU6SYXTS) (dec_false factTZ2V47VON4XD) (dec_false factZ4Z7ABKNFJMJ) (dec_false factDDL5CIX4XOZI) (dec_false factEA7SELZ5EL5W) (dec_false fact53JC4VTXQA6C) (dec_false factGI5UCNSF6DPN) (dec_false fact4XPT2FVVEXJH) (dec_false factG5NIWAFU5OSJ) (dec_false fact5U2Q37BFUJKV) (dec_false factANXJVLGCN3RF) (dec_true factKKOSNKZ6R65U) (dec_false factIRJUPTTAH7HL) (dec_false factHCHPWDVEUJR2) (dec_true fact2UTP7VARA4KO) (dec_true factFE3XWUCOV76S) (dec_true fact4AR7XGSRNIAL) (dec_false factZLPRIJZ5ZTSY) (dec_false factDWU3ETRYRD7U) (dec_false factJGIOJON27XIN) (dec_false factBBQP2X3NXNVA) (dec_false factC2IQRS23NTHZ) (dec_false fact36MIMQVELV7R) (dec_false factVYSLTRM46MME) (dec_true factAB6ODCEIZGPF) (dec_true factB5JXUNTFOVLO) (dec_true factUBOMSRZFAZKB) (dec_true fact4J5SFTJKT7DM) (dec_true factDAX6TFXDWG6N) (dec_true factW3M72XXPBNNI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114162688 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((unitInterval ⊕ unitInterval) ⊕ unitInterval)), inferInstance, ⟨factIG2Y37REZPWE, fact33SR753OI3YV⟩, realises163⟩
-- 0000011110011000110100000111111: sum(cantor-set, sum(one-point-compactification(discrete-naturals), discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), @OrderTopology ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ)))) := ⟨fact4LSOU5ISUQ6X, factNAMQSLECDTXA, factTNIEFPNOUGUY, factR7NDMKJJ7PSH, factAFZSB4MBDMR7, factFS4DUKEZNKVU, factPUMBRDVM4VD7, fact2YP7OHXHTWDY, factZMNDDDGDHSYG, factH7254XEUPKDE, fact3AE7XIED2B3H, factZCMXRT2BO2K2, factDS4S7WZZY5NE, factA7F5P7KTQGNU, factXJMSURHX7SM2, factWAZ446LRVV3C, factBRU6PUEA67I2, factWOUSEITZSA5B, factAITSP7Q5FQUY, factYIWMTDO2VJVQ, factLA242642YJLO, fact4D5P23MQF2GE, fact25VFJIANCV35, factPGTY6Y3N7PZK, factGGOU6RGALEF6, factNTLLBPFOXBNI, fact2JDYG57HQQI4, factAWO6SGU3IZVB, factMOJ7IPKRCVF6, factALB3A2E4AG3B, factUXIFQYQAZ5AJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))) = (fun i ↦ (2114656736 : Nat).testBit i.val) :=
  Core.mk_realises 2114656736 (dec_false fact4LSOU5ISUQ6X) (dec_false factNAMQSLECDTXA) (dec_false factTNIEFPNOUGUY) (dec_false factR7NDMKJJ7PSH) (dec_false factAFZSB4MBDMR7) (dec_true factFS4DUKEZNKVU) (dec_true factPUMBRDVM4VD7) (dec_true fact2YP7OHXHTWDY) (dec_true factZMNDDDGDHSYG) (dec_false factH7254XEUPKDE) (dec_false fact3AE7XIED2B3H) (dec_true factZCMXRT2BO2K2) (dec_true factDS4S7WZZY5NE) (dec_false factA7F5P7KTQGNU) (dec_false factXJMSURHX7SM2) (dec_false factWAZ446LRVV3C) (dec_true factBRU6PUEA67I2) (dec_true factWOUSEITZSA5B) (dec_false factAITSP7Q5FQUY) (dec_true factYIWMTDO2VJVQ) (dec_false factLA242642YJLO) (dec_false fact4D5P23MQF2GE) (dec_false fact25VFJIANCV35) (dec_false factPGTY6Y3N7PZK) (dec_false factGGOU6RGALEF6) (dec_true factNTLLBPFOXBNI) (dec_true fact2JDYG57HQQI4) (dec_true factAWO6SGU3IZVB) (dec_true factMOJ7IPKRCVF6) (dec_true factALB3A2E4AG3B) (dec_true factUXIFQYQAZ5AJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114656736 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((OnePoint (ℕ)) ⊕ (ℕ))), inferInstance, ⟨factGQ3EY5NHIHXL, factVZ7VZWG2JIGM⟩, realises170⟩
-- 0000011110011000110100100111111: sum(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) := ⟨factDC5LFWUXYSWT, fact3F4C65CXRAHC, fact465TE6HFX35A, factGRWQWXNKO5WO, factDGUKL46EW3XE, fact6GQKHPC2KXTE, factQBQ34FCQLSQ7, factRDDYRZ7UEZOD, factJHCMLE6LJ6LQ, factJPWTD2S76Q3F, factWIUVRP2DMBNB, factFG4TOUSZY6IF, factFECYSSMCUBHK, fact5RJSM6ZSDQEV, factY6ZO4KN6AIIP, factSUKWDB4SKV4D, factY4BPNAGF6XZL, factG66A6Z3PRNCO, factA3MGTP7YVX2Y, factRWN65DZ5Z2L4, factXI65RDOQDEWS, factWTAFR762W3YG, factINZF2DEMNNX7, factYOHSOBBBDW2R, fact7HKQFLJLXFJD, factC5DAE5OHRCKL, factUFDXS6UFKQAK, factGOMPEDN2NDWE, factGBYGV7RMWOP3, fact7HKMDP2BWA5T, factR3LVFXDN6BFP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ)) = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  Core.mk_realises 2118851040 (dec_false factDC5LFWUXYSWT) (dec_false fact3F4C65CXRAHC) (dec_false fact465TE6HFX35A) (dec_false factGRWQWXNKO5WO) (dec_false factDGUKL46EW3XE) (dec_true fact6GQKHPC2KXTE) (dec_true factQBQ34FCQLSQ7) (dec_true factRDDYRZ7UEZOD) (dec_true factJHCMLE6LJ6LQ) (dec_false factJPWTD2S76Q3F) (dec_false factWIUVRP2DMBNB) (dec_true factFG4TOUSZY6IF) (dec_true factFECYSSMCUBHK) (dec_false fact5RJSM6ZSDQEV) (dec_false factY6ZO4KN6AIIP) (dec_false factSUKWDB4SKV4D) (dec_true factY4BPNAGF6XZL) (dec_true factG66A6Z3PRNCO) (dec_false factA3MGTP7YVX2Y) (dec_true factRWN65DZ5Z2L4) (dec_false factXI65RDOQDEWS) (dec_false factWTAFR762W3YG) (dec_true factINZF2DEMNNX7) (dec_false factYOHSOBBBDW2R) (dec_false fact7HKQFLJLXFJD) (dec_true factC5DAE5OHRCKL) (dec_true factUFDXS6UFKQAK) (dec_true factGOMPEDN2NDWE) (dec_true factGBYGV7RMWOP3) (dec_true fact7HKMDP2BWA5T) (dec_true factR3LVFXDN6BFP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118851040 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ)), inferInstance, ⟨fact5GSDMTWT664V, factO6GCY7QBHPJC⟩, realises180⟩
-- 0000010000001001110000000001111: sum(arcless-hereditarily-decomposable-continuum, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool))) := ⟨fact7CAWXUYJSAWH, factSXXCCUSHMLS4, fact6CKAFLD5P2KA, factYQCJBV3Q55JI, fact4DEH7RMWRGIP, factOIIX5TFVNQLH, factDUP74XVHYEGE, factB3SX6F27RJAB, factEQ2TELB3UWWC, fact45E4JUQIXQYQ, factMTFT7SSHCUFK, factLXNCLZBOANJH, factF5LVIALODTBC, factFOIRSRIMDIVP, factBPLRSKJJPMJN, factFY7CNDFVZP7Q, fact3ZXUY3VA5SQG, factUAUOFOLGELHR, factONY4F64KSON4, factH56UBG4MAC4S, factS3VANYCCSVI7, factXXRHE444EW4M, factSJ3SUQGXQA2E, factT4EEIIJBNO3I, factX4OLU7BTEXJR, factOUX6JUQ6LUSU, factPXEEB3RQPSZK, factHRREACB4UK42, factIRNGJBFVWFCS, factIAN5NUXM2E3L, fact7SLHK63ZLI4U⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)) = (fun i ↦ (2013499424 : Nat).testBit i.val) :=
  Core.mk_realises 2013499424 (dec_false fact7CAWXUYJSAWH) (dec_false factSXXCCUSHMLS4) (dec_false fact6CKAFLD5P2KA) (dec_false factYQCJBV3Q55JI) (dec_false fact4DEH7RMWRGIP) (dec_true factOIIX5TFVNQLH) (dec_false factDUP74XVHYEGE) (dec_false factB3SX6F27RJAB) (dec_false factEQ2TELB3UWWC) (dec_false fact45E4JUQIXQYQ) (dec_false factMTFT7SSHCUFK) (dec_false factLXNCLZBOANJH) (dec_true factF5LVIALODTBC) (dec_false factFOIRSRIMDIVP) (dec_false factBPLRSKJJPMJN) (dec_true factFY7CNDFVZP7Q) (dec_true fact3ZXUY3VA5SQG) (dec_true factUAUOFOLGELHR) (dec_false factONY4F64KSON4) (dec_false factH56UBG4MAC4S) (dec_false factS3VANYCCSVI7) (dec_false factXXRHE444EW4M) (dec_false factSJ3SUQGXQA2E) (dec_false factT4EEIIJBNO3I) (dec_false factX4OLU7BTEXJR) (dec_false factOUX6JUQ6LUSU) (dec_false factPXEEB3RQPSZK) (dec_true factHRREACB4UK42) (dec_true factIRNGJBFVWFCS) (dec_true factIAN5NUXM2E3L) (dec_true fact7SLHK63ZLI4U)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → Bool)), inferInstance, ⟨fact3MFINYM76EBL, factXSGHJFS6VWF4⟩, realises194⟩
-- 0000010000001000110000000001111: product(arcless-hereditarily-decomposable-continuum, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ))) := ⟨factFKYYU544M6CE, factHWYBUAFS6YW3, fact2Y2FQGHMETPX, factNCFLTXFHFLJG, factVJSQKAUGO4XQ, fact5ISHZ56G3PPD, fact5WPMKQN7EX3E, factE6GWUIP5HA77, factZ7IPLQ5YBU2F, factYBU5TFV7CWW5, factZUG7A56S6377, factI54O2FSWOE3N, factPMI3HYWVBIMC, factV4VNFF5GHR7L, factPX3M2KKRMB4E, fact5ISSIF4AUNUW, factX6ML4XYJ2RDD, factAQBZDL6AM2OR, factIMZ2CXC4R6K3, factIRXD6LZPFAZW, factJDT2SK2QAXCH, factNSYVGTJAMZ6Y, factVJH77KTV6RT3, factWN267Y4S3EMO, factT2OT6EDHCBI4, factCJ6BXVC3K54N, fact7OSP7IP22UBE, factQE4UUDOPDS5J, factWPUGHQ67NCTX, fact7KOICXP7FYS6, fact5JBWQGSUDIA2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)) = (fun i ↦ (2013466656 : Nat).testBit i.val) :=
  Core.mk_realises 2013466656 (dec_false factFKYYU544M6CE) (dec_false factHWYBUAFS6YW3) (dec_false fact2Y2FQGHMETPX) (dec_false factNCFLTXFHFLJG) (dec_false factVJSQKAUGO4XQ) (dec_true fact5ISHZ56G3PPD) (dec_false fact5WPMKQN7EX3E) (dec_false factE6GWUIP5HA77) (dec_false factZ7IPLQ5YBU2F) (dec_false factYBU5TFV7CWW5) (dec_false factZUG7A56S6377) (dec_false factI54O2FSWOE3N) (dec_true factPMI3HYWVBIMC) (dec_false factV4VNFF5GHR7L) (dec_false factPX3M2KKRMB4E) (dec_false fact5ISSIF4AUNUW) (dec_true factX6ML4XYJ2RDD) (dec_true factAQBZDL6AM2OR) (dec_false factIMZ2CXC4R6K3) (dec_false factIRXD6LZPFAZW) (dec_false factJDT2SK2QAXCH) (dec_false factNSYVGTJAMZ6Y) (dec_false factVJH77KTV6RT3) (dec_false factWN267Y4S3EMO) (dec_false factT2OT6EDHCBI4) (dec_false factCJ6BXVC3K54N) (dec_false fact7OSP7IP22UBE) (dec_true factQE4UUDOPDS5J) (dec_true factWPUGHQ67NCTX) (dec_true fact7KOICXP7FYS6) (dec_true fact5JBWQGSUDIA2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) × (ℕ)), inferInstance, ⟨fact3PCCMASQ44C6, fact3FWJ3GFW7WLP⟩, realises195⟩
-- 0000010000001000110100000001111: sum(arcless-hereditarily-decomposable-continuum, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ))) := ⟨fact3Q2KZD7OR3IS, factKAU67HFPGNMQ, factVBZF2S3RHWV7, fact76ZRITIUWMA4, fact3UHLLJEP3I5S, factENY7ZSGIX3MX, factSF6PF2HECLS7, factVKAR75FN3XP5, factCIYFG442NNEJ, factBYDXWV7BODLJ, factFPKH6M7QZN5L, factTNYNOH5FYYQJ, factTWXRVULZMKAE, factEP6KE333N4GG, factIPVCNKAHPBDP, factFJOE4KVZFLZB, factQEGLDF5NXEQV, fact6ENHYVUBHF5B, factQIWYBIM7N4XM, factOPF5PIZGFRVX, factRRJ6EIUZI27B, fact2VWCSSO3XLAU, factZPGOIXVSMXI7, factJHEJOLNSJUDN, fact63H76TPS3RX4, fact4PCZIULIJPX5, factNRY742QOY6I4, factGKGD6IFZWYEG, factN4ZG2TQOH7DD, factMOO5KJTW2BY3, factNRYLGLOL4ITT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)) = (fun i ↦ (2013990944 : Nat).testBit i.val) :=
  Core.mk_realises 2013990944 (dec_false fact3Q2KZD7OR3IS) (dec_false factKAU67HFPGNMQ) (dec_false factVBZF2S3RHWV7) (dec_false fact76ZRITIUWMA4) (dec_false fact3UHLLJEP3I5S) (dec_true factENY7ZSGIX3MX) (dec_false factSF6PF2HECLS7) (dec_false factVKAR75FN3XP5) (dec_false factCIYFG442NNEJ) (dec_false factBYDXWV7BODLJ) (dec_false factFPKH6M7QZN5L) (dec_false factTNYNOH5FYYQJ) (dec_true factTWXRVULZMKAE) (dec_false factEP6KE333N4GG) (dec_false factIPVCNKAHPBDP) (dec_false factFJOE4KVZFLZB) (dec_true factQEGLDF5NXEQV) (dec_true fact6ENHYVUBHF5B) (dec_false factQIWYBIM7N4XM) (dec_true factOPF5PIZGFRVX) (dec_false factRRJ6EIUZI27B) (dec_false fact2VWCSSO3XLAU) (dec_false factZPGOIXVSMXI7) (dec_false factJHEJOLNSJUDN) (dec_false fact63H76TPS3RX4) (dec_false fact4PCZIULIJPX5) (dec_false factNRY742QOY6I4) (dec_true factGKGD6IFZWYEG) (dec_true factN4ZG2TQOH7DD) (dec_true factMOO5KJTW2BY3) (dec_true factNRYLGLOL4ITT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990944 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ)), inferInstance, ⟨fact7SXNSK6W7MYW, factGYL6TJONNKSU⟩, realises196⟩
-- 0000010000011000000000000000111: sum(cantor-set, finite-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness253 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space))) := ⟨factQR7JBJ2KGPEF, factL5N3DJBVPCYR, factCL3UIN33AOI6, factK2OBVZCBTDBW, factE74WELBCLCB5, factPE3N5DNBZJWO, factRJYDIQCQFCGR, fact5TCVGIBKQNRG, factTKHANJU6AAPA, factWMHYB7E3J6HB, factIGYFFQOJFKR3, factBGBMD6K52DUS, fact6WX7NWL2WOSJ, factXBBLXH5MC65F, factHLKWLS3SS66J, fact4W55IQZ6MMP5, fact35MDVPPRX4E4, factNLGXPICX3TWU, factCRB4HOEBFSC3, factOQI55H754CVJ, factYMODQ2QRJEMF, fact7QPNQI4GXDWL, factANY726VXCJNM, fact4P6DMSKHRP6S, fact6KAKM2O2IRC7, factR7D2P2UBUJS3, factSEVVJ63EQM7E, fact3ITEQZNC27XH, factCIN2PO6YUDIG, factGQ5G3UC3JLVC, factI4M67P2NV26S⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises253 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)) = (fun i ↦ (1879054368 : Nat).testBit i.val) :=
  Core.mk_realises 1879054368 (dec_false factQR7JBJ2KGPEF) (dec_false factL5N3DJBVPCYR) (dec_false factCL3UIN33AOI6) (dec_false factK2OBVZCBTDBW) (dec_false factE74WELBCLCB5) (dec_true factPE3N5DNBZJWO) (dec_false factRJYDIQCQFCGR) (dec_false fact5TCVGIBKQNRG) (dec_false factTKHANJU6AAPA) (dec_false factWMHYB7E3J6HB) (dec_false factIGYFFQOJFKR3) (dec_true factBGBMD6K52DUS) (dec_true fact6WX7NWL2WOSJ) (dec_false factXBBLXH5MC65F) (dec_false factHLKWLS3SS66J) (dec_false fact4W55IQZ6MMP5) (dec_false fact35MDVPPRX4E4) (dec_false factNLGXPICX3TWU) (dec_false factCRB4HOEBFSC3) (dec_false factOQI55H754CVJ) (dec_false factYMODQ2QRJEMF) (dec_false fact7QPNQI4GXDWL) (dec_false factANY726VXCJNM) (dec_false fact4P6DMSKHRP6S) (dec_false fact6KAKM2O2IRC7) (dec_false factR7D2P2UBUJS3) (dec_false factSEVVJ63EQM7E) (dec_false fact3ITEQZNC27XH) (dec_true factCIN2PO6YUDIG) (dec_true factGQ5G3UC3JLVC) (dec_true factI4M67P2NV26S)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow253 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879054368 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.FiniteErdosStar.Space)), inferInstance, ⟨factON63Z7QTO26Z, factSMD5XKY65B75⟩, realises253⟩
-- 0000010000011000000100000000111: sum(discrete-naturals-times-opc-discrete-naturals, finite-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness255 : (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(ContractibleSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)), @OrderTopology ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space))) := ⟨factRT7NFEKIPEP3, factC4H23OHUEWZ2, factDQHB4C3CMCUS, factWZ5PKJEABS35, factNYRTREZUBIYC, factSYFIHRKQ3QXY, factWKPIAHHWKYED, factBHBIK6GA4GJH, factGMHM7QIK3LQ2, factR6KULNALZ7T7, factGTMIOKYY2S5S, fact5U2OBOW3O5CX, factOA62HPNR3LQT, factBPD7TJK6RTAV, factCQ2WRNPT2B5R, factL2UW437FCIOD, fact7TDAD4SOZ2DA, factDJ7EKFBJHZLD, fact3LJZAYE55AZW, fact5G7XMBBZR426, fact63YBFG4RYJ6B, factRETI4AABDGWK, factEFQUJEMJSZH5, factL2IR2S75YEQK, factJU4KHHLGQA5Z, factUHQK6CSFGWDX, factOHPKZ7VYBHQJ, factOYZWRYS2WN6W, factFBCSNKGTXVPT, fact5QRHF5OVASSD, factY4WNLWU5CPA5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises255 : Core.studyRow ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)) = (fun i ↦ (1879578656 : Nat).testBit i.val) :=
  Core.mk_realises 1879578656 (dec_false factRT7NFEKIPEP3) (dec_false factC4H23OHUEWZ2) (dec_false factDQHB4C3CMCUS) (dec_false factWZ5PKJEABS35) (dec_false factNYRTREZUBIYC) (dec_true factSYFIHRKQ3QXY) (dec_false factWKPIAHHWKYED) (dec_false factBHBIK6GA4GJH) (dec_false factGMHM7QIK3LQ2) (dec_false factR6KULNALZ7T7) (dec_false factGTMIOKYY2S5S) (dec_true fact5U2OBOW3O5CX) (dec_true factOA62HPNR3LQT) (dec_false factBPD7TJK6RTAV) (dec_false factCQ2WRNPT2B5R) (dec_false factL2UW437FCIOD) (dec_false fact7TDAD4SOZ2DA) (dec_false factDJ7EKFBJHZLD) (dec_false fact3LJZAYE55AZW) (dec_true fact5G7XMBBZR426) (dec_false fact63YBFG4RYJ6B) (dec_false factRETI4AABDGWK) (dec_false factEFQUJEMJSZH5) (dec_false factL2IR2S75YEQK) (dec_false factJU4KHHLGQA5Z) (dec_false factUHQK6CSFGWDX) (dec_false factOHPKZ7VYBHQJ) (dec_false factOYZWRYS2WN6W) (dec_true factFBCSNKGTXVPT) (dec_true fact5QRHF5OVASSD) (dec_true factY4WNLWU5CPA5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879578656 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteErdosStar.Space)), inferInstance, ⟨fact55JVKWL76SSD, factVTS4SSSE37CV⟩, realises255⟩
-- 0000011100011000000000000001111: wedge(cantor-set, complete-erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(PreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (¬(ContractibleSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)), @OrderTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos))) := ⟨factWZT7ZFWZ743D, factSWLKKCHVIKPU, fact67GMCQQBSHP2, fact36F6JXBWUSU4, factC5BEL5UDUY2S, factI4OUZZLQ2YBW, factEAZ6LIG24CFC, factB66L2OI5ADP3, fact23W6HU4ZCSSS, factODOBIGKBZEG2, factEDRB6ZGRRVHD, factGQRUE344T5H2, factN2HPYBUNRYJ7, factMFMHVMGC4YKQ, factEX4B5CR5JFSJ, factA2HJJK3YZEND, factTVB2RLMYKUA7, factH4XFZCZ7RXOC, factOO6RS4SGQ2NG, fact4HK4R527UIPJ, factCLKXQOUXGXGO, factFOSGGYOFPINY, factQBMXGRGDTS2F, factBSZNH56ZYC2H, fact35YPUUW56O3D, factHD2Z7C5C6JNG, factRO7YVFLRDAWO, factBWGHAI7F6YZY, factTKR3NTGBOH76, factWCK3KAVVXHTC, factRSNTYPB2JALH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow (TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)) = (fun i ↦ (2013272288 : Nat).testBit i.val) :=
  Core.mk_realises 2013272288 (dec_false factWZT7ZFWZ743D) (dec_false factSWLKKCHVIKPU) (dec_false fact67GMCQQBSHP2) (dec_false fact36F6JXBWUSU4) (dec_false factC5BEL5UDUY2S) (dec_true factI4OUZZLQ2YBW) (dec_true factEAZ6LIG24CFC) (dec_true factB66L2OI5ADP3) (dec_false fact23W6HU4ZCSSS) (dec_false factODOBIGKBZEG2) (dec_false factEDRB6ZGRRVHD) (dec_true factGQRUE344T5H2) (dec_true factN2HPYBUNRYJ7) (dec_false factMFMHVMGC4YKQ) (dec_false factEX4B5CR5JFSJ) (dec_false factA2HJJK3YZEND) (dec_false factTVB2RLMYKUA7) (dec_false factH4XFZCZ7RXOC) (dec_false factOO6RS4SGQ2NG) (dec_false fact4HK4R527UIPJ) (dec_false factCLKXQOUXGXGO) (dec_false factFOSGGYOFPINY) (dec_false factQBMXGRGDTS2F) (dec_false factBSZNH56ZYC2H) (dec_false fact35YPUUW56O3D) (dec_false factHD2Z7C5C6JNG) (dec_false factRO7YVFLRDAWO) (dec_true factBWGHAI7F6YZY) (dec_true factTKR3NTGBOH76) (dec_true factWCK3KAVVXHTC) (dec_true factRSNTYPB2JALH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013272288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (ℕ → Bool) (TopologyByExample.CompleteErdos)), inferInstance, ⟨factXQIQKC2QAM34, factMBQUGJLTIZ2E⟩, realises258⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
