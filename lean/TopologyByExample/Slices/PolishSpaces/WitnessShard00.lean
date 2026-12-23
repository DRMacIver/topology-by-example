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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PolishInterlace
public import TopologyByExample.Spaces.PolishInterlaceExamples
public import TopologyByExample.Spaces.PolishLineGap
public import TopologyByExample.Spaces.PolishLineGapCompact
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.UniversalDendrite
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
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableCompactnessLEquivalence
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CpDefinitions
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
import TopologyByExample.Theorems.FreeTopologicalGroups
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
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
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RaikovCompletionTools
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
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
import TopologyByExample.Theorems.UniversalDendriteNonRigid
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
private noncomputable abbrev spONC7HLXWD6WW := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit
private noncomputable abbrev spSWZSHBX3W7OK := ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)
private noncomputable abbrev spOJQUFQ3NA2RD := (TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)
private noncomputable abbrev spVZXHDX2CZJDH := (Bool) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev spTM4PZKEA4P6I := (Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp3XDMB6QUCW6P := TopologyByExample.PolishLineGap.Space ⊕ Unit
private noncomputable abbrev spTXCL5LCZZEVU := (TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)
private noncomputable abbrev sp4FXK5TN2MUHZ := (TopologyByExample.CombSpace) ⊕ (Bool)
private noncomputable abbrev spWNAHYJEIVBZO := unitInterval × unitInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTK2L2AVUCAAR : Nonempty TopologyByExample.CombSpace := by
  have h2 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSADU7DVSWAMH : Nonempty (ℕ → ℝ) := by
  have h4 : Nonempty (ℕ → ℝ) := inferInstance
  exact h4
private theorem factCRCVQQRRAZ7H : ¬(PreconnectedSpace (spTXCL5LCZZEVU)) :=
  have _h3 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  have _h5 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factWJTBRHK3FJYG : ¬(TopologyByExample.PathPreconnectedSpace (spTXCL5LCZZEVU)) :=
  have _h8 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  have _h9 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factPJASZXJ63V33 : ¬(LocallyConnectedSpace (spTXCL5LCZZEVU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDZ6VV4LZVOMY («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factZ4HXGJDJKFG3 : ¬(TopologyByExample.BiconnectedSpace (spTXCL5LCZZEVU)) :=
  propLogicHSOW4744KAQM _ _ factCRCVQQRRAZ7H (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spTXCL5LCZZEVU)))
private theorem factTF5J43FSYXUL : ¬(TopologyByExample.HasCountableDispersionSet (spTXCL5LCZZEVU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact6MOU4W3U26MM («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factNGSZAWM6662C : ¬(TopologyByExample.HasDispersionPoint (spTXCL5LCZZEVU)) :=
  propLogicBTI3WTX5LYSO _ _ factTF5J43FSYXUL (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spTXCL5LCZZEVU)))
private theorem factNYTF6ZMMEBHM : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spTXCL5LCZZEVU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4DEJJBYF3GYA («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factTGS5UT2V4C7V : ¬(TotallyDisconnectedSpace (spTXCL5LCZZEVU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZ5UWYR3SIGEA («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factZZIQS2UKLRVK : ¬(TotallySeparatedSpace (spTXCL5LCZZEVU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4UW7C6AQJIKL («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factCDIK5OAVQGQG : ¬(ZeroDimensionalSpace (spTXCL5LCZZEVU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQS6AUBSVE5MO («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factUXBKG6CXA2ZR : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogicZZGHTQPGM6GV _ _ _ Shared00.fact5AM7CWMOD6SE Shared00.factFLDWCXMYT4O7 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
private theorem factGHWAMAI7SPOH : ¬(TopologyByExample.ScatteredSpace (spTXCL5LCZZEVU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUXBKG6CXA2ZR («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factXJ4IRIUI2G6V : ¬(DiscreteTopology (spTXCL5LCZZEVU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factU4LOY3RJIWU3 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factX2PJSHWT4DT3 : ¬(TopologyByExample.PunctiformSpace (spTXCL5LCZZEVU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEZSX6IJH7QXB («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factL4Z6T5WJIC2U : ¬(ContractibleSpace (spTXCL5LCZZEVU)) :=
  propLogicHSOW4744KAQM _ _ factWJTBRHK3FJYG (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spTXCL5LCZZEVU)))
private theorem factNKRGVOTUKROQ : ¬(TopologyByExample.FixedPointProperty (spTXCL5LCZZEVU)) :=
  propLogicBTI3WTX5LYSO _ _ factCRCVQQRRAZ7H (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spTXCL5LCZZEVU)))
private theorem fact7TZSKBNSJEXC : ¬(CompactSpace (spTXCL5LCZZEVU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factQYY5MQUMXHDH («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact6HF5HRJDSE5M : ¬(LocallyCompactSpace (spTXCL5LCZZEVU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factE2P7EWTN2AXP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact7SR5W6OUFTW3 : ¬(SigmaCompactSpace (spTXCL5LCZZEVU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJRHNZX4R3UDF («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factWNSYQBWIP3H7 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spTXCL5LCZZEVU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factK2UO2IWZZCW6 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factVSBDPXLAWNVD : ¬(TopologyByExample.HasIsolatedPoint (spTXCL5LCZZEVU)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factAASJN4OWOGP5 Shared00.factZX7D25WDHOXT («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact35KG7Z3QWKVY : ¬(TopologyByExample.HomogeneousSpace (spTXCL5LCZZEVU)) :=
  have _h50 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  have _h51 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicTFPEMK7M3Q2Y _ _ _ Shared00.factDZ6VV4LZVOMY Shared00.factYSDKNFYBCRD7 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factFRI63CEHUT55 : ¬(TopologyByExample.BihomogeneousSpace (spTXCL5LCZZEVU)) :=
  propLogicHSOW4744KAQM _ _ fact35KG7Z3QWKVY (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spTXCL5LCZZEVU)))
private theorem factCB2KEJYNNWDV : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spTXCL5LCZZEVU)) :=
  propLogicAETY2KOWLZNH _ _ _ _ _ _ _ _ _ _ Shared00.factRAFJHQKEUDSR Shared00.factGUYY32KZSILW Shared00.factAHCI5FDWO6DS Shared00.factSOL37IGTIBFZ Shared00.fact7XCY5DW4GZJM («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factPWIBJSXLKX24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spTXCL5LCZZEVU)) :=
  propLogicHSOW4744KAQM _ _ factFRI63CEHUT55 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spTXCL5LCZZEVU)))
private theorem factATG2RR46SFTU : ¬(TopologyByExample.RigidSpace (spTXCL5LCZZEVU)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact2Z52AN6GOSPH («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factQ62FSYP5PUK7 : SecondCountableTopology (spTXCL5LCZZEVU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact6NLSTDJXRVRT Shared00.factCMVT2SXJMZCH («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact2BINMX6IEMKJ : ¬(TopologyByExample.EmbeddableInRealLine (spTXCL5LCZZEVU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYFH4NIZ2WQP3 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3XC2KLIB7Z3T : ¬(∃ o : LinearOrder (spTXCL5LCZZEVU), @OrderTopology (spTXCL5LCZZEVU) _ o.toPreorder) := by
  have h66 : (SecondCountableTopology (spTXCL5LCZZEVU)) → (∃ o : LinearOrder (spTXCL5LCZZEVU), @OrderTopology (spTXCL5LCZZEVU) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spTXCL5LCZZEVU)) := by
    clear * -
    let X : Type _ := spTXCL5LCZZEVU
    intro h1 h2
    let : SecondCountableTopology (spTXCL5LCZZEVU) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spTXCL5LCZZEVU))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spTXCL5LCZZEVU))
  have h61 : ¬(∃ o : LinearOrder (spTXCL5LCZZEVU), @OrderTopology (spTXCL5LCZZEVU) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spTXCL5LCZZEVU)) (∃ o : LinearOrder (spTXCL5LCZZEVU), @OrderTopology (spTXCL5LCZZEVU) _ o.toPreorder) (SecondCountableTopology (spTXCL5LCZZEVU)) factQ62FSYP5PUK7 fact2BINMX6IEMKJ h66
  exact h61
private theorem factS5NUB7T7LT5Y : ¬(TopologyByExample.DimAtMostOneSpace (spTXCL5LCZZEVU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factD5XVU5EQR2K5 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factSS4JLNSCB7BS : ¬(TopologyByExample.FiniteDimensionalSpace (spTXCL5LCZZEVU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2KWUSGUXN3ZB («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factOX2AOEHSMX2H : ¬(TopologyByExample.CountableDimensionalSpace (spTXCL5LCZZEVU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factHJOR7KBBGYRF («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factOWUVPJDDOD5M : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spTXCL5LCZZEVU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFZD5FG33RSJP («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem factDDBTKLBHQTWH : TopologicalSpace.IsCompletelyMetrizableSpace (spTXCL5LCZZEVU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2TC6EJBQUBTF Shared00.fact3J3KNAJMNSYU («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact24S44MC2JRP3 : TopologicalSpace.SeparableSpace (spTXCL5LCZZEVU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factRAFJHQKEUDSR Shared00.factGUYY32KZSILW («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h81 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h81
  have h80 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h81
    exact (inferInstance))
  exact h80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMQBCPGBLNGCM : Nonempty TopologyByExample.HilbertCubeWithTail := by
  have h83 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  exact h83
private theorem fact34ARQC5FDYRZ : ¬(PreconnectedSpace (spVZXHDX2CZJDH)) :=
  have _h82 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h84 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factL2AEPAGEGLDJ («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factGM3YNIPZ3YLF : ¬(TopologyByExample.PathPreconnectedSpace (spVZXHDX2CZJDH)) :=
  have _h87 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h88 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7SIMYLZ75VH3 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factYOQKM4HT5DGF : LocallyConnectedSpace (spVZXHDX2CZJDH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factJIKAH2LTSILV Shared00.factDE6JA7AIX6AR (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factUXHXTRUBWPMN : ¬(TopologyByExample.BiconnectedSpace (spVZXHDX2CZJDH)) :=
  have _h93 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h94 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact7UXGMLMFPG3S («conditional_rule.product-biconnected-factors» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factAXXEE6QGASSH : ¬(TopologyByExample.HasDispersionPoint (spVZXHDX2CZJDH)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factLEUEWRP47GMS («conditional_rule.product-has-dispersion-point-factors» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factZHGUBVGHUUBF : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spVZXHDX2CZJDH)) :=
  have _h99 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h100 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factICLIGC5LQPGX («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factMZ5QNW7DB4JH : ¬(TotallyDisconnectedSpace (spVZXHDX2CZJDH)) :=
  have _h103 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h104 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factP4A6HBVL6G6O («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factRVXH6VFTD4WK : ¬(TotallySeparatedSpace (spVZXHDX2CZJDH)) :=
  have _h107 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h108 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZDGYCCWD6BU3 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factUE35HF543HQO : ¬(ZeroDimensionalSpace (spVZXHDX2CZJDH)) :=
  have _h111 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h112 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factB4G73PUDX2LH («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factYYV34H4WATUM : ¬(TopologyByExample.ScatteredSpace (spVZXHDX2CZJDH)) :=
  have _h115 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h116 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEBNH2ASGIYBS («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factMNIPBT7MALKD : ¬(DiscreteTopology (spVZXHDX2CZJDH)) :=
  have _h119 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicFMFBO3QBI4TO _ _ Shared00.fact4KQSEDRHUJPS («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factQVDWHE7V6MDC : ¬(TopologyByExample.PunctiformSpace (spVZXHDX2CZJDH)) :=
  have _h122 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h123 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factDIWJRPFAAAR4 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factL6L7ZXKTOJBI : ¬(TopologyByExample.HasCountableDispersionSet (spVZXHDX2CZJDH)) :=
  have _h126 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h127 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factJX4DDLKSAYFF («conditional_rule.product-has-countable-dispersion-set-factors» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factNJX3XIJTWM4S : ¬(ContractibleSpace (spVZXHDX2CZJDH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQVOHYBF2FZE6 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact2IX6DBUX2AEO : ¬(TopologyByExample.FixedPointProperty (spVZXHDX2CZJDH)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact6UGMLAWJWQMX («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factRUTRZ7Y6WFK2 : CompactSpace (spVZXHDX2CZJDH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factDQORMFDCDOSA Shared00.factREE4VVS2OLAY (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factSNZATTK5JGRM : LocallyCompactSpace (spVZXHDX2CZJDH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factVMBVCLNHS643 Shared00.factXOAQ2XWCOESK (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact45A4P37HUCVH : SigmaCompactSpace (spVZXHDX2CZJDH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact7IHJAARVWI4J Shared00.factE4JK3BQNJG6J (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factMH2DCDU2ULEN : ¬(TopologyByExample.NowhereLocallyCompactSpace (spVZXHDX2CZJDH)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factW2WRIPCSCDLL Shared00.factR4ESMJQPRTFR («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factH3DXFC4NGST4 : ¬(TopologyByExample.HasIsolatedPoint (spVZXHDX2CZJDH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact6DFV2JL3KYHP («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factUAJFWFLGAPR4 : ¬(TopologyByExample.HomogeneousSpace (spVZXHDX2CZJDH)) :=
  have _h144 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h145 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicQT4H7UXAGZR5 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factZ3ROQCLJ63DT Shared00.factTTXXUZPMBHN6 Shared00.factFPHMDZZXBO5N («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factRQQE3POVMJIL : ¬(TopologyByExample.BihomogeneousSpace (spVZXHDX2CZJDH)) :=
  propLogicHSOW4744KAQM _ _ factUAJFWFLGAPR4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spVZXHDX2CZJDH)))
private theorem factKKYOQEEG3FCS : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spVZXHDX2CZJDH)) :=
  have _h150 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h151 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicZCB23OHFVZMP _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factZ3ROQCLJ63DT Shared00.factHBQD4VHIGSBB Shared00.factTTXXUZPMBHN6 Shared00.factTJ7Y25BDNX7O Shared00.factFPHMDZZXBO5N («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factLXQEHX7G3CXZ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spVZXHDX2CZJDH)) :=
  propLogicHSOW4744KAQM _ _ factRQQE3POVMJIL (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spVZXHDX2CZJDH)))
private theorem factG5YAEYCMFCUX : ¬(TopologyByExample.RigidSpace (spVZXHDX2CZJDH)) :=
  have _h156 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h157 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factHMZXFZZUT4FF : ¬(∃ o : LinearOrder (spVZXHDX2CZJDH), @OrderTopology (spVZXHDX2CZJDH) _ o.toPreorder) :=
  have _h160 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h161 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic46MFS6NT5XIC _ _ _ _ _ Shared00.factREE4VVS2OLAY Shared00.factTCHMJLVLKVF4 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factLPG5OSS5SHPX : ¬(TopologyByExample.EmbeddableInRealLine (spVZXHDX2CZJDH)) :=
  have _h164 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h165 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factNOOXHLR2LZX7 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact33CZLRAGQNRL : ¬(TopologyByExample.DimAtMostOneSpace (spVZXHDX2CZJDH)) :=
  have _h168 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h169 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factMHKIZD7CZ46Q («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factBO57TEUOYGK3 : ¬(TopologyByExample.FiniteDimensionalSpace (spVZXHDX2CZJDH)) :=
  have _h172 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h173 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factW2F4D4LXGYLF («conditional_rule.product-finite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factS4ZVIZXEV5OC : ¬(TopologyByExample.CountableDimensionalSpace (spVZXHDX2CZJDH)) :=
  have _h176 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h177 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factLVL4PKSXRCE7 («conditional_rule.product-countable-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact25USAMQAHPMJ : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spVZXHDX2CZJDH)) :=
  have _h180 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h181 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicJTINVRQPEKBV _ _ _ Shared00.factD3JXZ4EAFDOM («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factMWSQESOQD7L4 : TopologicalSpace.IsCompletelyMetrizableSpace (spVZXHDX2CZJDH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact4NCCQX6AJKOT Shared00.factTB7WGTIWXYXY (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factIYHGGMFCX3SC : TopologicalSpace.SeparableSpace (spVZXHDX2CZJDH) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factHBQD4VHIGSBB Shared00.fact22JIDME5OUEC (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factDMLXF6CONM6O : ContractibleSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.contractibleSpace
private theorem fact7WNQL5URHHYK : TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2ONNXVYZFURY _ _ factDMLXF6CONM6O (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem factAGIYEXERAQ5K : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogicHSOW4744KAQM _ _ Shared00.factFPHMDZZXBO5N (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem factQYRROV6DX4PM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail) :=
  propLogicHSOW4744KAQM _ _ factAGIYEXERAQ5K (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionCTLYRJX2STKL : Nonempty (spTXCL5LCZZEVU) := by
  have h195 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  let : Nonempty TopologyByExample.CombSpace := h195
  have h194 : Nonempty (spTXCL5LCZZEVU) := inferInstance
  exact h194
private theorem factK4USETWY6OJE : ¬(PreconnectedSpace (spSWZSHBX3W7OK)) :=
  have _h196 : Nonempty (spTXCL5LCZZEVU) := conditionCTLYRJX2STKL
  have _h197 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factJK7PDKXEW527 : ¬(TopologyByExample.PathPreconnectedSpace (spSWZSHBX3W7OK)) :=
  have _h200 : Nonempty (spTXCL5LCZZEVU) := conditionCTLYRJX2STKL
  have _h201 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factFZCKT7MKZXEC : ¬(LocallyConnectedSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPJASZXJ63V33 («conditional_rule.sum-locally-connected» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem fact5CBGOOAMLZ43 : ¬(TopologyByExample.BiconnectedSpace (spSWZSHBX3W7OK)) :=
  propLogicHSOW4744KAQM _ _ factK4USETWY6OJE (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spSWZSHBX3W7OK)))
private theorem factGL3AAZNCLWHL : ¬(TopologyByExample.HasCountableDispersionSet (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factTF5J43FSYXUL («conditional_rule.sum-has-countable-dispersion-set» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factXRWQIBEHSZH7 : ¬(TopologyByExample.HasDispersionPoint (spSWZSHBX3W7OK)) :=
  propLogicBTI3WTX5LYSO _ _ factGL3AAZNCLWHL (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spSWZSHBX3W7OK)))
private theorem factA3DQSHCNSPHU : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factNYTF6ZMMEBHM («conditional_rule.sum-totally-path-disconnected» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factBXLRM4LNZWV2 : ¬(TotallyDisconnectedSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factTGS5UT2V4C7V («conditional_rule.sum-totally-disconnected» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factCRII2AKR6EIL : ¬(TotallySeparatedSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZZIQS2UKLRVK («conditional_rule.sum-totally-separated» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factJRGRKXPC3224 : ¬(ZeroDimensionalSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCDIK5OAVQGQG («conditional_rule.sum-zero-dimensional» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factAZ25OBU3SDMK : ¬(TopologyByExample.ScatteredSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGHWAMAI7SPOH («conditional_rule.sum-scattered» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem fact37RDYS5FA52L : ¬(DiscreteTopology (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXJ4IRIUI2G6V («conditional_rule.sum-discrete» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factNKW4TLEQ3YGG : ¬(TopologyByExample.PunctiformSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factX2PJSHWT4DT3 («conditional_rule.sum-punctiform» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem fact2TMOEEMHYPV6 : ¬(ContractibleSpace (spSWZSHBX3W7OK)) :=
  propLogicHSOW4744KAQM _ _ factJK7PDKXEW527 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spSWZSHBX3W7OK)))
private theorem fact4AGBMYKISWOG : ¬(TopologyByExample.FixedPointProperty (spSWZSHBX3W7OK)) :=
  propLogicBTI3WTX5LYSO _ _ factK4USETWY6OJE (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spSWZSHBX3W7OK)))
private theorem fact6XXCIKAKLGHY : ¬(CompactSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact7TZSKBNSJEXC («conditional_rule.sum-compact» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factMXE4MRE7RSL5 : ¬(LocallyCompactSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact6HF5HRJDSE5M («conditional_rule.sum-locally-compact» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factQGLDW4LNC2AP : ¬(SigmaCompactSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact7SR5W6OUFTW3 («conditional_rule.sum-sigma-compact» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factASXHTDPVQGKJ : ¬(TopologyByExample.NowhereLocallyCompactSpace (spSWZSHBX3W7OK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factISENOZHM2E6B : TopologyByExample.HasIsolatedPoint (spSWZSHBX3W7OK) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem fact2ZCYE3U3CYMH : ¬(TopologyByExample.HomogeneousSpace (spSWZSHBX3W7OK)) :=
  have _h240 : Nonempty (spTXCL5LCZZEVU) := conditionCTLYRJX2STKL
  have _h241 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicTFPEMK7M3Q2Y _ _ _ factPJASZXJ63V33 Shared00.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factCSGX3RMQM46L : ¬(TopologyByExample.BihomogeneousSpace (spSWZSHBX3W7OK)) :=
  propLogicHSOW4744KAQM _ _ fact2ZCYE3U3CYMH (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spSWZSHBX3W7OK)))
private theorem factL74FUSZQYW22 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spSWZSHBX3W7OK)) :=
  propLogicUB7C3OOHYYQS _ _ _ _ _ _ _ _ _ _ fact24S44MC2JRP3 Shared00.factHBQD4VHIGSBB factVSBDPXLAWNVD Shared00.fact7MBE5QM3AHDX factCB2KEJYNNWDV («conditional_rule.sum-crowded-discrete-symmetry» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factCMS4IR2I5MYK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spSWZSHBX3W7OK)) :=
  propLogicHSOW4744KAQM _ _ factCSGX3RMQM46L (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spSWZSHBX3W7OK)))
private theorem factI6O3MFHKKNJZ : ¬(TopologyByExample.RigidSpace (spSWZSHBX3W7OK)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factCWRV4E75UG3Q : SecondCountableTopology (spSWZSHBX3W7OK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQ62FSYP5PUK7 Shared00.factXPUREMU64WBM («conditional_rule.sum-second-countable» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factIBM3OQTTVR47 : ¬(TopologyByExample.EmbeddableInRealLine (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2BINMX6IEMKJ («conditional_rule.sum-embeddable-in-real-line» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYG66SK3LV6J5 : ¬(∃ o : LinearOrder (spSWZSHBX3W7OK), @OrderTopology (spSWZSHBX3W7OK) _ o.toPreorder) := by
  have h256 : (SecondCountableTopology (spSWZSHBX3W7OK)) → (∃ o : LinearOrder (spSWZSHBX3W7OK), @OrderTopology (spSWZSHBX3W7OK) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spSWZSHBX3W7OK)) := by
    clear * -
    let X : Type _ := spSWZSHBX3W7OK
    intro h1 h2
    let : SecondCountableTopology (spSWZSHBX3W7OK) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spSWZSHBX3W7OK))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spSWZSHBX3W7OK))
  have h251 : ¬(∃ o : LinearOrder (spSWZSHBX3W7OK), @OrderTopology (spSWZSHBX3W7OK) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spSWZSHBX3W7OK)) (∃ o : LinearOrder (spSWZSHBX3W7OK), @OrderTopology (spSWZSHBX3W7OK) _ o.toPreorder) (SecondCountableTopology (spSWZSHBX3W7OK)) factCWRV4E75UG3Q factIBM3OQTTVR47 h256
  exact h251
private theorem fact3DAA6BALHFB4 : ¬(TopologyByExample.DimAtMostOneSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factS5NUB7T7LT5Y («conditional_rule.sum-dim-at-most-one» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem fact2G7RGUHWBJRS : ¬(TopologyByExample.FiniteDimensionalSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSS4JLNSCB7BS («conditional_rule.sum-finite-dimensional» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factDDWEBGM66ZCW : ¬(TopologyByExample.CountableDimensionalSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factOX2AOEHSMX2H («conditional_rule.sum-countable-dimensional» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factJPTWA7O7J6K3 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spSWZSHBX3W7OK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factOWUVPJDDOD5M («conditional_rule.sum-weakly-infinite-dimensional» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem fact2HAUFZS3YAHF : TopologicalSpace.IsCompletelyMetrizableSpace (spSWZSHBX3W7OK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factDDBTKLBHQTWH Shared00.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factRDTL3SUMAW2W : TopologicalSpace.SeparableSpace (spSWZSHBX3W7OK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact24S44MC2JRP3 Shared00.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (spTXCL5LCZZEVU)) (Y := (Bool)))
private theorem factAQUNPXY7BOM2 : ¬(PreconnectedSpace (spTM4PZKEA4P6I)) :=
  have _h270 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h271 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factKLJ4GDS4AJVC : ¬(TopologyByExample.PathPreconnectedSpace (spTM4PZKEA4P6I)) :=
  have _h274 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h275 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factE5DO464KXDRB : LocallyConnectedSpace (spTM4PZKEA4P6I) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factJIKAH2LTSILV Shared00.factDE6JA7AIX6AR («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factNDCI4EGKGPFX : ¬(TopologyByExample.BiconnectedSpace (spTM4PZKEA4P6I)) :=
  propLogicHSOW4744KAQM _ _ factAQUNPXY7BOM2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spTM4PZKEA4P6I)))
private theorem factQNE3ORBLPBD7 : ¬(TopologyByExample.HasCountableDispersionSet (spTM4PZKEA4P6I)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJX4DDLKSAYFF («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factE2JQ7F7ARIGJ : ¬(TopologyByExample.HasDispersionPoint (spTM4PZKEA4P6I)) :=
  propLogicBTI3WTX5LYSO _ _ factQNE3ORBLPBD7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spTM4PZKEA4P6I)))
private theorem factL3IXK7HBUKS3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spTM4PZKEA4P6I)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factICLIGC5LQPGX («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factSUIGFHFWIALL : ¬(TotallyDisconnectedSpace (spTM4PZKEA4P6I)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factP4A6HBVL6G6O («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factZLSPPQNNOBFA : ¬(TotallySeparatedSpace (spTM4PZKEA4P6I)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZDGYCCWD6BU3 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factRUOPNYPSWFMV : ¬(ZeroDimensionalSpace (spTM4PZKEA4P6I)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factB4G73PUDX2LH («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact7TPH6MERYEZC : ¬(TopologyByExample.ScatteredSpace (spTM4PZKEA4P6I)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEBNH2ASGIYBS («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factLHZH4R3TT3TH : ¬(DiscreteTopology (spTM4PZKEA4P6I)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact4KQSEDRHUJPS («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factRYNXPADH3UJR : ¬(TopologyByExample.PunctiformSpace (spTM4PZKEA4P6I)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDIWJRPFAAAR4 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factUIOMS7BK3VJA : ¬(ContractibleSpace (spTM4PZKEA4P6I)) :=
  propLogicHSOW4744KAQM _ _ factKLJ4GDS4AJVC (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spTM4PZKEA4P6I)))
private theorem factITANO2HJGVWP : ¬(TopologyByExample.FixedPointProperty (spTM4PZKEA4P6I)) :=
  propLogicBTI3WTX5LYSO _ _ factAQUNPXY7BOM2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spTM4PZKEA4P6I)))
private theorem factJ2JNF3TQ4ZPU : CompactSpace (spTM4PZKEA4P6I) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factDQORMFDCDOSA Shared00.factREE4VVS2OLAY («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factVNCGW2MZ5FKC : LocallyCompactSpace (spTM4PZKEA4P6I) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factVMBVCLNHS643 Shared00.factXOAQ2XWCOESK («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact4DLXTOHYCQ6B : SigmaCompactSpace (spTM4PZKEA4P6I) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7IHJAARVWI4J Shared00.factE4JK3BQNJG6J («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact3Z3PIOVAIHMO : ¬(TopologyByExample.NowhereLocallyCompactSpace (spTM4PZKEA4P6I)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factCWQXB42TSS3B : TopologyByExample.HasIsolatedPoint (spTM4PZKEA4P6I) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared00.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionK52LMYU3DO5X : Nontrivial TopologyByExample.HilbertCubeWithTail := by
  have h315 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  exact h315
private theorem factG7LLKDVFQADW : ¬(TopologyByExample.HomogeneousSpace (spTM4PZKEA4P6I)) :=
  have _h314 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h316 : Nontrivial TopologyByExample.HilbertCubeWithTail := conditionK52LMYU3DO5X
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared00.factZ3ROQCLJ63DT Shared00.factTTXXUZPMBHN6 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact4Q66KIMW4XH7 : ¬(TopologyByExample.BihomogeneousSpace (spTM4PZKEA4P6I)) :=
  propLogicHSOW4744KAQM _ _ factG7LLKDVFQADW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spTM4PZKEA4P6I)))
private theorem factXXIMLMBUU7T6 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spTM4PZKEA4P6I)) :=
  have _h321 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h322 : Nontrivial TopologyByExample.HilbertCubeWithTail := conditionK52LMYU3DO5X
  propLogicHN4M3KRVQ3P3 _ _ _ _ _ _ _ _ _ _ _ Shared00.factHBQD4VHIGSBB Shared00.fact22JIDME5OUEC Shared00.factZ3ROQCLJ63DT Shared00.factTTXXUZPMBHN6 Shared00.factSHBISO7ZBJ6Y («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factCPEHRG4AV5MC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spTM4PZKEA4P6I)) :=
  propLogicHSOW4744KAQM _ _ fact4Q66KIMW4XH7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spTM4PZKEA4P6I)))
private theorem factLXNYIEADMT42 : ¬(TopologyByExample.RigidSpace (spTM4PZKEA4P6I)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factDTODIY5D4VRJ : ¬(∃ o : LinearOrder (spTM4PZKEA4P6I), @OrderTopology (spTM4PZKEA4P6I) _ o.toPreorder) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared00.factDQORMFDCDOSA Shared00.factREE4VVS2OLAY Shared00.factTCHMJLVLKVF4 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factROULNRPAQ2AV : ¬(TopologyByExample.EmbeddableInRealLine (spTM4PZKEA4P6I)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNOOXHLR2LZX7 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factNC32NBYFM2SL : ¬(TopologyByExample.DimAtMostOneSpace (spTM4PZKEA4P6I)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factMHKIZD7CZ46Q («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factUQEV5GZUKFWW : ¬(TopologyByExample.FiniteDimensionalSpace (spTM4PZKEA4P6I)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factW2F4D4LXGYLF («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact2SAGKMN45LDD : ¬(TopologyByExample.CountableDimensionalSpace (spTM4PZKEA4P6I)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factLVL4PKSXRCE7 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factCLWN44DZ742K : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spTM4PZKEA4P6I)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factD3JXZ4EAFDOM («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factABKU5CUUQR4E : TopologicalSpace.IsCompletelyMetrizableSpace (spTM4PZKEA4P6I) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4NCCQX6AJKOT Shared00.factTB7WGTIWXYXY («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factC67ZXT6634DG : TopologicalSpace.SeparableSpace (spTM4PZKEA4P6I) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factHBQD4VHIGSBB Shared00.fact22JIDME5OUEC («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factP54OUBDB46PL : TopologyByExample.PathPreconnectedSpace (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factNJHBFIV6BQT5 («conditional_rule.countable-power-path-connected» (X := (ℝ)))
private theorem factJ4DXLMZMIM23 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ)) :=
  propLogicQVVFWS6YJUX6 _ _ Shared00.factYKIZMQEO6HX5 («conditional_rule.countable-power-biconnected» (X := (ℝ)))
private theorem fact6VWFKVRNEGJ4 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ)) :=
  propLogicCEQIJVXAUKPO _ _ _ Shared00.factRIEBPXCT4ANL («conditional_rule.countable-power-has-dispersion-point» (X := (ℝ)))
private theorem factIIEZGA6OQSDU : ContractibleSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_contractible
private theorem fact6I2MRM2JDYZA : ¬(TopologyByExample.FixedPointProperty (ℕ → ℝ)) :=
  propLogic5TVOEFWF5Q7I _ _ _ _ Shared00.factPSYBIFCRYUXC («conditional_rule.countable-power-polish-clauses» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77OYGJ6H6H5I : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := by
  have h353 : (PreconnectedSpace (ℕ → ℝ)) → (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) → (LocallyCompactSpace (ℕ → ℝ)) := by
    clear * -
    let X : Type _ := ℕ → ℝ
    intro h1 h2
    let : PreconnectedSpace (ℕ → ℝ) := h1
    first
    | exact («conditional_rule.connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace (ℕ → ℝ))
    | exact («conditional_rule.connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace (ℕ → ℝ))
  have h352 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := propLogicZZGHTQPGM6GV (PreconnectedSpace (ℕ → ℝ)) (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) (LocallyCompactSpace (ℕ → ℝ)) Shared00.factEDKHJA43SFQQ Shared00.factE2P7EWTN2AXP h353
  exact h352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h356 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYT6SIA4DIKZK : Nonempty (ℝ × ℝ) := by
  have h357 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h357
  have h358 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h358
  have h355 : Nonempty (ℝ × ℝ) := inferInstance
  exact h355
private theorem factWTMFWIUBLLWI : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have _h359 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h360 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact7GSV6VRFFBAO : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have _h363 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h364 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factMHCEOTUQMJFC : LocallyConnectedSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factIAOXE2KYRFPE Shared00.factJIKAH2LTSILV («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factYJPA6K2Y3TFJ : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factWTMFWIUBLLWI (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem fact6E466JUEI6Q4 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factA3K5OSW2RWBN («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factIWCYC47YF5ZZ : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogicBTI3WTX5LYSO _ _ fact6E466JUEI6Q4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem factJGRWLS4TGO2Y : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factS5H3A2KC76TZ («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factSDUVSSJZLDJU : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4AYG33INMIC2 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factE5QFJCYGVWE6 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factIVS2CLLDFUUU («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact32VNNRIL5BLL : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5R7S7KECZ3LL («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact3EC6MWYPRL5J : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factKLJK774SJHLQ («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factVYLADNTFIN6N : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factSBT5IVPZAXPT («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factQI27G4JRRSRV : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNUO6Y3XDNYS6 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factFPOE6SXFWR7M : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ fact7GSV6VRFFBAO (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem factBD6ZQI2FBO2W : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogicBTI3WTX5LYSO _ _ factWTMFWIUBLLWI (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem factS3AAXRUE4HWM : ¬(CompactSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factLU6EME4T42DJ : LocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKNL3O56T6ZYZ Shared00.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factKMC6ALUAP3C3 : SigmaCompactSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSKR3U6H5BBK7 Shared00.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact3R55N4DMUSVJ : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factZKT2PBEGZ2QL : TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogic6HVVHUFGWDES _ _ _ Shared00.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factQEA3ZELA4LLV : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  have _h403 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h404 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicFMZQVVX55HZD _ _ _ _ _ Shared00.fact4AYG33INMIC2 Shared00.factZ3ROQCLJ63DT («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factEGPNRD27OAM4 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factQEA3ZELA4LLV (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem factU24CU6LB3GMG : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factJ25ZO2W7KIEC Shared00.fact5HGB5JK5XPOU (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factF66XE6VXV7RV : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factEGPNRD27OAM4 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (Bool))))
private theorem factXSPR3PQIODWY : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact5SBBEL7LJ2EJ : PreconnectedSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared00.factGL3NJRTX2I7V Shared00.factGL3NJRTX2I7V (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem factZBLDXKMQP4LE : TopologyByExample.HomogeneousSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared00.fact2DAQQPSB2EQA Shared00.fact2DAQQPSB2EQA (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℝ)) (Y := (ℝ)))
private theorem fact3Q4JSP5REFM7 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder) :=
  have _h419 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic24Q66QM3P5G6 _ _ _ _ _ fact5SBBEL7LJ2EJ factZBLDXKMQP4LE Shared00.factDQORMFDCDOSA Shared00.factWNG4EI44ISMV («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factEOFX35CZWTKV : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factINPUGR5WLIDN («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact7ICPS3J33QX7 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXUMWXIA6HX3A («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factVJ4BMCD2UI3F : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact2GSBKQP3J5KR Shared00.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factVEJI2CPQLWMY : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAGW3VRVFLDV5 Shared00.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem fact52QIKWCG4OLK : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factMEM5VEPIEKIF Shared00.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factIHOA7REZBXQP : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factY7G3ZQZYBC35 Shared00.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factVU3WQXYNXZ3B : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJTETSN2MZ76T Shared00.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (Bool)))
private theorem factSEJDR4YBTZ2H : ¬(PreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h436 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h437 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factL2AEPAGEGLDJ («conditional_rule.product-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factXX5ZYXX62JO3 : ¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h440 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h441 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7SIMYLZ75VH3 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact6AGX6RD26CZ6 : LocallyConnectedSpace ((Bool) × (ℝ × ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factJIKAH2LTSILV Shared00.factIAOXE2KYRFPE (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factZWA5KB2742PI : ¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h446 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h447 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact7UXGMLMFPG3S («conditional_rule.product-biconnected-factors» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact3CTKCHKYFRKP : ¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factLEUEWRP47GMS («conditional_rule.product-has-dispersion-point-factors» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact6K4776EPT3MG : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h452 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h453 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factS5H3A2KC76TZ («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factZZWM3FBO54WF : ¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h456 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h457 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact4AYG33INMIC2 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factFRD4GN4QMYUM : ¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ))) :=
  have _h460 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h461 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factIVS2CLLDFUUU («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact7EJ3YEQAKHRG : ¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ))) :=
  have _h464 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h465 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact5R7S7KECZ3LL («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact54NGKZYNZGJX : ¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ))) :=
  have _h468 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h469 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factKLJK774SJHLQ («conditional_rule.product-scattered» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factG37PQKVUQRBZ : ¬(DiscreteTopology ((Bool) × (ℝ × ℝ))) :=
  have _h472 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicFMFBO3QBI4TO _ _ Shared00.factSBT5IVPZAXPT («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factNJVTTG25OBI6 : ¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ))) :=
  have _h475 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h476 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogicJTINVRQPEKBV _ _ _ Shared00.factNUO6Y3XDNYS6 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factTXJTPMI6YT6X : ¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ))) :=
  have _h479 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h480 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogicJTINVRQPEKBV _ _ _ Shared00.factA3K5OSW2RWBN («conditional_rule.product-has-countable-dispersion-set-factors» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factERNPBVQAUR44 : ¬(ContractibleSpace ((Bool) × (ℝ × ℝ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQVOHYBF2FZE6 («conditional_rule.product-contractible» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factKFBYAJ43SKFQ : ¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact6UGMLAWJWQMX («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factR5GGWXKK4QZX : ¬(CompactSpace ((Bool) × (ℝ × ℝ))) :=
  have _h487 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h488 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factWNG4EI44ISMV («conditional_rule.product-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factRZ3HGZ75PVIE : LocallyCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factVMBVCLNHS643 Shared00.factKNL3O56T6ZYZ (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factHPZDCGTDBWFI : SigmaCompactSpace ((Bool) × (ℝ × ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact7IHJAARVWI4J Shared00.factSKR3U6H5BBK7 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factXNIWVIGBMABP : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ))) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factW2WRIPCSCDLL Shared00.factFVBTIVYZD7ZM («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factH5MTXJP2NGTA : ¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factOMSDP3LJ5EOJ («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factSQRONEIX6POA : TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factZ7X4W6W3XNOM factZBLDXKMQP4LE (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact7FGSRUF7I5E2 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
private theorem fact7AKGGFC4NZEU : TopologyByExample.BihomogeneousSpace (ℝ × ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact7FGSRUF7I5E2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × ℝ)))
private theorem fact7H7INH3KF2TH : TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factQ4F3KMPHVJKR fact7AKGGFC4NZEU (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factANCW5HTPSFZB : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ)) :=
  propLogicCW224JL2XRFV _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factJ25ZO2W7KIEC («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factWCFOHN4X2E52 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factMCX7EKVT3VTI fact7FGSRUF7I5E2 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factUR2MMP7CLUUM : ¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ))) :=
  have _h509 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h510 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factY6US3NPH3GUG : SecondCountableTopology ((Bool) × (ℝ × ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factXPUREMU64WBM Shared00.factKJFJWXQXGZPF (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factRR3MWL3UH4BB : ¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) :=
  have _h516 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h517 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogicJTINVRQPEKBV _ _ _ Shared00.factINPUGR5WLIDN («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factN7Q4JRHKENMC : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := by
  have h519 : (SecondCountableTopology ((Bool) × (ℝ × ℝ))) → (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) := by
    clear * -
    let X : Type _ := (Bool) × (ℝ × ℝ)
    intro h1 h2
    let : SecondCountableTopology ((Bool) × (ℝ × ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))
  have h512 : ¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ))) (∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder) (SecondCountableTopology ((Bool) × (ℝ × ℝ))) factY6US3NPH3GUG factRR3MWL3UH4BB h519
  exact h512
private theorem factJY3VR5SKMETV : ¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ))) :=
  have _h521 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h522 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  propLogicJTINVRQPEKBV _ _ _ Shared00.factXUMWXIA6HX3A («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factH7R5EXPHV4I6 : TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogicOEBMWQOFVK6O _ _ _ _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.fact2GSBKQP3J5KR («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factVM2OIUZE4M4X : TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factXX2IP5AIBPUC Shared00.factAGW3VRVFLDV5 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factNEHYDVX5XLLB : NormalSpace ((Bool) × (ℝ × ℝ)) :=
  have _h530 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic4OFN7ABRPNTA _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factI5I3EWWJY6K4 («conditional_rule.product-with-discrete-first-factor-normal» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factGW4MYBXH2TNS : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ)) :=
  propLogicIRMZMUXRMMDI _ _ _ factNEHYDVX5XLLB factH7R5EXPHV4I6 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((Bool) × (ℝ × ℝ))))
private theorem fact4M3BRM77CHC4 : TopologicalSpace.IsCompletelyMetrizableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact4NCCQX6AJKOT Shared00.factY7G3ZQZYBC35 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem factUACJN2SFWYSY : TopologicalSpace.SeparableSpace ((Bool) × (ℝ × ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factHBQD4VHIGSBB Shared00.factJTETSN2MZ76T (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (ℝ × ℝ)))
private theorem fact2GTVIQTRRUKT : TopologyByExample.PathPreconnectedSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared00.factNJHBFIV6BQT5 Shared00.factNJHBFIV6BQT5 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem factGZU5YC2U4VEN : ¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ)) :=
  have _h540 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h541 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogic2A4QOZ2YRGUV _ _ Shared00.factSJEYPGKNOHFR («conditional_rule.product-biconnected-factors» (X := (ℝ)) (Y := (ℝ)))
private theorem factSVQ6UXFQDCNO : ¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ)) :=
  propLogic2A4QOZ2YRGUV _ _ Shared00.factRIEBPXCT4ANL («conditional_rule.product-has-dispersion-point-factors» (X := (ℝ)) (Y := (ℝ)))
private theorem fact4EAQ3YEHXGFI : ContractibleSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_contractible
private theorem factWLJVUGWI76YG : ¬(TopologyByExample.FixedPointProperty (ℝ × ℝ)) :=
  propLogic2A4QOZ2YRGUV _ _ Shared00.factPSYBIFCRYUXC («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4TFD7IWHVKN3 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := by
  have h548 : (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (ℝ × ℝ))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (ℝ × ℝ))
  have h547 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (ℝ × ℝ)) Shared00.factMAYJYFKKJRNL h548
  exact h547
private theorem factB2HEVGTL7V36 : ¬(PreconnectedSpace (sp4FXK5TN2MUHZ)) :=
  have _h550 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  have _h551 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact5KGK4UOJKY3V : ¬(TopologyByExample.PathPreconnectedSpace (sp4FXK5TN2MUHZ)) :=
  have _h554 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  have _h555 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factZRFQIB546PVA : ¬(LocallyConnectedSpace (sp4FXK5TN2MUHZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDZ6VV4LZVOMY («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factEUORYKOSMR2A : ¬(TopologyByExample.BiconnectedSpace (sp4FXK5TN2MUHZ)) :=
  propLogicHSOW4744KAQM _ _ factB2HEVGTL7V36 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4FXK5TN2MUHZ)))
private theorem factZXXFVFYEJ5V4 : T1Space (sp4FXK5TN2MUHZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXJ4R3HF4XLE3 Shared00.factIVLTXHFEXM4G («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact5IMDDYL5D3JL : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4FXK5TN2MUHZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4DEJJBYF3GYA («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact2OFXNOPPD33Q : ¬(TopologyByExample.HasDispersionPoint (sp4FXK5TN2MUHZ)) :=
  propLogicNXLAYIACK4BU _ _ _ factZXXFVFYEJ5V4 fact5IMDDYL5D3JL (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4FXK5TN2MUHZ)))
private theorem fact3ZXG4N75NR6U : ¬(TotallyDisconnectedSpace (sp4FXK5TN2MUHZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZ5UWYR3SIGEA («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factAMGR64XMVGWI : ¬(TotallySeparatedSpace (sp4FXK5TN2MUHZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4UW7C6AQJIKL («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factKTUVS4M323PO : ¬(ZeroDimensionalSpace (sp4FXK5TN2MUHZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQS6AUBSVE5MO («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factDD4GTQCBGP4X : ¬(TopologyByExample.ScatteredSpace (sp4FXK5TN2MUHZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factUXBKG6CXA2ZR («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factJZ5327C7YJO7 : ¬(DiscreteTopology (sp4FXK5TN2MUHZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factU4LOY3RJIWU3 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact5LFCAFJHABAV : ¬(TopologyByExample.PunctiformSpace (sp4FXK5TN2MUHZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factEZSX6IJH7QXB («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factFC6PMEEFELFW : TopologyByExample.HasCountableDispersionSet (sp4FXK5TN2MUHZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKKKO7XUVCIYP Shared00.factHIGK3ZGWBAPV («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factI64LWPPWQEJZ : ¬(ContractibleSpace (sp4FXK5TN2MUHZ)) :=
  propLogicHSOW4744KAQM _ _ fact5KGK4UOJKY3V (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4FXK5TN2MUHZ)))
private theorem factZ4YXAY6MKXZB : ¬(TopologyByExample.FixedPointProperty (sp4FXK5TN2MUHZ)) :=
  propLogicBTI3WTX5LYSO _ _ factB2HEVGTL7V36 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4FXK5TN2MUHZ)))
private theorem factPU4PZVXG77VI : CompactSpace (sp4FXK5TN2MUHZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factQYXZBQYYA5PO Shared00.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factACHQJ66I5FBO : LocallyCompactSpace (sp4FXK5TN2MUHZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAHCI5FDWO6DS Shared00.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factCXL75ZMNVC3W : SigmaCompactSpace (sp4FXK5TN2MUHZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factLKYMJGTJ3BH2 Shared00.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factSR4HMEJS7LSY : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4FXK5TN2MUHZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factK2UO2IWZZCW6 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factOKZUICLII7RK : TopologyByExample.HasIsolatedPoint (sp4FXK5TN2MUHZ) :=
  propLogic6HVVHUFGWDES _ _ _ Shared00.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factN3SFNHMXGZG2 : ¬(TopologyByExample.HomogeneousSpace (sp4FXK5TN2MUHZ)) :=
  have _h596 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  have _h597 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicQWYIEXF7PNPU _ _ _ Shared00.factDZ6VV4LZVOMY Shared00.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact355O37MAVPZU : ¬(TopologyByExample.BihomogeneousSpace (sp4FXK5TN2MUHZ)) :=
  propLogicHSOW4744KAQM _ _ factN3SFNHMXGZG2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4FXK5TN2MUHZ)))
private theorem factAQ6ZDZJCEJTL : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4FXK5TN2MUHZ)) :=
  propLogicTT6Q6YT72YEM _ _ _ _ _ _ _ _ _ _ Shared00.factRAFJHQKEUDSR Shared00.factHBQD4VHIGSBB Shared00.factAASJN4OWOGP5 Shared00.fact7MBE5QM3AHDX Shared00.fact7XCY5DW4GZJM («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factOYORDO2CTAH6 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4FXK5TN2MUHZ)) :=
  propLogicHSOW4744KAQM _ _ fact355O37MAVPZU (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4FXK5TN2MUHZ)))
private theorem factECEZLYUD7PKD : ¬(TopologyByExample.RigidSpace (sp4FXK5TN2MUHZ)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact2Z52AN6GOSPH («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJHDUQGS74DS6 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h609 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h608 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) Shared00.fact2B2YZ4FBU24H Shared00.factDZ6VV4LZVOMY h609
  exact h608
private theorem factSUVZOTHN2ELB : ¬(∃ o : LinearOrder (sp4FXK5TN2MUHZ), @OrderTopology (sp4FXK5TN2MUHZ) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared00.factQYXZBQYYA5PO Shared00.factDQORMFDCDOSA factJHDUQGS74DS6 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factKCP2TYLAB52N : ¬(TopologyByExample.EmbeddableInRealLine (sp4FXK5TN2MUHZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factYFH4NIZ2WQP3 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factMV3XNK4J4J4V : TopologyByExample.DimAtMostOneSpace (sp4FXK5TN2MUHZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKVJTNGSLP4CB Shared00.fact5GHANZSUCI62 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factAXCDMEMLGDQZ : TopologyByExample.FiniteDimensionalSpace (sp4FXK5TN2MUHZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJK32BAIFUFZJ Shared00.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact27GCLY4P23HP : TopologyByExample.CountableDimensionalSpace (sp4FXK5TN2MUHZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factLKU56JW3M7VW Shared00.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact4NGFTB4PB5MG : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4FXK5TN2MUHZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSXZZWI3MCDUN Shared00.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factJ2OM2XZGN2UO : TopologicalSpace.IsCompletelyMetrizableSpace (sp4FXK5TN2MUHZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact2TC6EJBQUBTF Shared00.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem factCCOS2HFXRTIN : TopologicalSpace.SeparableSpace (sp4FXK5TN2MUHZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRAFJHQKEUDSR Shared00.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGYGYREBIPDVU : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h626 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h625 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic2ONNXVYZFURY (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) Shared00.fact7MBE5QM3AHDX h626
    exact h625
private theorem fact3YVPOQMD34NH : PreconnectedSpace (spWNAHYJEIVBZO) :=
  propLogic42THJ6MRAORO _ _ Shared00.factS4LGU2DRFLIA Shared00.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factXUOWZH4L7JW3 : TopologyByExample.PathPreconnectedSpace (spWNAHYJEIVBZO) :=
  propLogic42THJ6MRAORO _ _ Shared00.factAFQNB75WNNXD Shared00.factAFQNB75WNNXD (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factQMDJGGLMT2E2 : LocallyConnectedSpace (spWNAHYJEIVBZO) :=
  propLogic42THJ6MRAORO _ _ Shared00.factMXZWGAOPM7Z6 Shared00.factMXZWGAOPM7Z6 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h634 : Nonempty unitInterval := inferInstance
  exact h634
private theorem factGYI2QDLZKL5N : ¬(TopologyByExample.BiconnectedSpace (spWNAHYJEIVBZO)) :=
  have _h635 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h636 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic2A4QOZ2YRGUV _ _ Shared00.factW66JCCXZ4NXA («conditional_rule.product-biconnected-factors» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factDL6EACR4ZEBA : ¬(TopologyByExample.HasDispersionPoint (spWNAHYJEIVBZO)) :=
  propLogic2A4QOZ2YRGUV _ _ Shared00.factD4TXN4YTBWLV («conditional_rule.product-has-dispersion-point-factors» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factCGYRHXYFUKE6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spWNAHYJEIVBZO)) :=
  have _h641 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h642 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact7IVDMND56V3Z («conditional_rule.product-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factXRANJ6ID5HYO : ¬(TotallyDisconnectedSpace (spWNAHYJEIVBZO)) :=
  have _h645 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h646 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicZ3UQKDYSAYKN _ _ Shared00.factV37E7SMVNWYK («conditional_rule.product-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factCKW27AZ7FNXI : ¬(TotallySeparatedSpace (spWNAHYJEIVBZO)) :=
  have _h649 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h650 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicZ3UQKDYSAYKN _ _ Shared00.factE2CNKZ7YCZ4Q («conditional_rule.product-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factSLLJYEHJDTKS : ¬(ZeroDimensionalSpace (spWNAHYJEIVBZO)) :=
  have _h653 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h654 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact62JPNCBVRHQM («conditional_rule.product-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factEMGDBFDGUMTT : ¬(TopologyByExample.ScatteredSpace (spWNAHYJEIVBZO)) :=
  have _h657 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h658 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicZ3UQKDYSAYKN _ _ Shared00.factLZJEORGIEESC («conditional_rule.product-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factCO2QYE46HMX6 : ¬(DiscreteTopology (spWNAHYJEIVBZO)) :=
  have _h661 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicAHLBXSEGHYIE _ _ Shared00.fact2ITWKRYHGREN («conditional_rule.product-discrete-first-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact4RYZMVLWVOEO : ¬(TopologyByExample.PunctiformSpace (spWNAHYJEIVBZO)) :=
  have _h664 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h665 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic2A4QOZ2YRGUV _ _ Shared00.fact525DNL55A5AQ («conditional_rule.product-punctiform-reflects» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factBQDTTZMBYRRS : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ Shared00.fact6JIIX4VPO64F Shared00.factUN2MJVDYFL6M (fun _ h2 ↦ «conditional_rule.cw-complex-omega-rothberger-implies-countable-dense-homogeneous» (X := (unitInterval)) (h2 := h2))
private theorem factWLN3DWJUQCKK : ¬(Countable unitInterval) :=
  propLogicHSOW4744KAQM _ _ factBQDTTZMBYRRS (fun _ ↦ «conditional_rule.countable-implies-omega-rothberger» (X := (unitInterval)))
private theorem factWYBKRYRRRYUR : ¬(TopologyByExample.HasCountableDispersionSet (spWNAHYJEIVBZO)) :=
  propLogicHFT7VIK6DIKV _ _ _ factWLN3DWJUQCKK Shared00.factV37E7SMVNWYK («conditional_rule.product-not-has-countable-dispersion-set-left» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factR5LMX7V4MLJP : ContractibleSpace (spWNAHYJEIVBZO) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factKUOPZWI4E7GA Shared00.factKUOPZWI4E7GA («conditional_rule.product-contractible» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factTA2DNPNQC2N5 : TopologyByExample.FixedPointProperty (spWNAHYJEIVBZO) := TopologyByExample.unitInterval_sq_fixedPointProperty
private theorem factZU6FJVQVEKKR : CompactSpace (spWNAHYJEIVBZO) :=
  propLogic42THJ6MRAORO _ _ Shared00.fact4WUNBJAIIFDP Shared00.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factOC2HNX7GNE7S : LocallyCompactSpace (spWNAHYJEIVBZO) :=
  propLogic42THJ6MRAORO _ _ Shared00.fact2EQETW5VIBJO Shared00.fact2EQETW5VIBJO (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factVSF2V7HLPEDX : SigmaCompactSpace (spWNAHYJEIVBZO) :=
  propLogic42THJ6MRAORO _ _ Shared00.factC36UFTQHDI3D Shared00.factC36UFTQHDI3D (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factTVA47AEGR4SJ : ¬(TopologyByExample.NowhereLocallyCompactSpace (spWNAHYJEIVBZO)) :=
  propLogicUJMSL3HGKMLX _ _ Shared00.factN7EF5XARPYFI Shared00.factN7EF5XARPYFI («conditional_rule.product-nowhere-locally-compact-clauses» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact5IDVVW756TQX : ¬(TopologyByExample.HasIsolatedPoint (spWNAHYJEIVBZO)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factJWK5HB6SLX2M («conditional_rule.product-has-isolated-point» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factSOHDQYB3XXLW : ¬(TopologyByExample.HomogeneousSpace (spWNAHYJEIVBZO)) := TopologyByExample.unitInterval_sq_not_homogeneous
private theorem factUVKATH4N2ZRH : ¬(TopologyByExample.BihomogeneousSpace (spWNAHYJEIVBZO)) :=
  propLogicHSOW4744KAQM _ _ factSOHDQYB3XXLW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spWNAHYJEIVBZO)))
private theorem factKKNP5GF7Q5RK : TopologicalSpace.IsCompletelyMetrizableSpace (spWNAHYJEIVBZO) :=
  propLogic42THJ6MRAORO _ _ Shared00.factDRIPGJVWVZKG Shared00.factDRIPGJVWVZKG (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factI2JDCIPAJHUT : TopologicalSpace.SeparableSpace (spWNAHYJEIVBZO) :=
  propLogic42THJ6MRAORO _ _ Shared00.factT7JRU7IEPCOS Shared00.factT7JRU7IEPCOS (fun _ _ ↦ «conditional_rule.product-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factC2IOTACBUWLT : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spWNAHYJEIVBZO)) :=
  propLogicSP3Q2EB54K4Z _ _ _ _ _ _ factKKNP5GF7Q5RK factI2JDCIPAJHUT fact3YVPOQMD34NH factOC2HNX7GNE7S factUVKATH4N2ZRH (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (spWNAHYJEIVBZO)))
private theorem factTLAWNVK5CBCN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spWNAHYJEIVBZO)) :=
  propLogicHSOW4744KAQM _ _ factUVKATH4N2ZRH (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spWNAHYJEIVBZO)))
private theorem factEXS4WP4LBCNY : ¬(TopologyByExample.RigidSpace (spWNAHYJEIVBZO)) :=
  have _h696 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h697 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic2A4QOZ2YRGUV _ _ Shared00.factGFZSDJJIK2FV («conditional_rule.product-rigid-reflects» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factEYG5CUI5W73R : SecondCountableTopology (spWNAHYJEIVBZO) :=
  propLogic42THJ6MRAORO _ _ Shared00.factMKMWRJW6O4OG Shared00.factMKMWRJW6O4OG (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factCF3KAI2ZJIBB : ¬(TopologyByExample.EmbeddableInRealLine (spWNAHYJEIVBZO)) :=
  have _h703 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h704 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicHMST7BWSWXWR _ _ Shared00.fact7IVDMND56V3Z Shared00.fact7IVDMND56V3Z («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMISR64HYL5R6 : ¬(∃ o : LinearOrder (spWNAHYJEIVBZO), @OrderTopology (spWNAHYJEIVBZO) _ o.toPreorder) := by
  have h706 : (SecondCountableTopology (spWNAHYJEIVBZO)) → (∃ o : LinearOrder (spWNAHYJEIVBZO), @OrderTopology (spWNAHYJEIVBZO) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spWNAHYJEIVBZO)) := by
    clear * -
    let X : Type _ := spWNAHYJEIVBZO
    intro h1 h2
    let : SecondCountableTopology (spWNAHYJEIVBZO) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spWNAHYJEIVBZO))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spWNAHYJEIVBZO))
  have h699 : ¬(∃ o : LinearOrder (spWNAHYJEIVBZO), @OrderTopology (spWNAHYJEIVBZO) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spWNAHYJEIVBZO)) (∃ o : LinearOrder (spWNAHYJEIVBZO), @OrderTopology (spWNAHYJEIVBZO) _ o.toPreorder) (SecondCountableTopology (spWNAHYJEIVBZO)) factEYG5CUI5W73R factCF3KAI2ZJIBB h706
  exact h699
private theorem factU4TEMGNVICEK : ¬(TopologyByExample.DimAtMostOneSpace (spWNAHYJEIVBZO)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
private theorem factWJSC4AXBNRZT : TopologyByExample.CWComplexSpace (spWNAHYJEIVBZO) :=
  propLogicV5NG7MQCDZND _ _ _ Shared00.fact6JIIX4VPO64F Shared00.fact6JIIX4VPO64F Shared00.fact2EQETW5VIBJO («conditional_rule.product-cw-complex-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact2PCUIX7NLP7P : TopologyByExample.FiniteDimensionalSpace (spWNAHYJEIVBZO) :=
  propLogicIRMZMUXRMMDI _ _ _ factWJSC4AXBNRZT factZU6FJVQVEKKR (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (spWNAHYJEIVBZO)))
private theorem factOF7LTLQQBEPQ : TopologyByExample.CountableDimensionalSpace (spWNAHYJEIVBZO) :=
  propLogic42THJ6MRAORO _ _ Shared00.factNRKZDHSKALHY Shared00.factNRKZDHSKALHY (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factPCGTQ5B7U2IJ : RegularSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ Shared00.factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
private theorem factV6DWC3AHSVI7 : NormalSpace (spWNAHYJEIVBZO) :=
  propLogicUJ7EBN44NHH7 _ _ _ _ _ _ Shared00.fact4WUNBJAIIFDP factPCGTQ5B7U2IJ Shared00.factMKMWRJW6O4OG Shared00.factN3AZUNRILF2F Shared00.factWWJJQTT2PXRZ («conditional_rule.product-normal-compact-regular-second-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factDWJ6TNNUUHYB : TopologyByExample.WeaklyInfiniteDimensionalSpace (spWNAHYJEIVBZO) :=
  propLogicIRMZMUXRMMDI _ _ _ factV6DWC3AHSVI7 fact2PCUIX7NLP7P (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (spWNAHYJEIVBZO)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTCMDR3GVDOCP : Nonempty TopologyByExample.PolishLineGap.Space := by
  have h720 : Nonempty TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.nonempty
  exact h720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OMHYXXV3FMG : Nonempty Unit := by
  have h722 : Nonempty Unit := inferInstance
  exact h722
private theorem factEH3HYFWZONUV : ¬(PreconnectedSpace (sp3XDMB6QUCW6P)) :=
  have _h721 : Nonempty TopologyByExample.PolishLineGap.Space := conditionTCMDR3GVDOCP
  have _h723 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factVGLCCYXMOXLO : ¬(TopologyByExample.PathPreconnectedSpace (sp3XDMB6QUCW6P)) :=
  have _h726 : Nonempty TopologyByExample.PolishLineGap.Space := conditionTCMDR3GVDOCP
  have _h727 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact4PO4DTTWJIAX : ¬(LocallyConnectedSpace (sp3XDMB6QUCW6P)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factI4VU4PAKGLRQ («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factC3S5APKJTCUI : ¬(TopologyByExample.BiconnectedSpace (sp3XDMB6QUCW6P)) :=
  propLogicHSOW4744KAQM _ _ factEH3HYFWZONUV (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3XDMB6QUCW6P)))
private theorem factJLCLFYTG6KUE : T1Space (sp3XDMB6QUCW6P) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.fact2LEAAROZZY5H Shared00.factGXCD5IOTW6PQ («conditional_rule.sum-t1» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factQF45O5F74HTH : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3XDMB6QUCW6P)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factGPDM7EXH4IYO («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factUPHT5JKF5ZAD : ¬(TopologyByExample.HasDispersionPoint (sp3XDMB6QUCW6P)) :=
  propLogicNXLAYIACK4BU _ _ _ factJLCLFYTG6KUE factQF45O5F74HTH (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3XDMB6QUCW6P)))
private theorem fact7PBPRY4AQSTN : ¬(TotallyDisconnectedSpace (sp3XDMB6QUCW6P)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factMEXDZTHWFH25 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factG7TKVLD6MTUE : ¬(TotallySeparatedSpace (sp3XDMB6QUCW6P)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factGKNMWR6AHPAD («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factLMTE77FM2FRF : ¬(ZeroDimensionalSpace (sp3XDMB6QUCW6P)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factAW7QQOHTJIQG («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factZIYYO6P5L56D : ¬(TopologyByExample.ScatteredSpace (sp3XDMB6QUCW6P)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factMEJPFJPMJ2OG («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factYINIE4FWQBCF : ¬(DiscreteTopology (sp3XDMB6QUCW6P)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factAL3MN2U5COSN («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factLI73UVWBV7TJ : ¬(TopologyByExample.PunctiformSpace (sp3XDMB6QUCW6P)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factG4I3D4TPIC4F («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factZFDOHSEVX53C : TopologyByExample.HasCountableDispersionSet (sp3XDMB6QUCW6P) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factJW5NDMFPZHIK Shared00.factW5C6AGMQFP6V («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factJTVQEAULMWDC : ¬(ContractibleSpace (sp3XDMB6QUCW6P)) :=
  propLogicHSOW4744KAQM _ _ factVGLCCYXMOXLO (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3XDMB6QUCW6P)))
private theorem factEEDSTL3MZJAX : ¬(TopologyByExample.FixedPointProperty (sp3XDMB6QUCW6P)) :=
  propLogicBTI3WTX5LYSO _ _ factEH3HYFWZONUV (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3XDMB6QUCW6P)))
private theorem factVF2CRNKX6WRF : ¬(CompactSpace (sp3XDMB6QUCW6P)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factHNQ6NA5JVVIV («conditional_rule.sum-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factMM4ATQGCLUGA : ¬(LocallyCompactSpace (sp3XDMB6QUCW6P)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factVNCAHRHHM5SJ («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factGNGNHUMWOYDB : SigmaCompactSpace (sp3XDMB6QUCW6P) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factZ3QJPBEYCP2J Shared00.factOWEHMMPA37ID («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factU2MV2M2JMYYA : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3XDMB6QUCW6P)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared00.factS5CIHGBI63UB («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factS4KKHM576J3A : TopologyByExample.HasIsolatedPoint (sp3XDMB6QUCW6P) :=
  propLogicVNIQMVJV7AXF _ _ _ Shared00.fact5DGSR5KVH76M («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factAEDQGSIU6AI5 : ¬(TopologyByExample.HomogeneousSpace (sp3XDMB6QUCW6P)) :=
  have _h768 : Nonempty TopologyByExample.PolishLineGap.Space := conditionTCMDR3GVDOCP
  have _h769 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicTFPEMK7M3Q2Y _ _ _ Shared00.factI4VU4PAKGLRQ Shared00.factZQSFFM3NNBZF («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factRIWPNUHSY6US : ¬(TopologyByExample.BihomogeneousSpace (sp3XDMB6QUCW6P)) :=
  propLogicHSOW4744KAQM _ _ factAEDQGSIU6AI5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3XDMB6QUCW6P)))
private theorem factHJS5ZJYUO2W3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolishLineGap.Space) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ Shared00.factZ3QJPBEYCP2J Shared00.fact3F4H5ZNWUJQL Shared00.factACS4Y4VZI2NR Shared00.factVNCAHRHHM5SJ (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem factWOOEUK7SKANC : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3XDMB6QUCW6P)) :=
  propLogic53NALFCPNGSK _ _ _ _ _ _ _ _ _ _ Shared00.factMTAIDHU6JRFV Shared00.factOJZBE3JPJAET Shared00.factP5FTKM7LQ4SR Shared00.fact56263QZYBQ4A factHJS5ZJYUO2W3 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem fact7MBJBINKT26K : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3XDMB6QUCW6P)) :=
  propLogicHSOW4744KAQM _ _ factRIWPNUHSY6US (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3XDMB6QUCW6P)))
private theorem factAWPSPH3P35WA : ¬(TopologyByExample.RigidSpace (sp3XDMB6QUCW6P)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factSFT2JNXVBAWQ («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factPONYHYUYZTKF : ¬(∃ o : LinearOrder (sp3XDMB6QUCW6P), @OrderTopology (sp3XDMB6QUCW6P) _ o.toPreorder) := TopologyByExample.PolishLineGap.sumCompact_not_linearlyOrderable
private theorem factKLIEXFTAWQF3 : TopologyByExample.EmbeddableInRealLine (sp3XDMB6QUCW6P) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factJUFWAKSWUEUX Shared00.factCQRCTFN4WQS2 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factGZPJVWB62W4D : TopologyByExample.DimAtMostOneSpace (sp3XDMB6QUCW6P) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factVOUADKOVWGHI Shared00.factT4ZJQN437INL («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factZTH5NXRSGFYQ : TopologyByExample.FiniteDimensionalSpace (sp3XDMB6QUCW6P) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factKQFMCQGZHR7K Shared00.factUTGELA6WK3LE («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factKMOVJM2R2ARW : TopologyByExample.CountableDimensionalSpace (sp3XDMB6QUCW6P) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factS4YLZPQBBQMN Shared00.factXBB3FB6T4XVQ («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factIEGC7PH2YF57 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3XDMB6QUCW6P) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factSSECWSBONLEA Shared00.factP4XW25DR3NVD («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factMXAUNEHG3VVB : TopologicalSpace.IsCompletelyMetrizableSpace (sp3XDMB6QUCW6P) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factTXJJR5DHJM6Q Shared00.factCO53UPNO2S7E («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
private theorem factUIPHPO2HNXKW : TopologicalSpace.SeparableSpace (sp3XDMB6QUCW6P) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factMTAIDHU6JRFV Shared00.factOJZBE3JPJAET («conditional_rule.sum-separable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQOFB5G26IOPK : Nonempty TopologyByExample.PolishInterlace.Space := by
  have h797 : Nonempty TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.nonempty
  exact h797
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionRDSJB63MC5TE : Nonempty (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) := by
  have h798 : Nonempty TopologyByExample.PolishInterlace.Space := conditionQOFB5G26IOPK
  let : Nonempty TopologyByExample.PolishInterlace.Space := h798
  have h796 : Nonempty (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) := inferInstance
  exact h796
private theorem fact3K6QUNOK4FYC : ¬(PreconnectedSpace (spONC7HLXWD6WW)) :=
  have _h799 : Nonempty (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) := conditionRDSJB63MC5TE
  have _h800 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factXIYZRFUI2AWP : ¬(TopologyByExample.PathPreconnectedSpace (spONC7HLXWD6WW)) :=
  have _h803 : Nonempty (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) := conditionRDSJB63MC5TE
  have _h804 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factVHUT7DXC4TQU : ¬(LocallyConnectedSpace (spONC7HLXWD6WW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUV3TOEB6KLUL («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factTVNOOJ2H3JVP : ¬(TopologyByExample.BiconnectedSpace (spONC7HLXWD6WW)) :=
  propLogicHSOW4744KAQM _ _ fact3K6QUNOK4FYC (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spONC7HLXWD6WW)))
private theorem factYKWHOEQW3U2U : T1Space (spONC7HLXWD6WW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factLF2CSBS4XK7V Shared00.factGXCD5IOTW6PQ («conditional_rule.sum-t1» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factYASSRMGJTNO6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spONC7HLXWD6WW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYTM7FQCS5A6K («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factKNJKQTVZOTBB : ¬(TopologyByExample.HasDispersionPoint (spONC7HLXWD6WW)) :=
  propLogicNXLAYIACK4BU _ _ _ factYKWHOEQW3U2U factYASSRMGJTNO6 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spONC7HLXWD6WW)))
private theorem fact3AFTGFMFLJBL : ¬(TotallyDisconnectedSpace (spONC7HLXWD6WW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHTG33LM6VMRO («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factMWI54CNIOV3H : ¬(TotallySeparatedSpace (spONC7HLXWD6WW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factK5V4R56LG2FC («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factZRLKKNUKYXIQ : ¬(ZeroDimensionalSpace (spONC7HLXWD6WW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSASMRXT6UKFH («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factTQSWYM4YOYPA : ¬(TopologyByExample.ScatteredSpace (spONC7HLXWD6WW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSO6JIPERWG2T («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem fact5CKX5QCG55H2 : ¬(DiscreteTopology (spONC7HLXWD6WW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact75PHURLT57VU («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factC4IC6LN3I7V6 : ¬(TopologyByExample.PunctiformSpace (spONC7HLXWD6WW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBFQHTGTXRL6P («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem fact2HPTHPVCR7ON : TopologyByExample.HasCountableDispersionSet (spONC7HLXWD6WW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factCUCH2GSIAJCO Shared00.factW5C6AGMQFP6V («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factWAFIZUYWCOQT : ¬(ContractibleSpace (spONC7HLXWD6WW)) :=
  propLogicHSOW4744KAQM _ _ factXIYZRFUI2AWP (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spONC7HLXWD6WW)))
private theorem factH4MXSJWHXZWI : ¬(TopologyByExample.FixedPointProperty (spONC7HLXWD6WW)) :=
  propLogicBTI3WTX5LYSO _ _ fact3K6QUNOK4FYC (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spONC7HLXWD6WW)))
private theorem factXZLGJSKYYWCO : ¬(CompactSpace (spONC7HLXWD6WW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7B7T2TW7IBI2 («conditional_rule.sum-compact» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factD2DESRNE7WFN : ¬(LocallyCompactSpace (spONC7HLXWD6WW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYOHC5NEGOTZE («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factXW2Q4373UXVQ : ¬(SigmaCompactSpace (spONC7HLXWD6WW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factFSQNXF5PMDDY («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem fact2SF4BIH7EOYF : ¬(TopologyByExample.NowhereLocallyCompactSpace (spONC7HLXWD6WW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact27KK2WTTAGCQ («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factCLFTKSC3LYCA : TopologyByExample.HasIsolatedPoint (spONC7HLXWD6WW) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.fact5DGSR5KVH76M («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factDIPLD2VFFZWF : ¬(TopologyByExample.HomogeneousSpace (spONC7HLXWD6WW)) :=
  have _h845 : Nonempty (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) := conditionRDSJB63MC5TE
  have _h846 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicTFPEMK7M3Q2Y _ _ _ Shared00.factUV3TOEB6KLUL Shared00.factZQSFFM3NNBZF («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factTKVQM7ZJRNP5 : ¬(TopologyByExample.BihomogeneousSpace (spONC7HLXWD6WW)) :=
  propLogicHSOW4744KAQM _ _ factDIPLD2VFFZWF (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spONC7HLXWD6WW)))
private theorem factYONYQS2UQYJ4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spONC7HLXWD6WW)) :=
  propLogicUB7C3OOHYYQS _ _ _ _ _ _ _ _ _ _ Shared00.fact2YLYLZOSKWJW Shared00.factOJZBE3JPJAET Shared00.factLGGORL2LBYP6 Shared00.fact56263QZYBQ4A Shared00.factMKBSTIOS4VAT («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factXHV7K2WN6K4R : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spONC7HLXWD6WW)) :=
  propLogicHSOW4744KAQM _ _ factTKVQM7ZJRNP5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spONC7HLXWD6WW)))
private theorem fact4XMO4C6TDWSC : ¬(TopologyByExample.RigidSpace (spONC7HLXWD6WW)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factCZ2D7T724YXS («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factSUBWF46PM7JH : ¬(∃ o : LinearOrder (spONC7HLXWD6WW), @OrderTopology (spONC7HLXWD6WW) _ o.toPreorder) := TopologyByExample.PolishInterlace.not_orderable_point
private theorem factOK3MJJ36DK35 : TopologyByExample.EmbeddableInRealLine (spONC7HLXWD6WW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTASCH7RM6CQX Shared00.factCQRCTFN4WQS2 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factEGJGPC6PCG3A : TopologyByExample.DimAtMostOneSpace (spONC7HLXWD6WW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSJBT243W7U5S Shared00.factT4ZJQN437INL («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factHZLDQOPX6TND : TopologyByExample.FiniteDimensionalSpace (spONC7HLXWD6WW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2IW6XF76QA2K Shared00.factUTGELA6WK3LE («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factBPVOAK3CHY7Y : TopologyByExample.CountableDimensionalSpace (spONC7HLXWD6WW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factHGYRIR5G5GA5 Shared00.factXBB3FB6T4XVQ («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factC3OHTINPLRLF : TopologyByExample.WeaklyInfiniteDimensionalSpace (spONC7HLXWD6WW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factD6PHOVLEOKQ3 Shared00.factP4XW25DR3NVD («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factLA7XVZPYOWAU : TopologicalSpace.IsCompletelyMetrizableSpace (spONC7HLXWD6WW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4ZFWHAZGZ4AJ Shared00.factCO53UPNO2S7E («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factFZDVFPQDSSKB : TopologicalSpace.SeparableSpace (spONC7HLXWD6WW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2YLYLZOSKWJW Shared00.factOJZBE3JPJAET («conditional_rule.sum-separable» (X := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) (Y := (Unit)))
private theorem factXILJ2AUG2O4A : PreconnectedSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factO5X6XJ6GJDOF Shared00.factEDKHJA43SFQQ (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL4T6INJ3IRQA : Nonempty TopologyByExample.DyadicSolenoid.Space := by
  have h873 : Nonempty TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h873
private theorem factJ2JISOAGQBIO : ¬(TopologyByExample.PathPreconnectedSpace (spOJQUFQ3NA2RD)) :=
  have _h874 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h875 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factO64FDBHVQW7D («conditional_rule.product-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factA35CUAS5BJ5B : ¬(LocallyConnectedSpace (spOJQUFQ3NA2RD)) :=
  have _h878 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h879 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQJ4LHUIIIZC5 («conditional_rule.product-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factJNQKQFFY6AMX : ¬(TopologyByExample.BiconnectedSpace (spOJQUFQ3NA2RD)) :=
  have _h882 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h883 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicNACS6WE5I6RT _ _ _ Shared00.factGR4LQJNUTVAW («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factNYPH2TAWBAIY : ¬(TopologyByExample.HasDispersionPoint (spOJQUFQ3NA2RD)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factXB27OBEESSPN («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factTUZMNRUSQP5A : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spOJQUFQ3NA2RD)) :=
  have _h888 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h889 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEWATEF2HCZK5 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factHIMPC7SCFOR3 : ¬(TotallyDisconnectedSpace (spOJQUFQ3NA2RD)) :=
  have _h892 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h893 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact2JWGDBHIT6OK («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factIOCQ42ZZFOUE : ¬(TotallySeparatedSpace (spOJQUFQ3NA2RD)) :=
  have _h896 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h897 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5YVVCS5Y5E6L («conditional_rule.product-totally-separated» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factJCMOTUSTY5CB : ¬(ZeroDimensionalSpace (spOJQUFQ3NA2RD)) :=
  have _h900 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h901 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact6Y6EU3P4MVYT («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact6FMTE47TTC6Y : ¬(TopologyByExample.ScatteredSpace (spOJQUFQ3NA2RD)) :=
  have _h904 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h905 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJD5JT2XTI5NX («conditional_rule.product-scattered» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factECBE33UEX7Y5 : ¬(DiscreteTopology (spOJQUFQ3NA2RD)) :=
  have _h908 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicFMFBO3QBI4TO _ _ Shared00.factNYP6UA476ECZ («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factCFQFWYM64D2A : ¬(TopologyByExample.PunctiformSpace (spOJQUFQ3NA2RD)) :=
  have _h911 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h912 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicNACS6WE5I6RT _ _ _ Shared00.factCYV47U7HKWUL («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factEQPLLW6E7GYS : ¬(TopologyByExample.HasCountableDispersionSet (spOJQUFQ3NA2RD)) :=
  have _h915 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h916 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicNACS6WE5I6RT _ _ _ Shared00.factKVOTFIS4NV56 («conditional_rule.product-has-countable-dispersion-set-factors» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factG63EZB6YXGST : ¬(ContractibleSpace (spOJQUFQ3NA2RD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGCHUUDOQK63Y («conditional_rule.product-contractible» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factBGJXP3YKITFW : ¬(TopologyByExample.FixedPointProperty (spOJQUFQ3NA2RD)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factGQ73TLBJFTQH («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact3VNRRK6E454K : ¬(CompactSpace (spOJQUFQ3NA2RD)) :=
  have _h923 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h924 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factQYY5MQUMXHDH («conditional_rule.product-compact» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factVDJRVGHB6ERQ : ¬(LocallyCompactSpace (spOJQUFQ3NA2RD)) :=
  have _h927 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h928 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicJTINVRQPEKBV _ _ _ Shared00.factE2P7EWTN2AXP («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factSPKAKDE6JGJ5 : ¬(SigmaCompactSpace (spOJQUFQ3NA2RD)) :=
  have _h931 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h932 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJRHNZX4R3UDF («conditional_rule.product-sigma-compact» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factUD7H7INCZ4UM : TopologyByExample.NowhereLocallyCompactSpace (spOJQUFQ3NA2RD) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.factSOL37IGTIBFZ («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factRLLBYWIHLOKT : ¬(TopologyByExample.HasIsolatedPoint (spOJQUFQ3NA2RD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKIQ4W7IIG2NV («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factFNJ7FOA5OTDF : TopologyByExample.HomogeneousSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact54C2NL2RTFHL Shared00.factZV3LPOKLV3CB (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factQCW5UTDEU34Z : TopologyByExample.BihomogeneousSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factGM427PHMRZVR Shared00.factHHKDU5WUMUAB (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factFQAI6U2LGWKG : T2Space (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factL2R2SRW6CPR6 («conditional_rule.countable-power-t2» (X := (ℝ)))
private theorem fact4IAMZMHD4IGD : T2Space (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factH734G6Z2BWRW factFQAI6U2LGWKG (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factNLAETBTRPMPO : SecondCountableTopology (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factBJJKD27O2K5H Shared00.factCMVT2SXJMZCH (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact7X65MV7OUS4Y : RegularSpace (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factD4LMTRH63KUP («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem factXECFQRRMBN7O : RegularSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factL5ASPYUE5NW2 fact7X65MV7OUS4Y (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factLDSXVGI34VDI : TopologicalSpace.IsCompletelyMetrizableSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact53A5U2KIMSCO Shared00.fact3J3KNAJMNSYU (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factCX2ECF3VFSYN : BaireSpace (spOJQUFQ3NA2RD) :=
  propLogicOVQ5B3QYRHE2 _ _ factLDSXVGI34VDI (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (spOJQUFQ3NA2RD)))
private theorem factOU2G76EGQZMF : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spOJQUFQ3NA2RD)) :=
  propLogicTK75DMTXM7UQ _ _ _ _ _ _ _ _ fact4IAMZMHD4IGD factNLAETBTRPMPO factFNJ7FOA5OTDF factXECFQRRMBN7O factCX2ECF3VFSYN factCFQFWYM64D2A factA35CUAS5BJ5B (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := (spOJQUFQ3NA2RD)) (h7 := h7))
private theorem factVSRIB2ZB64DP : TopologyByExample.AdmitsTopologicalGroupStructure (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factLFXFDB237QQL Shared00.factI32JD5S6NSWH (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factQOWOKAMC4U5Y : ¬(TopologyByExample.RigidSpace (spOJQUFQ3NA2RD)) :=
  have _h961 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h962 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicNACS6WE5I6RT _ _ _ Shared00.factGGSE5TACYWXR («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factKPSKVDV77YJW : ¬(∃ o : LinearOrder (spOJQUFQ3NA2RD), @OrderTopology (spOJQUFQ3NA2RD) _ o.toPreorder) :=
  have _h965 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h966 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.factXLRFNUYB2Q6F Shared00.factD35MTLQN3HHG («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factNWNKGVAA5WDP : ¬(TopologyByExample.EmbeddableInRealLine (spOJQUFQ3NA2RD)) :=
  have _h969 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h970 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6XSIBGJM5SVG _ _ _ Shared00.factEWATEF2HCZK5 Shared00.fact657U7IQ2QLBM («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factN62RX7F5KIGI : ¬(TopologyByExample.DimAtMostOneSpace (spOJQUFQ3NA2RD)) :=
  have _h973 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h974 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicJTINVRQPEKBV _ _ _ Shared00.factD5XVU5EQR2K5 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factTG7MJ2R6BT4M : ¬(TopologyByExample.FiniteDimensionalSpace (spOJQUFQ3NA2RD)) :=
  have _h977 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h978 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact2KWUSGUXN3ZB («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factHWWUVYEWHQP6 : ¬(TopologyByExample.CountableDimensionalSpace (spOJQUFQ3NA2RD)) :=
  have _h981 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h982 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicJTINVRQPEKBV _ _ _ Shared00.factHJOR7KBBGYRF («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factBR3IHHLOEV4S : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spOJQUFQ3NA2RD)) :=
  have _h985 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h986 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicJTINVRQPEKBV _ _ _ Shared00.factFZD5FG33RSJP («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact3DENCXMREEDX : TopologicalSpace.SeparableSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factDR4IJU3JCRNP Shared00.factGUYY32KZSILW (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact4M43B2AFMKIA : TopologyByExample.FixedPointProperty TopologyByExample.UniversalDendriteConstruction.Space := TopologyByExample.PolishSpaces.universalDendrite_fixedPointProperty
private theorem fact7BDX725BD57H : PreconnectedSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact4M43B2AFMKIA (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factYV43KM4DCB53 : TopologyByExample.ArcConnectedSpace TopologyByExample.UniversalDendriteConstruction.Space := TopologyByExample.UniversalDendriteConstruction.arcConnectedSpace
private theorem factFWUYSD2PY57X : TopologyByExample.PathPreconnectedSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factYV43KM4DCB53 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factVEHUKQAU57B5 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.UniversalDendriteConstruction.Space := TopologyByExample.UniversalDendriteConstruction.locallyArcConnectedSpace
private theorem fact5KU2OMEBCSEN : LocallyPathConnectedSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factVEHUKQAU57B5 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem fact2IAMQ2KPA22P : LocallyConnectedSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact5KU2OMEBCSEN (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factC7NBYQNT5KRH : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.UniversalDendriteConstruction.Space) := TopologyByExample.UniversalDendriteConstruction.not_biconnected
private theorem factKV4YUROC6QT6 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UniversalDendriteConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factC7NBYQNT5KRH (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factUSJHE2522GUP : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.UniversalDendriteConstruction.Space) := TopologyByExample.PolishSpaces.universalDendrite_not_countableDenseHomogeneous
private theorem factGV5PURZQFMUR : ¬(DiscreteTopology TopologyByExample.UniversalDendriteConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factUSJHE2522GUP (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factBYFB5WM4Z4ID : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact5KU2OMEBCSEN factGV5PURZQFMUR (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factCBPOMMQ4UMBJ : ¬(TotallyDisconnectedSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ fact7BDX725BD57H factGV5PURZQFMUR (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factVBDA4SX7TKBY : ¬(TotallySeparatedSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factCBPOMMQ4UMBJ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factKND7CVU3Q3ZF : CompactSpace TopologyByExample.UniversalDendriteConstruction.Space := inferInstance
private theorem fact6AQ6T4YRQCLW : TopologicalSpace.MetrizableSpace TopologyByExample.UniversalDendriteConstruction.Space := inferInstance
private theorem factSP5OT65CTWAC : T2Space TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ fact6AQ6T4YRQCLW (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factOKXS2FZMJDSH : ¬(∃ o : LinearOrder TopologyByExample.UniversalDendriteConstruction.Space, @OrderTopology TopologyByExample.UniversalDendriteConstruction.Space _ o.toPreorder) := TopologyByExample.CompactHausdorff.wazewskiUniversalDendrite_not_linearlyOrderable
private theorem fact4PJWO6BCSJ2N : ¬(ZeroDimensionalSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
  propLogicKOVK2WMUSBS6 _ _ _ _ _ factKND7CVU3Q3ZF factSP5OT65CTWAC fact6AQ6T4YRQCLW factOKXS2FZMJDSH (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factL2YNFDIXKMVD : ¬(TopologyByExample.ScatteredSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ factVEHUKQAU57B5 factGV5PURZQFMUR (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factRN2PJVE4JBZN : ¬(TopologyByExample.PunctiformSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factBYFB5WM4Z4ID (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factU2TM2JY3VHE6 : TopologyByExample.HasCountableDispersionSet TopologyByExample.UniversalDendriteConstruction.Space := TopologyByExample.PolishSpaces.universalDendrite_hasCountableDispersionSet
private theorem factRUF364WTTJ3P : ContractibleSpace TopologyByExample.UniversalDendriteConstruction.Space := TopologyByExample.PolishSpaces.universalDendrite_contractible
private theorem factLTT2PHZIQ7JK : RegularSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ fact6AQ6T4YRQCLW (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factWZ2GIENVCBDR : WeaklyLocallyCompactSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factKND7CVU3Q3ZF (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factPIZCQTH4KEW6 : LocallyCompactSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factLTT2PHZIQ7JK factWZ2GIENVCBDR (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factZJ4JKYBE6OIU : SigmaCompactSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factKND7CVU3Q3ZF (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5NLHA5PF27ZG : Nonempty TopologyByExample.UniversalDendriteConstruction.Space := by
  have h1025 : Nonempty TopologyByExample.UniversalDendriteConstruction.Space := inferInstance
  exact h1025
private theorem fact4EM77ILNG7FH : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
  have _h1026 : Nonempty TopologyByExample.UniversalDendriteConstruction.Space := condition5NLHA5PF27ZG
  propLogic27A7SAUGIGCQ _ _ factWZ2GIENVCBDR (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factMSVZBEHPAKTN : T1Space TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factSP5OT65CTWAC (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem fact4WL4F33BOOUV : ¬(Subsingleton TopologyByExample.UniversalDendriteConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factC7NBYQNT5KRH (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factPMUER4VIVBQH : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.UniversalDendriteConstruction.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ fact7BDX725BD57H factMSVZBEHPAKTN fact4WL4F33BOOUV (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factIEA2KF7M4R47 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UniversalDendriteConstruction.Space) := TopologyByExample.PolishSpaces.universalDendrite_not_homogeneous
private theorem factOYXAUKEUPXPF : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factIEA2KF7M4R47 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factNIN5HLGOORCJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.UniversalDendriteConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factOYXAUKEUPXPF (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factXI3SNITHP6UI : ¬(TopologyByExample.RigidSpace TopologyByExample.UniversalDendriteConstruction.Space) := TopologyByExample.UniversalDendriteConstruction.not_rigidSpace
private theorem factHAUJ2SNOWO5H : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.UniversalDendriteConstruction.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factKND7CVU3Q3ZF factOKXS2FZMJDSH (fun _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-implies-linearly-orderable» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factVEFXPYERL6FO : TopologyByExample.DimAtMostOneSpace TopologyByExample.UniversalDendriteConstruction.Space := TopologyByExample.PolishSpaces.universalDendrite_dimAtMostOne
private theorem factDEZPM666MQIQ : TopologyByExample.FiniteDimensionalSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factVEFXPYERL6FO (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factCV4SNNDDUKX2 : TopologicalSpace.SeparableSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogic4SX2UIMPHRR6 _ _ factUSJHE2522GUP (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.UniversalDendriteConstruction.Space)) (h1 := h1))
private theorem factB4DXJ2CPJT7M : SecondCountableTopology TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogicB6XQEAJICZUX _ _ _ fact6AQ6T4YRQCLW factCV4SNNDDUKX2 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem fact3IMVHIZD4VJ3 : TopologyByExample.CountableDimensionalSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factDEZPM666MQIQ factB4DXJ2CPJT7M factLTT2PHZIQ7JK (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factEZZMF5LXYLR7 : NormalSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogicB6XQEAJICZUX _ _ _ factKND7CVU3Q3ZF factSP5OT65CTWAC (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem fact3XHOYHCRSOCR : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factEZZMF5LXYLR7 factDEZPM666MQIQ (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
private theorem factN75ITJNJBL6F : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.UniversalDendriteConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ fact6AQ6T4YRQCLW factWZ2GIENVCBDR (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.UniversalDendriteConstruction.Space)))
-- 0000000000000000000000000000000: sum(comb-space, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) := ⟨factCRCVQQRRAZ7H, factWJTBRHK3FJYG, factPJASZXJ63V33, factZ4HXGJDJKFG3, factNGSZAWM6662C, factNYTF6ZMMEBHM, factTGS5UT2V4C7V, factZZIQS2UKLRVK, factCDIK5OAVQGQG, factGHWAMAI7SPOH, factXJ4IRIUI2G6V, factX2PJSHWT4DT3, factTF5J43FSYXUL, factL4Z6T5WJIC2U, factNKRGVOTUKROQ, fact7TZSKBNSJEXC, fact6HF5HRJDSE5M, fact7SR5W6OUFTW3, factWNSYQBWIP3H7, factVSBDPXLAWNVD, fact35KG7Z3QWKVY, factFRI63CEHUT55, factCB2KEJYNNWDV, factPWIBJSXLKX24, factATG2RR46SFTU, fact3XC2KLIB7Z3T, fact2BINMX6IEMKJ, factS5NUB7T7LT5Y, factSS4JLNSCB7BS, factOX2AOEHSMX2H, factOWUVPJDDOD5M⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) = (fun i ↦ (0 : Nat).testBit i.val) :=
  Core.mk_realises 0 (dec_false factCRCVQQRRAZ7H) (dec_false factWJTBRHK3FJYG) (dec_false factPJASZXJ63V33) (dec_false factZ4HXGJDJKFG3) (dec_false factNGSZAWM6662C) (dec_false factNYTF6ZMMEBHM) (dec_false factTGS5UT2V4C7V) (dec_false factZZIQS2UKLRVK) (dec_false factCDIK5OAVQGQG) (dec_false factGHWAMAI7SPOH) (dec_false factXJ4IRIUI2G6V) (dec_false factX2PJSHWT4DT3) (dec_false factTF5J43FSYXUL) (dec_false factL4Z6T5WJIC2U) (dec_false factNKRGVOTUKROQ) (dec_false fact7TZSKBNSJEXC) (dec_false fact6HF5HRJDSE5M) (dec_false fact7SR5W6OUFTW3) (dec_false factWNSYQBWIP3H7) (dec_false factVSBDPXLAWNVD) (dec_false fact35KG7Z3QWKVY) (dec_false factFRI63CEHUT55) (dec_false factCB2KEJYNNWDV) (dec_false factPWIBJSXLKX24) (dec_false factATG2RR46SFTU) (dec_false fact3XC2KLIB7Z3T) (dec_false fact2BINMX6IEMKJ) (dec_false factS5NUB7T7LT5Y) (dec_false factSS4JLNSCB7BS) (dec_false factOX2AOEHSMX2H) (dec_false factOWUVPJDDOD5M)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (0 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)), inferInstance, ⟨factDDBTKLBHQTWH, fact24S44MC2JRP3⟩, realises0⟩
-- 0010000000000001110000000000000: product(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact34ARQC5FDYRZ, factGM3YNIPZ3YLF, factYOQKM4HT5DGF, factUXHXTRUBWPMN, factAXXEE6QGASSH, factZHGUBVGHUUBF, factMZ5QNW7DB4JH, factRVXH6VFTD4WK, factUE35HF543HQO, factYYV34H4WATUM, factMNIPBT7MALKD, factQVDWHE7V6MDC, factL6L7ZXKTOJBI, factNJX3XIJTWM4S, fact2IX6DBUX2AEO, factRUTRZ7Y6WFK2, factSNZATTK5JGRM, fact45A4P37HUCVH, factMH2DCDU2ULEN, factH3DXFC4NGST4, factUAJFWFLGAPR4, factRQQE3POVMJIL, factKKYOQEEG3FCS, factLXQEHX7G3CXZ, factG5YAEYCMFCUX, factHMZXFZZUT4FF, factLPG5OSS5SHPX, fact33CZLRAGQNRL, factBO57TEUOYGK3, factS4ZVIZXEV5OC, fact25USAMQAHPMJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((Bool) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229380 : Nat).testBit i.val) :=
  Core.mk_realises 229380 (dec_false fact34ARQC5FDYRZ) (dec_false factGM3YNIPZ3YLF) (dec_true factYOQKM4HT5DGF) (dec_false factUXHXTRUBWPMN) (dec_false factAXXEE6QGASSH) (dec_false factZHGUBVGHUUBF) (dec_false factMZ5QNW7DB4JH) (dec_false factRVXH6VFTD4WK) (dec_false factUE35HF543HQO) (dec_false factYYV34H4WATUM) (dec_false factMNIPBT7MALKD) (dec_false factQVDWHE7V6MDC) (dec_false factL6L7ZXKTOJBI) (dec_false factNJX3XIJTWM4S) (dec_false fact2IX6DBUX2AEO) (dec_true factRUTRZ7Y6WFK2) (dec_true factSNZATTK5JGRM) (dec_true fact45A4P37HUCVH) (dec_false factMH2DCDU2ULEN) (dec_false factH3DXFC4NGST4) (dec_false factUAJFWFLGAPR4) (dec_false factRQQE3POVMJIL) (dec_false factKKYOQEEG3FCS) (dec_false factLXQEHX7G3CXZ) (dec_false factG5YAEYCMFCUX) (dec_false factHMZXFZZUT4FF) (dec_false factLPG5OSS5SHPX) (dec_false fact33CZLRAGQNRL) (dec_false factBO57TEUOYGK3) (dec_false factS4ZVIZXEV5OC) (dec_false fact25USAMQAHPMJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229380 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨factMWSQESOQD7L4, factIYHGGMFCX3SC⟩, realises19⟩
-- 1110000000000111110000000000000: hilbert-cube-with-tail
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (PreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail)) ∧ (ContractibleSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail) ∧ (CompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (SigmaCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) := ⟨Shared00.factTTXXUZPMBHN6, fact7WNQL5URHHYK, Shared00.factDE6JA7AIX6AR, Shared00.factTXH3YMRZHAEB, Shared00.factADPL6I7WCINL, Shared00.factICLIGC5LQPGX, Shared00.factP4A6HBVL6G6O, Shared00.factZDGYCCWD6BU3, Shared00.factB4G73PUDX2LH, Shared00.factEBNH2ASGIYBS, Shared00.fact4KQSEDRHUJPS, Shared00.factDIWJRPFAAAR4, Shared00.factJX4DDLKSAYFF, factDMLXF6CONM6O, Shared00.factO3TKJ2K74H3F, Shared00.factREE4VVS2OLAY, Shared00.factXOAQ2XWCOESK, Shared00.factE4JK3BQNJG6J, Shared00.factR4ESMJQPRTFR, Shared00.fact6DFV2JL3KYHP, Shared00.factFPHMDZZXBO5N, factAGIYEXERAQ5K, Shared00.factSHBISO7ZBJ6Y, factQYRROV6DX4PM, Shared00.factAQQAI6NMP4FY, Shared00.factTCHMJLVLKVF4, Shared00.factNOOXHLR2LZX7, Shared00.factMHKIZD7CZ46Q, Shared00.factW2F4D4LXGYLF, Shared00.factLVL4PKSXRCE7, Shared00.factD3JXZ4EAFDOM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (TopologyByExample.HilbertCubeWithTail) = (fun i ↦ (253959 : Nat).testBit i.val) :=
  Core.mk_realises 253959 (dec_true Shared00.factTTXXUZPMBHN6) (dec_true fact7WNQL5URHHYK) (dec_true Shared00.factDE6JA7AIX6AR) (dec_false Shared00.factTXH3YMRZHAEB) (dec_false Shared00.factADPL6I7WCINL) (dec_false Shared00.factICLIGC5LQPGX) (dec_false Shared00.factP4A6HBVL6G6O) (dec_false Shared00.factZDGYCCWD6BU3) (dec_false Shared00.factB4G73PUDX2LH) (dec_false Shared00.factEBNH2ASGIYBS) (dec_false Shared00.fact4KQSEDRHUJPS) (dec_false Shared00.factDIWJRPFAAAR4) (dec_false Shared00.factJX4DDLKSAYFF) (dec_true factDMLXF6CONM6O) (dec_true Shared00.factO3TKJ2K74H3F) (dec_true Shared00.factREE4VVS2OLAY) (dec_true Shared00.factXOAQ2XWCOESK) (dec_true Shared00.factE4JK3BQNJG6J) (dec_false Shared00.factR4ESMJQPRTFR) (dec_false Shared00.fact6DFV2JL3KYHP) (dec_false Shared00.factFPHMDZZXBO5N) (dec_false factAGIYEXERAQ5K) (dec_false Shared00.factSHBISO7ZBJ6Y) (dec_false factQYRROV6DX4PM) (dec_false Shared00.factAQQAI6NMP4FY) (dec_false Shared00.factTCHMJLVLKVF4) (dec_false Shared00.factNOOXHLR2LZX7) (dec_false Shared00.factMHKIZD7CZ46Q) (dec_false Shared00.factW2F4D4LXGYLF) (dec_false Shared00.factLVL4PKSXRCE7) (dec_false Shared00.factD3JXZ4EAFDOM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (253959 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HilbertCubeWithTail), inferInstance, ⟨Shared00.factTB7WGTIWXYXY, Shared00.fact22JIDME5OUEC⟩, realises20⟩
-- 0000000000000000000100000000000: sum(sum(comb-space, real-power), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(PreconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)), @OrderTopology (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) := ⟨factK4USETWY6OJE, factJK7PDKXEW527, factFZCKT7MKZXEC, fact5CBGOOAMLZ43, factXRWQIBEHSZH7, factA3DQSHCNSPHU, factBXLRM4LNZWV2, factCRII2AKR6EIL, factJRGRKXPC3224, factAZ25OBU3SDMK, fact37RDYS5FA52L, factNKW4TLEQ3YGG, factGL3AAZNCLWHL, fact2TMOEEMHYPV6, fact4AGBMYKISWOG, fact6XXCIKAKLGHY, factMXE4MRE7RSL5, factQGLDW4LNC2AP, factASXHTDPVQGKJ, factISENOZHM2E6B, fact2ZCYE3U3CYMH, factCSGX3RMQM46L, factL74FUSZQYW22, factCMS4IR2I5MYK, factI6O3MFHKKNJZ, factYG66SK3LV6J5, factIBM3OQTTVR47, fact3DAA6BALHFB4, fact2G7RGUHWBJRS, factDDWEBGM66ZCW, factJPTWA7O7J6K3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)) = (fun i ↦ (524288 : Nat).testBit i.val) :=
  Core.mk_realises 524288 (dec_false factK4USETWY6OJE) (dec_false factJK7PDKXEW527) (dec_false factFZCKT7MKZXEC) (dec_false fact5CBGOOAMLZ43) (dec_false factXRWQIBEHSZH7) (dec_false factA3DQSHCNSPHU) (dec_false factBXLRM4LNZWV2) (dec_false factCRII2AKR6EIL) (dec_false factJRGRKXPC3224) (dec_false factAZ25OBU3SDMK) (dec_false fact37RDYS5FA52L) (dec_false factNKW4TLEQ3YGG) (dec_false factGL3AAZNCLWHL) (dec_false fact2TMOEEMHYPV6) (dec_false fact4AGBMYKISWOG) (dec_false fact6XXCIKAKLGHY) (dec_false factMXE4MRE7RSL5) (dec_false factQGLDW4LNC2AP) (dec_false factASXHTDPVQGKJ) (dec_true factISENOZHM2E6B) (dec_false fact2ZCYE3U3CYMH) (dec_false factCSGX3RMQM46L) (dec_false factL74FUSZQYW22) (dec_false factCMS4IR2I5MYK) (dec_false factI6O3MFHKKNJZ) (dec_false factYG66SK3LV6J5) (dec_false factIBM3OQTTVR47) (dec_false fact3DAA6BALHFB4) (dec_false fact2G7RGUHWBJRS) (dec_false factDDWEBGM66ZCW) (dec_false factJPTWA7O7J6K3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524288 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)), inferInstance, ⟨fact2HAUFZS3YAHF, factRDTL3SUMAW2W⟩, realises23⟩
-- 0010000000000001110100000000000: sum(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨factAQUNPXY7BOM2, factKLJ4GDS4AJVC, factE5DO464KXDRB, factNDCI4EGKGPFX, factE2JQ7F7ARIGJ, factL3IXK7HBUKS3, factSUIGFHFWIALL, factZLSPPQNNOBFA, factRUOPNYPSWFMV, fact7TPH6MERYEZC, factLHZH4R3TT3TH, factRYNXPADH3UJR, factQNE3ORBLPBD7, factUIOMS7BK3VJA, factITANO2HJGVWP, factJ2JNF3TQ4ZPU, factVNCGW2MZ5FKC, fact4DLXTOHYCQ6B, fact3Z3PIOVAIHMO, factCWQXB42TSS3B, factG7LLKDVFQADW, fact4Q66KIMW4XH7, factXXIMLMBUU7T6, factCPEHRG4AV5MC, factLXNYIEADMT42, factDTODIY5D4VRJ, factROULNRPAQ2AV, factNC32NBYFM2SL, factUQEV5GZUKFWW, fact2SAGKMN45LDD, factCLWN44DZ742K⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (753668 : Nat).testBit i.val) :=
  Core.mk_realises 753668 (dec_false factAQUNPXY7BOM2) (dec_false factKLJ4GDS4AJVC) (dec_true factE5DO464KXDRB) (dec_false factNDCI4EGKGPFX) (dec_false factE2JQ7F7ARIGJ) (dec_false factL3IXK7HBUKS3) (dec_false factSUIGFHFWIALL) (dec_false factZLSPPQNNOBFA) (dec_false factRUOPNYPSWFMV) (dec_false fact7TPH6MERYEZC) (dec_false factLHZH4R3TT3TH) (dec_false factRYNXPADH3UJR) (dec_false factQNE3ORBLPBD7) (dec_false factUIOMS7BK3VJA) (dec_false factITANO2HJGVWP) (dec_true factJ2JNF3TQ4ZPU) (dec_true factVNCGW2MZ5FKC) (dec_true fact4DLXTOHYCQ6B) (dec_false fact3Z3PIOVAIHMO) (dec_true factCWQXB42TSS3B) (dec_false factG7LLKDVFQADW) (dec_false fact4Q66KIMW4XH7) (dec_false factXXIMLMBUU7T6) (dec_false factCPEHRG4AV5MC) (dec_false factLXNYIEADMT42) (dec_false factDTODIY5D4VRJ) (dec_false factROULNRPAQ2AV) (dec_false factNC32NBYFM2SL) (dec_false factUQEV5GZUKFWW) (dec_false fact2SAGKMN45LDD) (dec_false factCLWN44DZ742K)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753668 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨factABKU5CUUQR4E, factC67ZXT6634DG⟩, realises34⟩
-- 1110000000000100001011110000000: real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (PreconnectedSpace (ℕ → ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → ℝ)) ∧ (LocallyConnectedSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallySeparatedSpace (ℕ → ℝ))) ∧ (¬(ZeroDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℝ))) ∧ (¬(DiscreteTopology (ℕ → ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ))) ∧ (ContractibleSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℝ))) ∧ (¬(CompactSpace (ℕ → ℝ))) ∧ (¬(LocallyCompactSpace (ℕ → ℝ))) ∧ (¬(SigmaCompactSpace (ℕ → ℝ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℝ))) ∧ (¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ))) := ⟨Shared00.factEDKHJA43SFQQ, factP54OUBDB46PL, Shared00.factYSDKNFYBCRD7, factJ4DXLMZMIM23, fact6VWFKVRNEGJ4, Shared00.fact657U7IQ2QLBM, Shared00.factRDKRZTJ2HY2Q, Shared00.factDEIWCVNVSXVX, Shared00.factEE4CLGCIJQKI, Shared00.fact4IGG6PHLSY5T, Shared00.factGETCK3A3F3AO, Shared00.factUQT4WQHMHBF4, Shared00.fact6MOU4W3U26MM, factIIEZGA6OQSDU, fact6I2MRM2JDYZA, Shared00.factQYY5MQUMXHDH, Shared00.factE2P7EWTN2AXP, Shared00.factJRHNZX4R3UDF, Shared00.factSOL37IGTIBFZ, Shared00.factZX7D25WDHOXT, Shared00.factZV3LPOKLV3CB, Shared00.factHHKDU5WUMUAB, Shared00.factN37GVEURTHEC, Shared00.factI32JD5S6NSWH, Shared00.factTQM6XSQ22FTV, fact77OYGJ6H6H5I, Shared00.fact4QP3ZRXUPCXD, Shared00.factD5XVU5EQR2K5, Shared00.fact2KWUSGUXN3ZB, Shared00.factHJOR7KBBGYRF, Shared00.factFZD5FG33RSJP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (ℕ → ℝ) = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  Core.mk_realises 15998983 (dec_true Shared00.factEDKHJA43SFQQ) (dec_true factP54OUBDB46PL) (dec_true Shared00.factYSDKNFYBCRD7) (dec_false factJ4DXLMZMIM23) (dec_false fact6VWFKVRNEGJ4) (dec_false Shared00.fact657U7IQ2QLBM) (dec_false Shared00.factRDKRZTJ2HY2Q) (dec_false Shared00.factDEIWCVNVSXVX) (dec_false Shared00.factEE4CLGCIJQKI) (dec_false Shared00.fact4IGG6PHLSY5T) (dec_false Shared00.factGETCK3A3F3AO) (dec_false Shared00.factUQT4WQHMHBF4) (dec_false Shared00.fact6MOU4W3U26MM) (dec_true factIIEZGA6OQSDU) (dec_false fact6I2MRM2JDYZA) (dec_false Shared00.factQYY5MQUMXHDH) (dec_false Shared00.factE2P7EWTN2AXP) (dec_false Shared00.factJRHNZX4R3UDF) (dec_true Shared00.factSOL37IGTIBFZ) (dec_false Shared00.factZX7D25WDHOXT) (dec_true Shared00.factZV3LPOKLV3CB) (dec_true Shared00.factHHKDU5WUMUAB) (dec_true Shared00.factN37GVEURTHEC) (dec_true Shared00.factI32JD5S6NSWH) (dec_false Shared00.factTQM6XSQ22FTV) (dec_false fact77OYGJ6H6H5I) (dec_false Shared00.fact4QP3ZRXUPCXD) (dec_false Shared00.factD5XVU5EQR2K5) (dec_false Shared00.fact2KWUSGUXN3ZB) (dec_false Shared00.factHJOR7KBBGYRF) (dec_false Shared00.factFZD5FG33RSJP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  ⟨(ℕ → ℝ), inferInstance, ⟨Shared00.fact3J3KNAJMNSYU, Shared00.factGUYY32KZSILW⟩, realises48⟩
-- 0010000000000000110100100000111: sum(plane, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (Bool))) := ⟨factWTMFWIUBLLWI, fact7GSV6VRFFBAO, factMHCEOTUQMJFC, factYJPA6K2Y3TFJ, factIWCYC47YF5ZZ, factJGRWLS4TGO2Y, factSDUVSSJZLDJU, factE5QFJCYGVWE6, fact32VNNRIL5BLL, fact3EC6MWYPRL5J, factVYLADNTFIN6N, factQI27G4JRRSRV, fact6E466JUEI6Q4, factFPOE6SXFWR7M, factBD6ZQI2FBO2W, factS3AAXRUE4HWM, factLU6EME4T42DJ, factKMC6ALUAP3C3, fact3R55N4DMUSVJ, factZKT2PBEGZ2QL, factQEA3ZELA4LLV, factEGPNRD27OAM4, factU24CU6LB3GMG, factF66XE6VXV7RV, factXSPR3PQIODWY, fact3Q4JSP5REFM7, factEOFX35CZWTKV, fact7ICPS3J33QX7, factVJ4BMCD2UI3F, factVEJI2CPQLWMY, fact52QIKWCG4OLK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((ℝ × ℝ) ⊕ (Bool)) = (fun i ↦ (1883963396 : Nat).testBit i.val) :=
  Core.mk_realises 1883963396 (dec_false factWTMFWIUBLLWI) (dec_false fact7GSV6VRFFBAO) (dec_true factMHCEOTUQMJFC) (dec_false factYJPA6K2Y3TFJ) (dec_false factIWCYC47YF5ZZ) (dec_false factJGRWLS4TGO2Y) (dec_false factSDUVSSJZLDJU) (dec_false factE5QFJCYGVWE6) (dec_false fact32VNNRIL5BLL) (dec_false fact3EC6MWYPRL5J) (dec_false factVYLADNTFIN6N) (dec_false factQI27G4JRRSRV) (dec_false fact6E466JUEI6Q4) (dec_false factFPOE6SXFWR7M) (dec_false factBD6ZQI2FBO2W) (dec_false factS3AAXRUE4HWM) (dec_true factLU6EME4T42DJ) (dec_true factKMC6ALUAP3C3) (dec_false fact3R55N4DMUSVJ) (dec_true factZKT2PBEGZ2QL) (dec_false factQEA3ZELA4LLV) (dec_false factEGPNRD27OAM4) (dec_true factU24CU6LB3GMG) (dec_false factF66XE6VXV7RV) (dec_false factXSPR3PQIODWY) (dec_false fact3Q4JSP5REFM7) (dec_false factEOFX35CZWTKV) (dec_false fact7ICPS3J33QX7) (dec_true factVJ4BMCD2UI3F) (dec_true factVEJI2CPQLWMY) (dec_true fact52QIKWCG4OLK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883963396 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Bool)), inferInstance, ⟨factIHOA7REZBXQP, factVU3WQXYNXZ3B⟩, realises91⟩
-- 0010000000000000110011110000111: product(finite-discrete, plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(PreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyConnectedSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(DiscreteTopology ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (ℝ × ℝ)))) ∧ (¬(ContractibleSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (ℝ × ℝ)))) ∧ (¬(CompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (LocallyCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (SigmaCompactSpace ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (ℝ × ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (ℝ × ℝ)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (ℝ × ℝ)), @OrderTopology ((Bool) × (ℝ × ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (ℝ × ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (ℝ × ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (ℝ × ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (ℝ × ℝ))) := ⟨factSEJDR4YBTZ2H, factXX5ZYXX62JO3, fact6AGX6RD26CZ6, factZWA5KB2742PI, fact3CTKCHKYFRKP, fact6K4776EPT3MG, factZZWM3FBO54WF, factFRD4GN4QMYUM, fact7EJ3YEQAKHRG, fact54NGKZYNZGJX, factG37PQKVUQRBZ, factNJVTTG25OBI6, factTXJTPMI6YT6X, factERNPBVQAUR44, factKFBYAJ43SKFQ, factR5GGWXKK4QZX, factRZ3HGZ75PVIE, factHPZDCGTDBWFI, factXNIWVIGBMABP, factH5MTXJP2NGTA, factSQRONEIX6POA, fact7H7INH3KF2TH, factANCW5HTPSFZB, factWCFOHN4X2E52, factUR2MMP7CLUUM, factN7Q4JRHKENMC, factRR3MWL3UH4BB, factJY3VR5SKMETV, factH7R5EXPHV4I6, factVM2OIUZE4M4X, factGW4MYBXH2TNS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((Bool) × (ℝ × ℝ)) = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  Core.mk_realises 1894973444 (dec_false factSEJDR4YBTZ2H) (dec_false factXX5ZYXX62JO3) (dec_true fact6AGX6RD26CZ6) (dec_false factZWA5KB2742PI) (dec_false fact3CTKCHKYFRKP) (dec_false fact6K4776EPT3MG) (dec_false factZZWM3FBO54WF) (dec_false factFRD4GN4QMYUM) (dec_false fact7EJ3YEQAKHRG) (dec_false fact54NGKZYNZGJX) (dec_false factG37PQKVUQRBZ) (dec_false factNJVTTG25OBI6) (dec_false factTXJTPMI6YT6X) (dec_false factERNPBVQAUR44) (dec_false factKFBYAJ43SKFQ) (dec_false factR5GGWXKK4QZX) (dec_true factRZ3HGZ75PVIE) (dec_true factHPZDCGTDBWFI) (dec_false factXNIWVIGBMABP) (dec_false factH5MTXJP2NGTA) (dec_true factSQRONEIX6POA) (dec_true fact7H7INH3KF2TH) (dec_true factANCW5HTPSFZB) (dec_true factWCFOHN4X2E52) (dec_false factUR2MMP7CLUUM) (dec_false factN7Q4JRHKENMC) (dec_false factRR3MWL3UH4BB) (dec_false factJY3VR5SKMETV) (dec_true factH7R5EXPHV4I6) (dec_true factVM2OIUZE4M4X) (dec_true factGW4MYBXH2TNS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894973444 : Nat).testBit i.val) :=
  ⟨((Bool) × (ℝ × ℝ)), inferInstance, ⟨fact4M3BRM77CHC4, factUACJN2SFWYSY⟩, realises96⟩
-- 1110000000000100110011110000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (PreconnectedSpace (ℝ × ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × ℝ)) ∧ (LocallyConnectedSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × ℝ))) ∧ (¬(DiscreteTopology (ℝ × ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ))) ∧ (ContractibleSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × ℝ))) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (SigmaCompactSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ × ℝ))) ∧ (¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ)) := ⟨fact5SBBEL7LJ2EJ, fact2GTVIQTRRUKT, Shared00.factIAOXE2KYRFPE, factGZU5YC2U4VEN, factSVQ6UXFQDCNO, Shared00.factS5H3A2KC76TZ, Shared00.fact4AYG33INMIC2, Shared00.factIVS2CLLDFUUU, Shared00.fact5R7S7KECZ3LL, Shared00.factKLJK774SJHLQ, Shared00.factSBT5IVPZAXPT, Shared00.factNUO6Y3XDNYS6, Shared00.factA3K5OSW2RWBN, fact4EAQ3YEHXGFI, factWLJVUGWI76YG, Shared00.factWNG4EI44ISMV, Shared00.factKNL3O56T6ZYZ, Shared00.factSKR3U6H5BBK7, Shared00.factFVBTIVYZD7ZM, Shared00.factOMSDP3LJ5EOJ, factZBLDXKMQP4LE, fact7AKGGFC4NZEU, Shared00.factJ25ZO2W7KIEC, fact7FGSRUF7I5E2, Shared00.factHHROS524WRDR, fact4TFD7IWHVKN3, Shared00.factINPUGR5WLIDN, Shared00.factXUMWXIA6HX3A, Shared00.fact2GSBKQP3J5KR, Shared00.factAGW3VRVFLDV5, Shared00.factMEM5VEPIEKIF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  Core.mk_realises 1894981639 (dec_true fact5SBBEL7LJ2EJ) (dec_true fact2GTVIQTRRUKT) (dec_true Shared00.factIAOXE2KYRFPE) (dec_false factGZU5YC2U4VEN) (dec_false factSVQ6UXFQDCNO) (dec_false Shared00.factS5H3A2KC76TZ) (dec_false Shared00.fact4AYG33INMIC2) (dec_false Shared00.factIVS2CLLDFUUU) (dec_false Shared00.fact5R7S7KECZ3LL) (dec_false Shared00.factKLJK774SJHLQ) (dec_false Shared00.factSBT5IVPZAXPT) (dec_false Shared00.factNUO6Y3XDNYS6) (dec_false Shared00.factA3K5OSW2RWBN) (dec_true fact4EAQ3YEHXGFI) (dec_false factWLJVUGWI76YG) (dec_false Shared00.factWNG4EI44ISMV) (dec_true Shared00.factKNL3O56T6ZYZ) (dec_true Shared00.factSKR3U6H5BBK7) (dec_false Shared00.factFVBTIVYZD7ZM) (dec_false Shared00.factOMSDP3LJ5EOJ) (dec_true factZBLDXKMQP4LE) (dec_true fact7AKGGFC4NZEU) (dec_true Shared00.factJ25ZO2W7KIEC) (dec_true fact7FGSRUF7I5E2) (dec_false Shared00.factHHROS524WRDR) (dec_false fact4TFD7IWHVKN3) (dec_false Shared00.factINPUGR5WLIDN) (dec_false Shared00.factXUMWXIA6HX3A) (dec_true Shared00.fact2GSBKQP3J5KR) (dec_true Shared00.factAGW3VRVFLDV5) (dec_true Shared00.factMEM5VEPIEKIF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, ⟨Shared00.factY7G3ZQZYBC35, Shared00.factJTETSN2MZ76T⟩, realises97⟩
-- 0000000000001001110100000001111: sum(comb-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) := ⟨factB2HEVGTL7V36, fact5KGK4UOJKY3V, factZRFQIB546PVA, factEUORYKOSMR2A, fact2OFXNOPPD33Q, fact5IMDDYL5D3JL, fact3ZXG4N75NR6U, factAMGR64XMVGWI, factKTUVS4M323PO, factDD4GTQCBGP4X, factJZ5327C7YJO7, fact5LFCAFJHABAV, factFC6PMEEFELFW, factI64LWPPWQEJZ, factZ4YXAY6MKXZB, factPU4PZVXG77VI, factACHQJ66I5FBO, factCXL75ZMNVC3W, factSR4HMEJS7LSY, factOKZUICLII7RK, factN3SFNHMXGZG2, fact355O37MAVPZU, factAQ6ZDZJCEJTL, factOYORDO2CTAH6, factECEZLYUD7PKD, factSUVZOTHN2ELB, factKCP2TYLAB52N, factMV3XNK4J4J4V, factAXCDMEMLGDQZ, fact27GCLY4P23HP, fact4NGFTB4PB5MG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (Bool)) = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  Core.mk_realises 2014023680 (dec_false factB2HEVGTL7V36) (dec_false fact5KGK4UOJKY3V) (dec_false factZRFQIB546PVA) (dec_false factEUORYKOSMR2A) (dec_false fact2OFXNOPPD33Q) (dec_false fact5IMDDYL5D3JL) (dec_false fact3ZXG4N75NR6U) (dec_false factAMGR64XMVGWI) (dec_false factKTUVS4M323PO) (dec_false factDD4GTQCBGP4X) (dec_false factJZ5327C7YJO7) (dec_false fact5LFCAFJHABAV) (dec_true factFC6PMEEFELFW) (dec_false factI64LWPPWQEJZ) (dec_false factZ4YXAY6MKXZB) (dec_true factPU4PZVXG77VI) (dec_true factACHQJ66I5FBO) (dec_true factCXL75ZMNVC3W) (dec_false factSR4HMEJS7LSY) (dec_true factOKZUICLII7RK) (dec_false factN3SFNHMXGZG2) (dec_false fact355O37MAVPZU) (dec_false factAQ6ZDZJCEJTL) (dec_false factOYORDO2CTAH6) (dec_false factECEZLYUD7PKD) (dec_false factSUVZOTHN2ELB) (dec_false factKCP2TYLAB52N) (dec_true factMV3XNK4J4J4V) (dec_true factAXCDMEMLGDQZ) (dec_true fact27GCLY4P23HP) (dec_true fact4NGFTB4PB5MG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (Bool)), inferInstance, ⟨factJ2OM2XZGN2UO, factCCOS2HFXRTIN⟩, realises140⟩
-- 0010011111111001110111110111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (¬(PreconnectedSpace Bool)) ∧ (¬(TopologyByExample.PathPreconnectedSpace Bool)) ∧ (LocallyConnectedSpace Bool) ∧ (¬(TopologyByExample.BiconnectedSpace Bool)) ∧ (¬(TopologyByExample.HasDispersionPoint Bool)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Bool) ∧ (TotallyDisconnectedSpace Bool) ∧ (TotallySeparatedSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (TopologyByExample.ScatteredSpace Bool) ∧ (DiscreteTopology Bool) ∧ (TopologyByExample.PunctiformSpace Bool) ∧ (TopologyByExample.HasCountableDispersionSet Bool) ∧ (¬(ContractibleSpace Bool)) ∧ (¬(TopologyByExample.FixedPointProperty Bool)) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (SigmaCompactSpace Bool) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Bool)) ∧ (TopologyByExample.HasIsolatedPoint Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (¬(TopologyByExample.RigidSpace Bool)) ∧ (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Bool) ∧ (TopologyByExample.DimAtMostOneSpace Bool) ∧ (TopologyByExample.FiniteDimensionalSpace Bool) ∧ (TopologyByExample.CountableDimensionalSpace Bool) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Bool) := ⟨Shared00.factL2AEPAGEGLDJ, Shared00.fact7SIMYLZ75VH3, Shared00.factJIKAH2LTSILV, Shared00.fact7UXGMLMFPG3S, Shared00.factLEUEWRP47GMS, Shared00.factV6SRVIS74AII, Shared00.factZ3ROQCLJ63DT, Shared00.factHLFWBCIC7ETO, Shared00.factI6M7N4X37LMJ, Shared00.factDXS7A3AEBYTZ, Shared00.fact7MBE5QM3AHDX, Shared00.factVEAI6L7Z6URU, Shared00.factHIGK3ZGWBAPV, Shared00.factQVOHYBF2FZE6, Shared00.fact6UGMLAWJWQMX, Shared00.factDQORMFDCDOSA, Shared00.factVMBVCLNHS643, Shared00.fact7IHJAARVWI4J, Shared00.factW2WRIPCSCDLL, Shared00.factODWB56WWDZOA, Shared00.factZ7X4W6W3XNOM, Shared00.factQ4F3KMPHVJKR, Shared00.fact5HGB5JK5XPOU, Shared00.factMCX7EKVT3VTI, Shared00.fact6TTNJ44ZKYAK, factGYGYREBIPDVU, Shared00.factUALHLJXZ5F6V, Shared00.fact5GHANZSUCI62, Shared00.factJWC7VIN4CLB2, Shared00.factXX2IP5AIBPUC, Shared00.factS7ZCFE72PA3K⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (Bool) = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  Core.mk_realises 2130419684 (dec_false Shared00.factL2AEPAGEGLDJ) (dec_false Shared00.fact7SIMYLZ75VH3) (dec_true Shared00.factJIKAH2LTSILV) (dec_false Shared00.fact7UXGMLMFPG3S) (dec_false Shared00.factLEUEWRP47GMS) (dec_true Shared00.factV6SRVIS74AII) (dec_true Shared00.factZ3ROQCLJ63DT) (dec_true Shared00.factHLFWBCIC7ETO) (dec_true Shared00.factI6M7N4X37LMJ) (dec_true Shared00.factDXS7A3AEBYTZ) (dec_true Shared00.fact7MBE5QM3AHDX) (dec_true Shared00.factVEAI6L7Z6URU) (dec_true Shared00.factHIGK3ZGWBAPV) (dec_false Shared00.factQVOHYBF2FZE6) (dec_false Shared00.fact6UGMLAWJWQMX) (dec_true Shared00.factDQORMFDCDOSA) (dec_true Shared00.factVMBVCLNHS643) (dec_true Shared00.fact7IHJAARVWI4J) (dec_false Shared00.factW2WRIPCSCDLL) (dec_true Shared00.factODWB56WWDZOA) (dec_true Shared00.factZ7X4W6W3XNOM) (dec_true Shared00.factQ4F3KMPHVJKR) (dec_true Shared00.fact5HGB5JK5XPOU) (dec_true Shared00.factMCX7EKVT3VTI) (dec_false Shared00.fact6TTNJ44ZKYAK) (dec_true factGYGYREBIPDVU) (dec_true Shared00.factUALHLJXZ5F6V) (dec_true Shared00.fact5GHANZSUCI62) (dec_true Shared00.factJWC7VIN4CLB2) (dec_true Shared00.factXX2IP5AIBPUC) (dec_true Shared00.factS7ZCFE72PA3K)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130419684 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, ⟨Shared00.fact4NCCQX6AJKOT, Shared00.factHBQD4VHIGSBB⟩, realises188⟩
-- 1110000000000111110000000000111: closed-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (PreconnectedSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.PathPreconnectedSpace (unitInterval × unitInterval)) ∧ (LocallyConnectedSpace (unitInterval × unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TotallyDisconnectedSpace (unitInterval × unitInterval))) ∧ (¬(TotallySeparatedSpace (unitInterval × unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval × unitInterval))) ∧ (¬(DiscreteTopology (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (unitInterval × unitInterval))) ∧ (ContractibleSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.FixedPointProperty (unitInterval × unitInterval)) ∧ (CompactSpace (unitInterval × unitInterval)) ∧ (LocallyCompactSpace (unitInterval × unitInterval)) ∧ (SigmaCompactSpace (unitInterval × unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (unitInterval × unitInterval))) ∧ (¬(∃ o : LinearOrder (unitInterval × unitInterval), @OrderTopology (unitInterval × unitInterval) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (unitInterval × unitInterval))) ∧ (TopologyByExample.FiniteDimensionalSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval × unitInterval)) := ⟨fact3YVPOQMD34NH, factXUOWZH4L7JW3, factQMDJGGLMT2E2, factGYI2QDLZKL5N, factDL6EACR4ZEBA, factCGYRHXYFUKE6, factXRANJ6ID5HYO, factCKW27AZ7FNXI, factSLLJYEHJDTKS, factEMGDBFDGUMTT, factCO2QYE46HMX6, fact4RYZMVLWVOEO, factWYBKRYRRRYUR, factR5LMX7V4MLJP, factTA2DNPNQC2N5, factZU6FJVQVEKKR, factOC2HNX7GNE7S, factVSF2V7HLPEDX, factTVA47AEGR4SJ, fact5IDVVW756TQX, factSOHDQYB3XXLW, factUVKATH4N2ZRH, factC2IOTACBUWLT, factTLAWNVK5CBCN, factEXS4WP4LBCNY, factMISR64HYL5R6, factCF3KAI2ZJIBB, factU4TEMGNVICEK, fact2PCUIX7NLP7P, factOF7LTLQQBEPQ, factDWJ6TNNUUHYB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (unitInterval × unitInterval) = (fun i ↦ (1879302151 : Nat).testBit i.val) :=
  Core.mk_realises 1879302151 (dec_true fact3YVPOQMD34NH) (dec_true factXUOWZH4L7JW3) (dec_true factQMDJGGLMT2E2) (dec_false factGYI2QDLZKL5N) (dec_false factDL6EACR4ZEBA) (dec_false factCGYRHXYFUKE6) (dec_false factXRANJ6ID5HYO) (dec_false factCKW27AZ7FNXI) (dec_false factSLLJYEHJDTKS) (dec_false factEMGDBFDGUMTT) (dec_false factCO2QYE46HMX6) (dec_false fact4RYZMVLWVOEO) (dec_false factWYBKRYRRRYUR) (dec_true factR5LMX7V4MLJP) (dec_true factTA2DNPNQC2N5) (dec_true factZU6FJVQVEKKR) (dec_true factOC2HNX7GNE7S) (dec_true factVSF2V7HLPEDX) (dec_false factTVA47AEGR4SJ) (dec_false fact5IDVVW756TQX) (dec_false factSOHDQYB3XXLW) (dec_false factUVKATH4N2ZRH) (dec_false factC2IOTACBUWLT) (dec_false factTLAWNVK5CBCN) (dec_false factEXS4WP4LBCNY) (dec_false factMISR64HYL5R6) (dec_false factCF3KAI2ZJIBB) (dec_false factU4TEMGNVICEK) (dec_true fact2PCUIX7NLP7P) (dec_true factOF7LTLQQBEPQ) (dec_true factDWJ6TNNUUHYB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879302151 : Nat).testBit i.val) :=
  ⟨(unitInterval × unitInterval), inferInstance, ⟨factKKNP5GF7Q5RK, factI2JDCIPAJHUT⟩, realises192⟩
-- 0000000000001000010100000011111: reciprocal-deletion-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness227 : (¬(PreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(DiscreteTopology (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (¬(ContractibleSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(CompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(LocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (SigmaCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.PolishLineGap.Space ⊕ Unit), @OrderTopology (TopologyByExample.PolishLineGap.Space ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit)) := ⟨factEH3HYFWZONUV, factVGLCCYXMOXLO, fact4PO4DTTWJIAX, factC3S5APKJTCUI, factUPHT5JKF5ZAD, factQF45O5F74HTH, fact7PBPRY4AQSTN, factG7TKVLD6MTUE, factLMTE77FM2FRF, factZIYYO6P5L56D, factYINIE4FWQBCF, factLI73UVWBV7TJ, factZFDOHSEVX53C, factJTVQEAULMWDC, factEEDSTL3MZJAX, factVF2CRNKX6WRF, factMM4ATQGCLUGA, factGNGNHUMWOYDB, factU2MV2M2JMYYA, factS4KKHM576J3A, factAEDQGSIU6AI5, factRIWPNUHSY6US, factWOOEUK7SKANC, fact7MBJBINKT26K, factAWPSPH3P35WA, factPONYHYUYZTKF, factKLIEXFTAWQF3, factGZPJVWB62W4D, factZTH5NXRSGFYQ, factKMOVJM2R2ARW, factIEGC7PH2YF57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises227 : Core.studyRow (TopologyByExample.PolishLineGap.Space ⊕ Unit) = (fun i ↦ (2081034240 : Nat).testBit i.val) :=
  Core.mk_realises 2081034240 (dec_false factEH3HYFWZONUV) (dec_false factVGLCCYXMOXLO) (dec_false fact4PO4DTTWJIAX) (dec_false factC3S5APKJTCUI) (dec_false factUPHT5JKF5ZAD) (dec_false factQF45O5F74HTH) (dec_false fact7PBPRY4AQSTN) (dec_false factG7TKVLD6MTUE) (dec_false factLMTE77FM2FRF) (dec_false factZIYYO6P5L56D) (dec_false factYINIE4FWQBCF) (dec_false factLI73UVWBV7TJ) (dec_true factZFDOHSEVX53C) (dec_false factJTVQEAULMWDC) (dec_false factEEDSTL3MZJAX) (dec_false factVF2CRNKX6WRF) (dec_false factMM4ATQGCLUGA) (dec_true factGNGNHUMWOYDB) (dec_false factU2MV2M2JMYYA) (dec_true factS4KKHM576J3A) (dec_false factAEDQGSIU6AI5) (dec_false factRIWPNUHSY6US) (dec_false factWOOEUK7SKANC) (dec_false fact7MBJBINKT26K) (dec_false factAWPSPH3P35WA) (dec_false factPONYHYUYZTKF) (dec_true factKLIEXFTAWQF3) (dec_true factGZPJVWB62W4D) (dec_true factZTH5NXRSGFYQ) (dec_true factKMOVJM2R2ARW) (dec_true factIEGC7PH2YF57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow227 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2081034240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolishLineGap.Space ⊕ Unit), inferInstance, ⟨factMXAUNEHG3VVB, factUIPHPO2HNXKW⟩, realises227⟩
-- 0000000000001000000100000011111: interlaced-intervals-plus-baire-and-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness229 : (¬(PreconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(DiscreteTopology ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (¬(ContractibleSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(CompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit), @OrderTopology ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) := ⟨fact3K6QUNOK4FYC, factXIYZRFUI2AWP, factVHUT7DXC4TQU, factTVNOOJ2H3JVP, factKNJKQTVZOTBB, factYASSRMGJTNO6, fact3AFTGFMFLJBL, factMWI54CNIOV3H, factZRLKKNUKYXIQ, factTQSWYM4YOYPA, fact5CKX5QCG55H2, factC4IC6LN3I7V6, fact2HPTHPVCR7ON, factWAFIZUYWCOQT, factH4MXSJWHXZWI, factXZLGJSKYYWCO, factD2DESRNE7WFN, factXW2Q4373UXVQ, fact2SF4BIH7EOYF, factCLFTKSC3LYCA, factDIPLD2VFFZWF, factTKVQM7ZJRNP5, factYONYQS2UQYJ4, factXHV7K2WN6K4R, fact4XMO4C6TDWSC, factSUBWF46PM7JH, factOK3MJJ36DK35, factEGJGPC6PCG3A, factHZLDQOPX6TND, factBPVOAK3CHY7Y, factC3OHTINPLRLF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises229 : Core.studyRow ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) = (fun i ↦ (2080903168 : Nat).testBit i.val) :=
  Core.mk_realises 2080903168 (dec_false fact3K6QUNOK4FYC) (dec_false factXIYZRFUI2AWP) (dec_false factVHUT7DXC4TQU) (dec_false factTVNOOJ2H3JVP) (dec_false factKNJKQTVZOTBB) (dec_false factYASSRMGJTNO6) (dec_false fact3AFTGFMFLJBL) (dec_false factMWI54CNIOV3H) (dec_false factZRLKKNUKYXIQ) (dec_false factTQSWYM4YOYPA) (dec_false fact5CKX5QCG55H2) (dec_false factC4IC6LN3I7V6) (dec_true fact2HPTHPVCR7ON) (dec_false factWAFIZUYWCOQT) (dec_false factH4MXSJWHXZWI) (dec_false factXZLGJSKYYWCO) (dec_false factD2DESRNE7WFN) (dec_false factXW2Q4373UXVQ) (dec_false fact2SF4BIH7EOYF) (dec_true factCLFTKSC3LYCA) (dec_false factDIPLD2VFFZWF) (dec_false factTKVQM7ZJRNP5) (dec_false factYONYQS2UQYJ4) (dec_false factXHV7K2WN6K4R) (dec_false fact4XMO4C6TDWSC) (dec_false factSUBWF46PM7JH) (dec_true factOK3MJJ36DK35) (dec_true factEGJGPC6PCG3A) (dec_true factHZLDQOPX6TND) (dec_true factBPVOAK3CHY7Y) (dec_true factC3OHTINPLRLF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080903168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit), inferInstance, ⟨factLA7XVZPYOWAU, factFZDVFPQDSSKB⟩, realises229⟩
-- 1000000000000000001011010000000: product(dyadic-solenoid, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (PreconnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)), @OrderTopology ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) := ⟨factXILJ2AUG2O4A, factJ2JISOAGQBIO, factA35CUAS5BJ5B, factJNQKQFFY6AMX, factNYPH2TAWBAIY, factTUZMNRUSQP5A, factHIMPC7SCFOR3, factIOCQ42ZZFOUE, factJCMOTUSTY5CB, fact6FMTE47TTC6Y, factECBE33UEX7Y5, factCFQFWYM64D2A, factEQPLLW6E7GYS, factG63EZB6YXGST, factBGJXP3YKITFW, fact3VNRRK6E454K, factVDJRVGHB6ERQ, factSPKAKDE6JGJ5, factUD7H7INCZ4UM, factRLLBYWIHLOKT, factFNJ7FOA5OTDF, factQCW5UTDEU34Z, factOU2G76EGQZMF, factVSRIB2ZB64DP, factQOWOKAMC4U5Y, factKPSKVDV77YJW, factNWNKGVAA5WDP, factN62RX7F5KIGI, factTG7MJ2R6BT4M, factHWWUVYEWHQP6, factBR3IHHLOEV4S⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)) = (fun i ↦ (11796481 : Nat).testBit i.val) :=
  Core.mk_realises 11796481 (dec_true factXILJ2AUG2O4A) (dec_false factJ2JISOAGQBIO) (dec_false factA35CUAS5BJ5B) (dec_false factJNQKQFFY6AMX) (dec_false factNYPH2TAWBAIY) (dec_false factTUZMNRUSQP5A) (dec_false factHIMPC7SCFOR3) (dec_false factIOCQ42ZZFOUE) (dec_false factJCMOTUSTY5CB) (dec_false fact6FMTE47TTC6Y) (dec_false factECBE33UEX7Y5) (dec_false factCFQFWYM64D2A) (dec_false factEQPLLW6E7GYS) (dec_false factG63EZB6YXGST) (dec_false factBGJXP3YKITFW) (dec_false fact3VNRRK6E454K) (dec_false factVDJRVGHB6ERQ) (dec_false factSPKAKDE6JGJ5) (dec_true factUD7H7INCZ4UM) (dec_false factRLLBYWIHLOKT) (dec_true factFNJ7FOA5OTDF) (dec_true factQCW5UTDEU34Z) (dec_false factOU2G76EGQZMF) (dec_true factVSRIB2ZB64DP) (dec_false factQOWOKAMC4U5Y) (dec_false factKPSKVDV77YJW) (dec_false factNWNKGVAA5WDP) (dec_false factN62RX7F5KIGI) (dec_false factTG7MJ2R6BT4M) (dec_false factHWWUVYEWHQP6) (dec_false factBR3IHHLOEV4S)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11796481 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)), inferInstance, ⟨factLDSXVGI34VDI, fact3DENCXMREEDX⟩, realises261⟩
-- 1110000000001111110000000001111: wazewski-universal-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (PreconnectedSpace TopologyByExample.UniversalDendriteConstruction.Space) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.UniversalDendriteConstruction.Space) ∧ (LocallyConnectedSpace TopologyByExample.UniversalDendriteConstruction.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(DiscreteTopology TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.UniversalDendriteConstruction.Space) ∧ (ContractibleSpace TopologyByExample.UniversalDendriteConstruction.Space) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.UniversalDendriteConstruction.Space) ∧ (CompactSpace TopologyByExample.UniversalDendriteConstruction.Space) ∧ (LocallyCompactSpace TopologyByExample.UniversalDendriteConstruction.Space) ∧ (SigmaCompactSpace TopologyByExample.UniversalDendriteConstruction.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.UniversalDendriteConstruction.Space, @OrderTopology TopologyByExample.UniversalDendriteConstruction.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.UniversalDendriteConstruction.Space)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.UniversalDendriteConstruction.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.UniversalDendriteConstruction.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.UniversalDendriteConstruction.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.UniversalDendriteConstruction.Space) := ⟨fact7BDX725BD57H, factFWUYSD2PY57X, fact2IAMQ2KPA22P, factC7NBYQNT5KRH, factKV4YUROC6QT6, factBYFB5WM4Z4ID, factCBPOMMQ4UMBJ, factVBDA4SX7TKBY, fact4PJWO6BCSJ2N, factL2YNFDIXKMVD, factGV5PURZQFMUR, factRN2PJVE4JBZN, factU2TM2JY3VHE6, factRUF364WTTJ3P, fact4M43B2AFMKIA, factKND7CVU3Q3ZF, factPIZCQTH4KEW6, factZJ4JKYBE6OIU, fact4EM77ILNG7FH, factPMUER4VIVBQH, factIEA2KF7M4R47, factOYXAUKEUPXPF, factUSJHE2522GUP, factNIN5HLGOORCJ, factXI3SNITHP6UI, factOKXS2FZMJDSH, factHAUJ2SNOWO5H, factVEFXPYERL6FO, factDEZPM666MQIQ, fact3IMVHIZD4VJ3, fact3XHOYHCRSOCR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow (TopologyByExample.UniversalDendriteConstruction.Space) = (fun i ↦ (2013523975 : Nat).testBit i.val) :=
  Core.mk_realises 2013523975 (dec_true fact7BDX725BD57H) (dec_true factFWUYSD2PY57X) (dec_true fact2IAMQ2KPA22P) (dec_false factC7NBYQNT5KRH) (dec_false factKV4YUROC6QT6) (dec_false factBYFB5WM4Z4ID) (dec_false factCBPOMMQ4UMBJ) (dec_false factVBDA4SX7TKBY) (dec_false fact4PJWO6BCSJ2N) (dec_false factL2YNFDIXKMVD) (dec_false factGV5PURZQFMUR) (dec_false factRN2PJVE4JBZN) (dec_true factU2TM2JY3VHE6) (dec_true factRUF364WTTJ3P) (dec_true fact4M43B2AFMKIA) (dec_true factKND7CVU3Q3ZF) (dec_true factPIZCQTH4KEW6) (dec_true factZJ4JKYBE6OIU) (dec_false fact4EM77ILNG7FH) (dec_false factPMUER4VIVBQH) (dec_false factIEA2KF7M4R47) (dec_false factOYXAUKEUPXPF) (dec_false factUSJHE2522GUP) (dec_false factNIN5HLGOORCJ) (dec_false factXI3SNITHP6UI) (dec_false factOKXS2FZMJDSH) (dec_false factHAUJ2SNOWO5H) (dec_true factVEFXPYERL6FO) (dec_true factDEZPM666MQIQ) (dec_true fact3IMVHIZD4VJ3) (dec_true fact3XHOYHCRSOCR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013523975 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniversalDendriteConstruction.Space), inferInstance, ⟨factN75ITJNJBL6F, factCV4SNNDDUKX2⟩, realises263⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
