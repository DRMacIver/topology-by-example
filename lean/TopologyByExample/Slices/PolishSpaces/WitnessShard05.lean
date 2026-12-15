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
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FiniteRSW
public import TopologyByExample.Spaces.FiniteRSWProfile
public import TopologyByExample.Spaces.FiniteRSWSum
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
import TopologyByExample.Spaces.HighDimDispersionPartition
public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesPseudoArc
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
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
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev sp6I5DERYAMZSB := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))
private noncomputable abbrev spV4MFXS3R3K3N := (TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))
private noncomputable abbrev spZLIJ453VH3QD := (ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)
private noncomputable abbrev spO2OETKLS5CGW := (TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)
private noncomputable abbrev spNTNKUNM5ZD6Z := (ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)
private noncomputable abbrev spYEKAXAXDCEBP := (Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)
private noncomputable abbrev spLNXNAMC7RJAF := (ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)
private noncomputable abbrev spOCFM7ZLSLQZG := (ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev sp3PU6VDR5RT57 := (ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)
private noncomputable abbrev spG5C2YXL2MIAL := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)
private noncomputable abbrev spIMBBHTWK7KJV := (ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev spRWNQN6RY2ORD := (TopologyByExample.CompactCubes) ⊕ (Bool)
private noncomputable abbrev spNSPOWFS5YNQQ := ((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev spMDRDJZVM3IHU := ((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)
private noncomputable abbrev spCS5WL4KKY5SE := ((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionOGHLBUZQ2OKC : Nonempty TopologyByExample.CompleteErdosInfinity := by
  have h3 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  exact h3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2V3MAKSIJR6X : Nonempty (ℕ → ℕ) := by
  have h6 : Nonempty (ℕ → ℕ) := inferInstance
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQCNIAT7XBREJ : Nonempty TopologyByExample.RSWSpace := by
  have h8 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWP6E54LQFLPO : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := by
  have h7 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  let : Nonempty (ℕ → ℕ) := h7
  have h9 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  let : Nonempty TopologyByExample.RSWSpace := h9
  have h5 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  exact h5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL33SWMCO7FA7 : Nonempty (spV4MFXS3R3K3N) := by
  have h4 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h4
  have h10 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h10
  have h2 : Nonempty (spV4MFXS3R3K3N) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h13 : Nonempty (ℕ → Bool) := inferInstance
  exact h13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6N73FQNFPSGA : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := by
  have h14 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h14
  have h12 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  exact h12
private theorem factE6MM4YU7P334 : ¬(PreconnectedSpace (sp6I5DERYAMZSB)) :=
  have _h11 : Nonempty (spV4MFXS3R3K3N) := conditionL33SWMCO7FA7
  have _h15 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition6N73FQNFPSGA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factS6XNSYGFK2UA : ¬(TopologyByExample.PathPreconnectedSpace (sp6I5DERYAMZSB)) :=
  have _h18 : Nonempty (spV4MFXS3R3K3N) := conditionL33SWMCO7FA7
  have _h19 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition6N73FQNFPSGA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factJRQKPHSHRZ2X : ¬(LocallyConnectedSpace (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factI6OTUWEBZ3RD («conditional_rule.sum-locally-connected» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factGZLHVS7FOTVM : ¬(TopologyByExample.BiconnectedSpace (sp6I5DERYAMZSB)) :=
  propLogicHSOW4744KAQM _ _ factE6MM4YU7P334 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6I5DERYAMZSB)))
private theorem factYL5XKYWKEEQ4 : ¬(TopologyByExample.HasCountableDispersionSet (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEDDTSW3ZLKEU («conditional_rule.sum-has-countable-dispersion-set» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factVVHPRDJX5YBG : ¬(TopologyByExample.HasDispersionPoint (sp6I5DERYAMZSB)) :=
  propLogicBTI3WTX5LYSO _ _ factYL5XKYWKEEQ4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6I5DERYAMZSB)))
private theorem factQTAAXH45RBMA : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
private theorem factDDE5UJMVKVFT : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJENTAEOU43NR factQTAAXH45RBMA («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7NZCU6K4X7ZD : TopologyByExample.TotallyPathDisconnectedSpace (sp6I5DERYAMZSB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFSY2CLDEER5N factDDE5UJMVKVFT («conditional_rule.sum-totally-path-disconnected» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factKESNUNDESSI3 : ¬(TotallyDisconnectedSpace (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factOOSHSOGAQGEG («conditional_rule.sum-totally-disconnected» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factDUOHOQUY5IOC : ¬(TotallySeparatedSpace (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact3A4H3KY5W7ZM («conditional_rule.sum-totally-separated» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factQ6ONGP32UYHU : ¬(ZeroDimensionalSpace (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKCWPL3PBPG5M («conditional_rule.sum-zero-dimensional» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factTCVJQLMPGPPB : ¬(TopologyByExample.ScatteredSpace (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRAFOLB6VH4WH («conditional_rule.sum-scattered» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factWNNDPBS22457 : ¬(DiscreteTopology (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factV4WLIT4Y7SST («conditional_rule.sum-discrete» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factPI2Q42V52REO : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
private theorem factWYU3IXPJXOVW : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
private theorem factF43IHOCOTB66 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factWYU3IXPJXOVW (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact4KGSJ6XRSRSS : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factPI2Q42V52REO factF43IHOCOTB66 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factT5VC3LL7YLJ7 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogicEORSNBC7IGRK _ _ _ fact4KGSJ6XRSRSS («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factXVVQNXBHTVCD : ¬(TopologyByExample.PunctiformSpace (sp6I5DERYAMZSB)) :=
  propLogicFV2LFWBCLOWO _ _ _ factT5VC3LL7YLJ7 («conditional_rule.sum-punctiform» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factZ4EII7CDHRX2 : ¬(ContractibleSpace (sp6I5DERYAMZSB)) :=
  propLogicHSOW4744KAQM _ _ factS6XNSYGFK2UA (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6I5DERYAMZSB)))
private theorem factADK75CHWO7GG : ¬(TopologyByExample.FixedPointProperty (sp6I5DERYAMZSB)) :=
  propLogicBTI3WTX5LYSO _ _ factE6MM4YU7P334 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6I5DERYAMZSB)))
private theorem factFT3XYP2Y7BCJ : ¬(CompactSpace (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAAXOKE3GGIHM («conditional_rule.sum-compact» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factRUJXIJ2OZYVI : ¬(LocallyCompactSpace (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factE7QHGLQ6EYLI («conditional_rule.sum-locally-compact» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factXE7WYSAIOOKN : ¬(SigmaCompactSpace (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGPTJ53GEFDM7 («conditional_rule.sum-sigma-compact» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factS3ZIJXZPGTOA : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7P7OJEXZLJH4 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6I5DERYAMZSB)) :=
  propLogicFV2LFWBCLOWO _ _ _ factS3ZIJXZPGTOA («conditional_rule.sum-nowhere-locally-compact» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factJIVPLNBNMPM2 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
private theorem factB5MH4FFS4CP4 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
private theorem factJYLW2YF76HQW : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factB5MH4FFS4CP4 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factW5VMAJSPKKDB : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factJIVPLNBNMPM2 factJYLW2YF76HQW (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5VCSJTI4YIGZ : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.fact3U4CR55TYHCD factW5VMAJSPKKDB («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factF3YLVXDGUDFW : ¬(TopologyByExample.HasIsolatedPoint (sp6I5DERYAMZSB)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factOJQPSDCIGBVK fact5VCSJTI4YIGZ («conditional_rule.sum-has-isolated-point-clauses» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factTVNPMGDMDN6V : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
private theorem factW4DFJAFFH6QC : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factTVNPMGDMDN6V (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factTFTEAY4XJBH7 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factPI2Q42V52REO (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factWKQE63PPPEZY : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factW4DFJAFFH6QC factTFTEAY4XJBH7 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factBVNOCQV66DIX : LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTTOL2UZI6OBG factWKQE63PPPEZY («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factB5YT2PA7JAPK : ¬(TopologyByExample.HomogeneousSpace (sp6I5DERYAMZSB)) :=
  have _h82 : Nonempty (spV4MFXS3R3K3N) := conditionL33SWMCO7FA7
  have _h83 : Nonempty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) := condition6N73FQNFPSGA
  propLogicC262M67YKTE6 _ _ _ _ _ Shared00.factE7QHGLQ6EYLI factBVNOCQV66DIX («conditional_rule.sum-mismatch-not-homogeneous» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factTQRDKMABGLNX : ¬(TopologyByExample.BihomogeneousSpace (sp6I5DERYAMZSB)) :=
  propLogicHSOW4744KAQM _ _ factB5YT2PA7JAPK (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6I5DERYAMZSB)))
private theorem fact2MRZEV6WOUVR : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
private theorem factJCCGHPON2GYX : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ fact2MRZEV6WOUVR (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factDFHZAG4ZDOK5 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factK6ZP6FDQYJS2 factJCCGHPON2GYX («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact42JPKT6D324E : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6I5DERYAMZSB)) :=
  propLogicAJ2XE6HFWKKX _ _ _ _ _ _ _ _ _ _ Shared00.fact2D4FSQLXO667 factDFHZAG4ZDOK5 Shared00.factZNGKZPI3BCHQ factBVNOCQV66DIX Shared00.factLRLFGTJ7NSVU («conditional_rule.sum-nlc-lc-symmetry» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factNVT2LASGNHU5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6I5DERYAMZSB)) :=
  propLogicHSOW4744KAQM _ _ factTQRDKMABGLNX (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6I5DERYAMZSB)))
private theorem factWPRREGFLSYFA : ¬(TopologyByExample.RigidSpace (sp6I5DERYAMZSB)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factTME6XXAKF3WC («conditional_rule.sum-not-rigid-clauses» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factR4KLJJKWVITW : SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factBT7MKTLRPNFQ fact2MRZEV6WOUVR («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factQH66VFHJXE7V : SecondCountableTopology (sp6I5DERYAMZSB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factK4TWEV5PQQ5Q factR4KLJJKWVITW («conditional_rule.sum-second-countable» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factC5FYL7YMLFLV : ¬(TopologyByExample.EmbeddableInRealLine (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIYVGGTTHT34O («conditional_rule.sum-embeddable-in-real-line» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBRMTRYBUM5UR : ¬(∃ o : LinearOrder (sp6I5DERYAMZSB), @OrderTopology (sp6I5DERYAMZSB) _ o.toPreorder) := by
  have h104 : (SecondCountableTopology (sp6I5DERYAMZSB)) → (∃ o : LinearOrder (sp6I5DERYAMZSB), @OrderTopology (sp6I5DERYAMZSB) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6I5DERYAMZSB)) := by
    clear * -
    let X : Type _ := sp6I5DERYAMZSB
    intro h1 h2
    let : SecondCountableTopology (sp6I5DERYAMZSB) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6I5DERYAMZSB))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6I5DERYAMZSB))
  have h97 : ¬(∃ o : LinearOrder (sp6I5DERYAMZSB), @OrderTopology (sp6I5DERYAMZSB) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (sp6I5DERYAMZSB)) (∃ o : LinearOrder (sp6I5DERYAMZSB), @OrderTopology (sp6I5DERYAMZSB) _ o.toPreorder) (SecondCountableTopology (sp6I5DERYAMZSB)) factQH66VFHJXE7V factC5FYL7YMLFLV h104
  exact h97
private theorem factUOB6HGPMUF3U : ¬(TopologyByExample.DimAtMostOneSpace (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact2WVLIMP3LBLO («conditional_rule.sum-dim-at-most-one» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factNDGKGC7WYQIA : ¬(TopologyByExample.FiniteDimensionalSpace (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factC2RMEA63NLCB («conditional_rule.sum-finite-dimensional» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factHMYDBJ5D6I2M : ¬(TopologyByExample.CountableDimensionalSpace (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factI4C2XO7I2YG3 («conditional_rule.sum-countable-dimensional» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact3MPZRXB52ONB : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6I5DERYAMZSB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact27OHZLBMM5D6 («conditional_rule.sum-weakly-infinite-dimensional» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact5GTO63DFULGW : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factTVNPMGDMDN6V factTFTEAY4XJBH7 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factBAZVLNZB3ERV : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factF3TXXHE7LFMZ fact5GTO63DFULGW («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factUJNZ3EIGYXFO : TopologicalSpace.IsCompletelyMetrizableSpace (sp6I5DERYAMZSB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factHAUJ7GCNMU5Q factBAZVLNZB3ERV («conditional_rule.sum-completely-metrizable» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factUU5RJFAJJEUS : TopologicalSpace.SeparableSpace (sp6I5DERYAMZSB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2D4FSQLXO667 factDFHZAG4ZDOK5 («conditional_rule.sum-separable» (X := (spV4MFXS3R3K3N)) (Y := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
private theorem factCSCEZPFMP6G3 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factXTPYIX4NOJ7A («conditional_rule.countable-power-connected» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMQBCPGBLNGCM : Nonempty TopologyByExample.HilbertCubeWithTail := by
  have h125 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  exact h125
private theorem factBSYRWALDLUTM : ¬(PreconnectedSpace (spIMBBHTWK7KJV)) :=
  have _h124 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h126 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6LDRQV7FJAA5 _ _ _ factCSCEZPFMP6G3 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factOTZK2M43WBOQ : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact6HBVRYYHNB2Q («conditional_rule.countable-power-path-connected» (X := (ℕ)))
private theorem factRPD3DVMB7T3U : ¬(TopologyByExample.PathPreconnectedSpace (spIMBBHTWK7KJV)) :=
  have _h131 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h132 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6LDRQV7FJAA5 _ _ _ factOTZK2M43WBOQ («conditional_rule.product-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact2RW4WLSQ42X2 : ¬(LocallyConnectedSpace (spIMBBHTWK7KJV)) :=
  have _h135 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h136 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVKESGRVJNIVL («conditional_rule.product-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factZ3XXR5DHP7OX : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ)) :=
  propLogicQVVFWS6YJUX6 _ _ Shared00.fact5LENA632WBRE («conditional_rule.countable-power-biconnected» (X := (ℕ)))
private theorem factBXYA5DHEZPJB : ¬(TopologyByExample.BiconnectedSpace (spIMBBHTWK7KJV)) :=
  have _h141 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h142 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicAQEP42RROULG _ _ _ factZ3XXR5DHP7OX («conditional_rule.product-biconnected-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factGLFXXHNCGOFN : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ)) :=
  propLogicIBBLHP4BUOTA _ _ _ Shared00.factVPPZLQ4ICURE («conditional_rule.countable-power-has-dispersion-point» (X := (ℕ)))
private theorem factSOWISM6RYZ5P : ¬(TopologyByExample.HasDispersionPoint (spIMBBHTWK7KJV)) :=
  propLogicAQEP42RROULG _ _ _ factGLFXXHNCGOFN («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factGEDPL37K2YFK : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spIMBBHTWK7KJV)) :=
  have _h149 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h150 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicEORSNBC7IGRK _ _ _ Shared00.factICLIGC5LQPGX («conditional_rule.product-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factXY7EEFVB2OVS : ¬(TotallyDisconnectedSpace (spIMBBHTWK7KJV)) :=
  have _h153 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h154 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicEORSNBC7IGRK _ _ _ Shared00.factP4A6HBVL6G6O («conditional_rule.product-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factM4EXRIAEO6A5 : ¬(TotallySeparatedSpace (spIMBBHTWK7KJV)) :=
  have _h157 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h158 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZDGYCCWD6BU3 («conditional_rule.product-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factW4ARPJCQ7RAS : ¬(ZeroDimensionalSpace (spIMBBHTWK7KJV)) :=
  have _h161 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h162 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicEORSNBC7IGRK _ _ _ Shared00.factB4G73PUDX2LH («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factLEL2HYBV5KR2 : ¬(TopologyByExample.ScatteredSpace (spIMBBHTWK7KJV)) :=
  have _h165 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h166 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2ONFMS7XFVY7 («conditional_rule.product-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factSZF3GGFCRIKU : ¬(DiscreteTopology (spIMBBHTWK7KJV)) :=
  have _h169 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicFMFBO3QBI4TO _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factKHKSVQP6EGLU : ¬(TopologyByExample.PunctiformSpace (spIMBBHTWK7KJV)) :=
  have _h172 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h173 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factDIWJRPFAAAR4 («conditional_rule.product-punctiform-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factPJDFFQCFCWDS : ¬(TopologyByExample.HasCountableDispersionSet (spIMBBHTWK7KJV)) :=
  have _h176 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h177 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factJX4DDLKSAYFF («conditional_rule.product-has-countable-dispersion-set-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factDUINIUEK3D2S : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact4LFCQEDUHDVY («conditional_rule.countable-power-contractible» (X := (ℕ)))
private theorem factKFPAWDFAWBND : ¬(ContractibleSpace (spIMBBHTWK7KJV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factDUINIUEK3D2S («conditional_rule.product-contractible» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factOSOOI27CLHLC : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogicOBGIRBWUFJA7 _ _ _ _ Shared00.fact5MDG3442QGXJ («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem factWFVGOANUL77G : ¬(TopologyByExample.FixedPointProperty (spIMBBHTWK7KJV)) :=
  propLogicAQEP42RROULG _ _ _ factOSOOI27CLHLC («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factSH7QA6YBBSTM : ¬(CompactSpace (spIMBBHTWK7KJV)) :=
  have _h188 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h189 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factNHW2KXBKB3YD : ¬(LocallyCompactSpace (spIMBBHTWK7KJV)) :=
  have _h192 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h193 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicAQEP42RROULG _ _ _ Shared00.factHT7FBYJWUBAC («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factG7TSWW5W2LZJ : ¬(SigmaCompactSpace (spIMBBHTWK7KJV)) :=
  have _h196 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h197 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBM7UF4J5AFFP («conditional_rule.product-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact4RUALINDNWPJ : TopologyByExample.NowhereLocallyCompactSpace (spIMBBHTWK7KJV) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.factGDJQ7ZHE2WSR («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factB76ZSVPUK5NG : ¬(TopologyByExample.HasIsolatedPoint (spIMBBHTWK7KJV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factA4WH2RFKMWJX («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factLT5RZFXMISDD : ¬(TopologyByExample.HomogeneousSpace (spIMBBHTWK7KJV)) :=
  have _h204 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h205 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicS3VQRUU4ERYS _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factV7XBV4C2KWCK Shared00.factTTXXUZPMBHN6 Shared00.factFPHMDZZXBO5N («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact3G32PRXSFYVC : ¬(TopologyByExample.BihomogeneousSpace (spIMBBHTWK7KJV)) :=
  propLogicHSOW4744KAQM _ _ factLT5RZFXMISDD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spIMBBHTWK7KJV)))
private theorem fact4JDLK2JI5THY : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spIMBBHTWK7KJV)) :=
  have _h210 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h211 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicKNIQEDNPRVKS _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factV7XBV4C2KWCK Shared00.factS3AVZIU5ZFIB Shared00.factTTXXUZPMBHN6 Shared00.factTJ7Y25BDNX7O Shared00.factFPHMDZZXBO5N («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factRZTM6KWW6IGI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spIMBBHTWK7KJV)) :=
  propLogicHSOW4744KAQM _ _ fact3G32PRXSFYVC (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spIMBBHTWK7KJV)))
private theorem fact44I2NDERUSPJ : ¬(TopologyByExample.RigidSpace (spIMBBHTWK7KJV)) :=
  have _h216 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h217 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicAQEP42RROULG _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.product-rigid-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factBEHYI47LDIBX : ¬(∃ o : LinearOrder (spIMBBHTWK7KJV), @OrderTopology (spIMBBHTWK7KJV) _ o.toPreorder) :=
  have _h220 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h221 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicR6F25WCI4NXW _ _ _ _ _ Shared00.factREE4VVS2OLAY Shared00.factTCHMJLVLKVF4 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factJMXRHTU6NSRM : ¬(TopologyByExample.EmbeddableInRealLine (spIMBBHTWK7KJV)) :=
  have _h224 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h225 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factNOOXHLR2LZX7 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factCDU3FIVQO7F3 : ¬(TopologyByExample.DimAtMostOneSpace (spIMBBHTWK7KJV)) :=
  have _h228 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h229 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factMHKIZD7CZ46Q («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factN5B7CJQQ6HC2 : ¬(TopologyByExample.FiniteDimensionalSpace (spIMBBHTWK7KJV)) :=
  have _h232 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h233 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factW2F4D4LXGYLF («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factDV7FMGJL6CPV : ¬(TopologyByExample.CountableDimensionalSpace (spIMBBHTWK7KJV)) :=
  have _h236 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h237 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factLVL4PKSXRCE7 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factQ47I2RVLYEJD : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spIMBBHTWK7KJV)) :=
  have _h240 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h241 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factD3JXZ4EAFDOM («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factQ5ATL256ZY6S : TopologicalSpace.IsCompletelyMetrizableSpace (spIMBBHTWK7KJV) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factBBYOC3E5WOK3 Shared00.factTB7WGTIWXYXY (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factXDYABY5XLCTC : TopologicalSpace.SeparableSpace (spIMBBHTWK7KJV) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factS3AVZIU5ZFIB Shared00.fact22JIDME5OUEC (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factCL5HDBTK6INN : ¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h249 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h250 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogic6LDRQV7FJAA5 _ _ _ factCSCEZPFMP6G3 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem factZV3YCO6YGPHZ : ¬(PreconnectedSpace (spV4MFXS3R3K3N)) :=
  have _h252 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h253 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogicEORSNBC7IGRK _ _ _ factCL5HDBTK6INN («conditional_rule.product-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem factICRHBLX535OE : ¬(TopologyByExample.PathPreconnectedSpace (spV4MFXS3R3K3N)) :=
  have _h256 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h257 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factH22NC655MSIN («conditional_rule.product-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem factBIJYV7GOQYGT : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h261 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h262 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicAQEP42RROULG _ _ _ factZ3XXR5DHP7OX («conditional_rule.product-biconnected-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem factCQ4D5VG2HOMM : ¬(TopologyByExample.BiconnectedSpace (spV4MFXS3R3K3N)) :=
  have _h264 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h265 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogicYVBQRYXDBRBZ _ _ _ factBIJYV7GOQYGT («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem factTXSN2KTR2WMG : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogicAQEP42RROULG _ _ _ factGLFXXHNCGOFN («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem factAAIBTUA4U46D : ¬(TopologyByExample.HasDispersionPoint (spV4MFXS3R3K3N)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factTXSN2KTR2WMG («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem factKGFZKFI3YHFB : ¬(ContractibleSpace (spV4MFXS3R3K3N)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQSLVELL2HBNN («conditional_rule.product-contractible» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem factXAPHUJIEA3LK : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogicAQEP42RROULG _ _ _ factOSOOI27CLHLC («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
private theorem factURH2LQDWMMR6 : ¬(TopologyByExample.FixedPointProperty (spV4MFXS3R3K3N)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factXAPHUJIEA3LK («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem fact7QN3QXCANBXZ : ¬(TopologyByExample.HomogeneousSpace (spV4MFXS3R3K3N)) :=
  have _h278 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  have _h279 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  propLogic2GX5JUZRBCA2 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factCBK2L5ZTFLMD Shared00.factN7K4TBHCYFCB Shared00.factMQECID3XIVV4 («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CompleteErdosInfinity)) (Y := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
private theorem factTNKW22DGNN7Q : ¬(TopologyByExample.BihomogeneousSpace (spV4MFXS3R3K3N)) :=
  propLogicHSOW4744KAQM _ _ fact7QN3QXCANBXZ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spV4MFXS3R3K3N)))
private theorem fact4RY36ECZGEUV : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spV4MFXS3R3K3N)) :=
  propLogicHSOW4744KAQM _ _ factTNKW22DGNN7Q (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spV4MFXS3R3K3N)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAPUD6N7EUVIK : ¬(∃ o : LinearOrder (spV4MFXS3R3K3N), @OrderTopology (spV4MFXS3R3K3N) _ o.toPreorder) := by
  have h286 : (SecondCountableTopology (spV4MFXS3R3K3N)) → (∃ o : LinearOrder (spV4MFXS3R3K3N), @OrderTopology (spV4MFXS3R3K3N) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spV4MFXS3R3K3N)) := by
    clear * -
    let X : Type _ := spV4MFXS3R3K3N
    intro h1 h2
    let : SecondCountableTopology (spV4MFXS3R3K3N) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spV4MFXS3R3K3N))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spV4MFXS3R3K3N))
  have h285 : ¬(∃ o : LinearOrder (spV4MFXS3R3K3N), @OrderTopology (spV4MFXS3R3K3N) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spV4MFXS3R3K3N)) (∃ o : LinearOrder (spV4MFXS3R3K3N), @OrderTopology (spV4MFXS3R3K3N) _ o.toPreorder) (SecondCountableTopology (spV4MFXS3R3K3N)) Shared00.factK4TWEV5PQQ5Q Shared00.factIYVGGTTHT34O h286
  exact h285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAGQAHKRT3GXR : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h288 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h288
private theorem factPUINURCVRAK6 : ¬(PreconnectedSpace (spO2OETKLS5CGW)) :=
  have _h289 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  have _h290 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factA7QDRAHQI2NU : ¬(TopologyByExample.PathPreconnectedSpace (spO2OETKLS5CGW)) :=
  have _h293 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  have _h294 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factE5PFZ4N7RWLN : ¬(LocallyConnectedSpace (spO2OETKLS5CGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factB5MH4FFS4CP4 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factG4KKNE7QH25S : ¬(TopologyByExample.BiconnectedSpace (spO2OETKLS5CGW)) :=
  propLogicHSOW4744KAQM _ _ factPUINURCVRAK6 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spO2OETKLS5CGW)))
private theorem factMJZ6UUPPNFHW : ¬(TopologyByExample.HasCountableDispersionSet (spO2OETKLS5CGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factWYU3IXPJXOVW («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factTT3R7BCP343H : ¬(TopologyByExample.HasDispersionPoint (spO2OETKLS5CGW)) :=
  propLogicBTI3WTX5LYSO _ _ factMJZ6UUPPNFHW (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spO2OETKLS5CGW)))
private theorem factSFJHL4H3UAGZ : TopologyByExample.TotallyPathDisconnectedSpace (spO2OETKLS5CGW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQTAAXH45RBMA Shared00.factHXPMKIAFROSB («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factDFALOE67L4EX : ¬(TotallyDisconnectedSpace (spO2OETKLS5CGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factF43IHOCOTB66 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factIIBV5QUCXVLR : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factF43IHOCOTB66 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factW76PRNJOWXZY : ¬(TotallySeparatedSpace (spO2OETKLS5CGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factIIBV5QUCXVLR («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factPADHTZG5TW3M : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factQTAAXH45RBMA (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factRXAQ6BJROY4Q : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
private theorem fact3LYQESNYS4GC : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicUUQU4HMOJRAE _ _ _ _ fact2MRZEV6WOUVR factPADHTZG5TW3M factRXAQ6BJROY4Q (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factRPHAGWOWAA7Y : ¬(ZeroDimensionalSpace (spO2OETKLS5CGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3LYQESNYS4GC («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factXYW7ENE3UKXA : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factPADHTZG5TW3M factF43IHOCOTB66 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5CEVW43TJ7LU : ¬(TopologyByExample.ScatteredSpace (spO2OETKLS5CGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXYW7ENE3UKXA («conditional_rule.sum-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factW4XYPD4HQ6VS : ¬(DiscreteTopology (spO2OETKLS5CGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJYLW2YF76HQW («conditional_rule.sum-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factYHPWZOOT7DCQ : ¬(TopologyByExample.PunctiformSpace (spO2OETKLS5CGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact4KGSJ6XRSRSS («conditional_rule.sum-punctiform» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factA3R5E7BOFOCI : ¬(ContractibleSpace (spO2OETKLS5CGW)) :=
  propLogicHSOW4744KAQM _ _ factA7QDRAHQI2NU (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spO2OETKLS5CGW)))
private theorem factRUWO55ZX2UAN : ¬(TopologyByExample.FixedPointProperty (spO2OETKLS5CGW)) :=
  propLogicBTI3WTX5LYSO _ _ factPUINURCVRAK6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spO2OETKLS5CGW)))
private theorem factFOQXHUW4VLC3 : ¬(CompactSpace (spO2OETKLS5CGW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBLQNIO7V25WD («conditional_rule.sum-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factDY5SDAQWROBS : ¬(LocallyCompactSpace (spO2OETKLS5CGW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factP7SN3OIRVANH («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factXSFT44UUKFVT : ¬(SigmaCompactSpace (spO2OETKLS5CGW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJ3RD2MZJFX3K («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factJX6DY3I26D3G : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space) :=
  have _h338 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogic27A7SAUGIGCQ _ _ factTFTEAY4XJBH7 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factITWIBPO7XNPI : ¬(TopologyByExample.NowhereLocallyCompactSpace (spO2OETKLS5CGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJX6DY3I26D3G («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factNPKSYLM4SE3J : TopologyByExample.HasIsolatedPoint (spO2OETKLS5CGW) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.fact47UK34ZFU3HM («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factVRBLL2DX3FKH : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4BBS3GEXIDUD : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h344 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h344
private theorem factATJF4HGG226L : ¬(TopologyByExample.HomogeneousSpace (spO2OETKLS5CGW)) :=
  have _h345 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  have _h346 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ factVRBLL2DX3FKH Shared00.factC4AZTVB7FEHL («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factO2YKOHM7IBSK : ¬(TopologyByExample.BihomogeneousSpace (spO2OETKLS5CGW)) :=
  propLogicHSOW4744KAQM _ _ factATJF4HGG226L (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spO2OETKLS5CGW)))
private theorem factT4Z4TXHAOYZD : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicF5OFIOSP2OK7 _ _ _ _ _ _ fact5GTO63DFULGW factJCCGHPON2GYX factVRBLL2DX3FKH factWKQE63PPPEZY factB5MH4FFS4CP4 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZVIPEDWC57ZL : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spO2OETKLS5CGW)) :=
  have _h353 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  have _h354 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ factJCCGHPON2GYX Shared00.factKKQ7LAOY4JZI factVRBLL2DX3FKH Shared00.factC4AZTVB7FEHL factT4Z4TXHAOYZD («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact2PXYBMAOVLI7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spO2OETKLS5CGW)) :=
  propLogicHSOW4744KAQM _ _ factO2YKOHM7IBSK (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spO2OETKLS5CGW)))
private theorem factKWYQUQQ62YJT : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
private theorem factK6AOXD76NVIU : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factKWYQUQQ62YJT (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factE6DLZFCKCIYJ : ¬(TopologyByExample.RigidSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factJIVPLNBNMPM2 factK6AOXD76NVIU (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factNKW6T64NKOKY : ¬(TopologyByExample.RigidSpace (spO2OETKLS5CGW)) :=
  propLogicNACS6WE5I6RT _ _ _ factE6DLZFCKCIYJ («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factUIVDPQ3YH4T2 : SecondCountableTopology (spO2OETKLS5CGW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact2MRZEV6WOUVR Shared00.factFJEZG4KTESZG («conditional_rule.sum-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factSPY4PTY6ZH5H : ¬(TopologyByExample.EmbeddableInRealLine (spO2OETKLS5CGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factRXAQ6BJROY4Q («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factL4KYP37T7TEJ : ¬(∃ o : LinearOrder (spO2OETKLS5CGW), @OrderTopology (spO2OETKLS5CGW) _ o.toPreorder) := by
  have h369 : (SecondCountableTopology (spO2OETKLS5CGW)) → (∃ o : LinearOrder (spO2OETKLS5CGW), @OrderTopology (spO2OETKLS5CGW) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spO2OETKLS5CGW)) := by
    clear * -
    let X : Type _ := spO2OETKLS5CGW
    intro h1 h2
    let : SecondCountableTopology (spO2OETKLS5CGW) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spO2OETKLS5CGW))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spO2OETKLS5CGW))
  have h364 : ¬(∃ o : LinearOrder (spO2OETKLS5CGW), @OrderTopology (spO2OETKLS5CGW) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spO2OETKLS5CGW)) (∃ o : LinearOrder (spO2OETKLS5CGW), @OrderTopology (spO2OETKLS5CGW) _ o.toPreorder) (SecondCountableTopology (spO2OETKLS5CGW)) factUIVDPQ3YH4T2 factSPY4PTY6ZH5H h369
  exact h364
private theorem factFZT5L7HOS5AN : ¬(TopologyByExample.DimAtMostOneSpace (spO2OETKLS5CGW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2FIUR2SU7JSB («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factLLHZLZIIZ5GT : ¬(TopologyByExample.FiniteDimensionalSpace (spO2OETKLS5CGW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNZKI5HY4CGPF («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factJW4W4Z5DM2EF : ¬(TopologyByExample.CountableDimensionalSpace (spO2OETKLS5CGW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factM6J66YFFA5PK («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact7Y72NZL72IRN : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spO2OETKLS5CGW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXXBER7L7FV5J («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factTKNXT3GZ6QPT : TopologicalSpace.IsCompletelyMetrizableSpace (spO2OETKLS5CGW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact5GTO63DFULGW Shared00.factIMR7GZXSBMUH («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factLLIQ5ZELNATE : TopologicalSpace.SeparableSpace (spO2OETKLS5CGW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factJCCGHPON2GYX Shared00.factKKQ7LAOY4JZI («conditional_rule.sum-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5VRZZFQX6FTC : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := by
  have h384 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h384
  have h383 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  exact h383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h387 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h387
  have h386 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h387
    exact (inferInstance))
  exact h386
private theorem factI2ZCSFWQ3RNI : ¬(PreconnectedSpace (spMDRDJZVM3IHU)) :=
  have _h385 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition5VRZZFQX6FTC
  have _h388 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact25SGXYJQDWX3 : ¬(TopologyByExample.PathPreconnectedSpace (spMDRDJZVM3IHU)) :=
  have _h391 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition5VRZZFQX6FTC
  have _h392 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factLNK4CNMVSCLA : ¬(LocallyConnectedSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factOSZW6TFN5KQZ («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact4SBE7JD7HD7T : ¬(TopologyByExample.BiconnectedSpace (spMDRDJZVM3IHU)) :=
  propLogicHSOW4744KAQM _ _ factI2ZCSFWQ3RNI (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spMDRDJZVM3IHU)))
private theorem fact6J5TYCRILD5E : ¬(TopologyByExample.HasCountableDispersionSet (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact6VIANCCGUSEK («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factBPMY3RN66UOP : ¬(TopologyByExample.HasDispersionPoint (spMDRDJZVM3IHU)) :=
  propLogicBTI3WTX5LYSO _ _ fact6J5TYCRILD5E (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spMDRDJZVM3IHU)))
private theorem factC47WEUPIS5KS : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBCC3UPOLE7PW («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact4JE3MDBZXM7M : ¬(TotallyDisconnectedSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIWBE2D7T2XM3 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact74XVIGMKL63F : ¬(TotallySeparatedSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGMQG2OUUKXY5 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factFSTSC3D5AJZQ : ¬(ZeroDimensionalSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factU677LY3S3MPB («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factKNTYCHJHEPDU : ¬(TopologyByExample.ScatteredSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXCBXXDJGSWB4 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factLWPNAMAAAULJ : ¬(DiscreteTopology (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJI5UN3DFUC5F («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factG6LD3T2TTV4G : ¬(TopologyByExample.PunctiformSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factABDBJUIRQVO2 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factYG3EGXGOQHSP : ¬(ContractibleSpace (spMDRDJZVM3IHU)) :=
  propLogicHSOW4744KAQM _ _ fact25SGXYJQDWX3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spMDRDJZVM3IHU)))
private theorem factTXC4UZ6HAZOE : ¬(TopologyByExample.FixedPointProperty (spMDRDJZVM3IHU)) :=
  propLogicBTI3WTX5LYSO _ _ factI2ZCSFWQ3RNI (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spMDRDJZVM3IHU)))
private theorem fact4TAJEJBBPYOV : ¬(CompactSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factNGHYOOBAE6GX («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact2QCPAZVMJIID : ¬(LocallyCompactSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factFP2CON7YBXSU («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factX4ZS5UNGESVD : ¬(SigmaCompactSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact2CFJD2WDSXDD («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factF5YIRY3B2GVV : ¬(TopologyByExample.NowhereLocallyCompactSpace (spMDRDJZVM3IHU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factGELZBK26TI2M : TopologyByExample.HasIsolatedPoint (spMDRDJZVM3IHU) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factYNDXPGG7IFTM : ¬(TopologyByExample.HomogeneousSpace (spMDRDJZVM3IHU)) :=
  have _h431 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := condition5VRZZFQX6FTC
  have _h432 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicTFPEMK7M3Q2Y _ _ _ Shared00.factOSZW6TFN5KQZ Shared00.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factKXO324U7H3GM : ¬(TopologyByExample.BihomogeneousSpace (spMDRDJZVM3IHU)) :=
  propLogicHSOW4744KAQM _ _ factYNDXPGG7IFTM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spMDRDJZVM3IHU)))
private theorem factXI2DRB5MXMA7 : TopologyByExample.CountableDenseHomogeneousSpace (spMDRDJZVM3IHU) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factUSYM5KFUCCOZ Shared00.fact5HGB5JK5XPOU (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factQS5SQJ7DA4A6 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spMDRDJZVM3IHU)) :=
  propLogicHSOW4744KAQM _ _ factKXO324U7H3GM (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spMDRDJZVM3IHU)))
private theorem factJTV4GT37XQM7 : ¬(TopologyByExample.RigidSpace (spMDRDJZVM3IHU)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact3CUADCMAKIJA : SecondCountableTopology (spMDRDJZVM3IHU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5GQFL5B5NXE2 Shared00.factXPUREMU64WBM («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factYBDWKRUPNWJ5 : ¬(TopologyByExample.EmbeddableInRealLine (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDC5WOJUCT7EB («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factT7WFH6DWEM5Y : ¬(∃ o : LinearOrder (spMDRDJZVM3IHU), @OrderTopology (spMDRDJZVM3IHU) _ o.toPreorder) := by
  have h447 : (SecondCountableTopology (spMDRDJZVM3IHU)) → (∃ o : LinearOrder (spMDRDJZVM3IHU), @OrderTopology (spMDRDJZVM3IHU) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spMDRDJZVM3IHU)) := by
    clear * -
    let X : Type _ := spMDRDJZVM3IHU
    intro h1 h2
    let : SecondCountableTopology (spMDRDJZVM3IHU) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spMDRDJZVM3IHU))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spMDRDJZVM3IHU))
  have h442 : ¬(∃ o : LinearOrder (spMDRDJZVM3IHU), @OrderTopology (spMDRDJZVM3IHU) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spMDRDJZVM3IHU)) (∃ o : LinearOrder (spMDRDJZVM3IHU), @OrderTopology (spMDRDJZVM3IHU) _ o.toPreorder) (SecondCountableTopology (spMDRDJZVM3IHU)) fact3CUADCMAKIJA factYBDWKRUPNWJ5 h447
  exact h442
private theorem factURL5FCKKQOH2 : ¬(TopologyByExample.DimAtMostOneSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factLFV6IMNELPE5 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact53EUT23YVUFJ : ¬(TopologyByExample.FiniteDimensionalSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAS2GPJI5INPC («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factOOK6AFQS7JE5 : ¬(TopologyByExample.CountableDimensionalSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZ4HK45D3KLD4 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factTZAK4AQVO3FP : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spMDRDJZVM3IHU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factW4JNLPZ7UUO2 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem factOB4H6BIDUF3Y : TopologicalSpace.IsCompletelyMetrizableSpace (spMDRDJZVM3IHU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factR7UMMJLK6WVJ Shared00.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact4KFT5JYMPJRE : TopologicalSpace.SeparableSpace (spMDRDJZVM3IHU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5IX6QSUR74IT Shared00.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionDLZXFM6GSHB3 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) := by
  have h462 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  let : Nonempty (ℕ → ℕ) := h462
  have h461 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) := inferInstance
  exact h461
private theorem fact37SASUNFNZWW : ¬(PreconnectedSpace (spG5C2YXL2MIAL)) :=
  have _h463 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) := conditionDLZXFM6GSHB3
  have _h464 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factB7XY445Z2GKF : ¬(TopologyByExample.PathPreconnectedSpace (spG5C2YXL2MIAL)) :=
  have _h467 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) := conditionDLZXFM6GSHB3
  have _h468 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factK3KCWY6IIONJ : ¬(LocallyConnectedSpace (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRD2LWKZPXNMN («conditional_rule.sum-locally-connected» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factT4YK5OB6OD55 : ¬(TopologyByExample.BiconnectedSpace (spG5C2YXL2MIAL)) :=
  propLogicHSOW4744KAQM _ _ fact37SASUNFNZWW (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spG5C2YXL2MIAL)))
private theorem factWAR36YHNMYAV : ¬(TopologyByExample.HasCountableDispersionSet (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZJKTM2TPBNLG («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factY22MDORVHMZ5 : ¬(TopologyByExample.HasDispersionPoint (spG5C2YXL2MIAL)) :=
  propLogicBTI3WTX5LYSO _ _ factWAR36YHNMYAV (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spG5C2YXL2MIAL)))
private theorem factPM34HPZEUDFW : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact6TMFZRS4MP5M («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact5UBNSRHDN4I2 : ¬(TotallyDisconnectedSpace (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUJISQDBDASEY («conditional_rule.sum-totally-disconnected» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact74TDZ2F4ID5M : ¬(TotallySeparatedSpace (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factFEZJD6TC3BH3 («conditional_rule.sum-totally-separated» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factUYMRQ3NGTU5Y : ¬(ZeroDimensionalSpace (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factC3UVFWPJX622 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact4Y7T2ODH4Q4A : ¬(TopologyByExample.ScatteredSpace (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXNI4BDASHQYA («conditional_rule.sum-scattered» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factGDU26CSWNFYV : ¬(DiscreteTopology (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMNO4JVMNHDU3 («conditional_rule.sum-discrete» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factGUCTP24WYDRS : ¬(TopologyByExample.PunctiformSpace (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRTAIH6RGSK36 («conditional_rule.sum-punctiform» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factYIB4X54BB7IX : ¬(ContractibleSpace (spG5C2YXL2MIAL)) :=
  propLogicHSOW4744KAQM _ _ factB7XY445Z2GKF (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spG5C2YXL2MIAL)))
private theorem factZNVFMAAS5TUA : ¬(TopologyByExample.FixedPointProperty (spG5C2YXL2MIAL)) :=
  propLogicBTI3WTX5LYSO _ _ fact37SASUNFNZWW (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spG5C2YXL2MIAL)))
private theorem fact57WVQHTK24DV : ¬(CompactSpace (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRUW3MRCTQLKU («conditional_rule.sum-compact» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact2KPUHYPJBXN7 : ¬(LocallyCompactSpace (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEPABC6SDYNYJ («conditional_rule.sum-locally-compact» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factF3TEV2KBSNZJ : ¬(SigmaCompactSpace (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMHOGF6QBT5UG («conditional_rule.sum-sigma-compact» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factN42NTGWCG5JT : ¬(TopologyByExample.NowhereLocallyCompactSpace (spG5C2YXL2MIAL)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factL3ZTTRBBJFJV : TopologyByExample.HasIsolatedPoint (spG5C2YXL2MIAL) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factOGMQ3EPEOK4R : ¬(TopologyByExample.HomogeneousSpace (spG5C2YXL2MIAL)) :=
  have _h507 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) := conditionDLZXFM6GSHB3
  have _h508 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicTFPEMK7M3Q2Y _ _ _ Shared00.factRD2LWKZPXNMN Shared00.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factTESGFDZI4MA2 : ¬(TopologyByExample.BihomogeneousSpace (spG5C2YXL2MIAL)) :=
  propLogicHSOW4744KAQM _ _ factOGMQ3EPEOK4R (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spG5C2YXL2MIAL)))
private theorem factKOH7K6UPPBK5 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spG5C2YXL2MIAL)) :=
  propLogicUB7C3OOHYYQS _ _ _ _ _ _ _ _ _ _ Shared00.factOBYQZQWQLL7Y Shared00.factHBQD4VHIGSBB Shared00.factBNRPG7PORH4Q Shared00.fact7MBE5QM3AHDX Shared00.factRCXZ3RCJDTWE («conditional_rule.sum-crowded-discrete-symmetry» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factAYW2IGYHU2LQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spG5C2YXL2MIAL)) :=
  propLogicHSOW4744KAQM _ _ factTESGFDZI4MA2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spG5C2YXL2MIAL)))
private theorem factB2UUICJWW3JT : ¬(TopologyByExample.RigidSpace (spG5C2YXL2MIAL)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factSJA4HVZVGJAW : SecondCountableTopology (spG5C2YXL2MIAL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factW3QUMYYYDNL7 Shared00.factXPUREMU64WBM («conditional_rule.sum-second-countable» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factU745UXIPWOO5 : ¬(TopologyByExample.EmbeddableInRealLine (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact6IDK4KZY3736 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factF3LRJXBTGIJ7 : ¬(∃ o : LinearOrder (spG5C2YXL2MIAL), @OrderTopology (spG5C2YXL2MIAL) _ o.toPreorder) := by
  have h523 : (SecondCountableTopology (spG5C2YXL2MIAL)) → (∃ o : LinearOrder (spG5C2YXL2MIAL), @OrderTopology (spG5C2YXL2MIAL) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spG5C2YXL2MIAL)) := by
    clear * -
    let X : Type _ := spG5C2YXL2MIAL
    intro h1 h2
    let : SecondCountableTopology (spG5C2YXL2MIAL) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spG5C2YXL2MIAL))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spG5C2YXL2MIAL))
  have h518 : ¬(∃ o : LinearOrder (spG5C2YXL2MIAL), @OrderTopology (spG5C2YXL2MIAL) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spG5C2YXL2MIAL)) (∃ o : LinearOrder (spG5C2YXL2MIAL), @OrderTopology (spG5C2YXL2MIAL) _ o.toPreorder) (SecondCountableTopology (spG5C2YXL2MIAL)) factSJA4HVZVGJAW factU745UXIPWOO5 h523
  exact h518
private theorem factNBIBU2WVJSQP : ¬(TopologyByExample.DimAtMostOneSpace (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQN26J42OO25E («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact3CSUC56JQSJE : ¬(TopologyByExample.FiniteDimensionalSpace (spG5C2YXL2MIAL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factFFF7VDRSPJ7H («conditional_rule.sum-finite-dimensional» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact5DLJU7OL2I4R : TopologyByExample.CountableDimensionalSpace (spG5C2YXL2MIAL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTZ2JDVYCX477 Shared00.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factCXK44O5Y5AAH : TopologyByExample.WeaklyInfiniteDimensionalSpace (spG5C2YXL2MIAL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factG5ULLGVUWPSR Shared00.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factEYWMSK6DYLJZ : TopologicalSpace.IsCompletelyMetrizableSpace (spG5C2YXL2MIAL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factG3U4FCAKHE2L Shared00.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem factHO67IRSMF66W : TopologicalSpace.SeparableSpace (spG5C2YXL2MIAL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOBYQZQWQLL7Y Shared00.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTU6VUFOSIE7D : Nonempty TopologyByExample.CompactCubes := by
  have h537 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h537
private theorem fact73E24UHPQQJS : ¬(PreconnectedSpace (spRWNQN6RY2ORD)) :=
  have _h538 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  have _h539 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact3M7TXCFFFH57 : ¬(TopologyByExample.PathPreconnectedSpace (spRWNQN6RY2ORD)) :=
  have _h542 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  have _h543 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact65CYMTC5HQS6 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_locallyConnectedSpace
private theorem factJI6GVUEUE4YK : ¬(LocallyConnectedSpace (spRWNQN6RY2ORD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact65CYMTC5HQS6 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factRRCPKIUGFSHR : ¬(TopologyByExample.BiconnectedSpace (spRWNQN6RY2ORD)) :=
  propLogicHSOW4744KAQM _ _ fact73E24UHPQQJS (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spRWNQN6RY2ORD)))
private theorem factDWGC3VNT7TVH : ¬(TopologyByExample.HasCountableDispersionSet (spRWNQN6RY2ORD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factEUD64BZTMS5R («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factOSF6GTJEF6R2 : ¬(TopologyByExample.HasDispersionPoint (spRWNQN6RY2ORD)) :=
  propLogicBTI3WTX5LYSO _ _ factDWGC3VNT7TVH (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spRWNQN6RY2ORD)))
private theorem factI62U4KAADZFI : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spRWNQN6RY2ORD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factN346WXLYRYZG («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factBYL4DSEF5VGI : ¬(TotallyDisconnectedSpace (spRWNQN6RY2ORD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUVBDUXRH3ZXR («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factUQDYWDU3JQJK : ¬(TotallySeparatedSpace (spRWNQN6RY2ORD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBJVEXTMOLXU3 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factJ5XVHUJJEWAP : ¬(ZeroDimensionalSpace (spRWNQN6RY2ORD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factEIUP33AT2JFL («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factEADCBPLLLNCW : T2Space TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.t2Space
private theorem factZZWLQ3ANWBJ7 : T1Space TopologyByExample.CompactCubes :=
  propLogicOVQ5B3QYRHE2 _ _ factEADCBPLLLNCW (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
private theorem factBZI4FXRW4LW6 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogicPO62FX7M2V75 _ _ _ factZZWLQ3ANWBJ7 Shared00.factUVBDUXRH3ZXR (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
private theorem factXQIR3Z2WRPZ4 : ¬(TopologyByExample.ScatteredSpace (spRWNQN6RY2ORD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factBZI4FXRW4LW6 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factA67Z4XPBTSIL : ¬(DiscreteTopology TopologyByExample.CompactCubes) :=
  propLogicHSOW4744KAQM _ _ fact65CYMTC5HQS6 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CompactCubes)))
private theorem factAC6J6BUGQR6U : ¬(DiscreteTopology (spRWNQN6RY2ORD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factA67Z4XPBTSIL («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factNJTG6Z7H5GTZ : ¬(TopologyByExample.PunctiformSpace (spRWNQN6RY2ORD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4LHF5CT2445M («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factIMILGU7OLGR7 : ¬(ContractibleSpace (spRWNQN6RY2ORD)) :=
  propLogicHSOW4744KAQM _ _ fact3M7TXCFFFH57 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spRWNQN6RY2ORD)))
private theorem factDDOFN7CLKIHF : ¬(TopologyByExample.FixedPointProperty (spRWNQN6RY2ORD)) :=
  propLogicBTI3WTX5LYSO _ _ fact73E24UHPQQJS (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spRWNQN6RY2ORD)))
private theorem factIQYKXFZZFTW6 : CompactSpace (spRWNQN6RY2ORD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4MWDKTT6UQMA Shared00.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factL5TADUJRAEYV : LocallyCompactSpace (spRWNQN6RY2ORD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factC5ZXWJW27FAS Shared00.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact5JU2GMBWFFNW : SigmaCompactSpace TopologyByExample.CompactCubes :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact4MWDKTT6UQMA (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompactCubes)))
private theorem factIGZVQ62OPR2X : SigmaCompactSpace (spRWNQN6RY2ORD) :=
  propLogicWZFWVUAVDWQS _ _ _ fact5JU2GMBWFFNW Shared00.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factCWWSI5664BF6 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spRWNQN6RY2ORD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact734EQTAX3J3O («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factNVGZY6Q2S7W3 : TopologyByExample.HasIsolatedPoint (spRWNQN6RY2ORD) :=
  propLogic6HVVHUFGWDES _ _ _ Shared00.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact6TU6NUUAGNA6 : ¬(TopologyByExample.HomogeneousSpace (spRWNQN6RY2ORD)) :=
  have _h590 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  have _h591 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicQWYIEXF7PNPU _ _ _ fact65CYMTC5HQS6 Shared00.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact3DVR5A5WMS4D : ¬(TopologyByExample.BihomogeneousSpace (spRWNQN6RY2ORD)) :=
  propLogicHSOW4744KAQM _ _ fact6TU6NUUAGNA6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spRWNQN6RY2ORD)))
private theorem factEQO7UFL2Y4LO : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRWNQN6RY2ORD)) :=
  propLogicTT6Q6YT72YEM _ _ _ _ _ _ _ _ _ _ Shared00.fact4ZYBHEO5WNRB Shared00.factHBQD4VHIGSBB Shared00.factRZ7IEOGQSINB Shared00.fact7MBE5QM3AHDX Shared00.factDZFZIHQ4LPVN («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factLO2FBOHMIG7G : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRWNQN6RY2ORD)) :=
  propLogicHSOW4744KAQM _ _ fact3DVR5A5WMS4D (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spRWNQN6RY2ORD)))
private theorem factIRV2KEY44AOZ : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
private theorem factGBXQ6WF3WSZ6 : ¬(TopologyByExample.RigidSpace (spRWNQN6RY2ORD)) :=
  propLogicAQEP42RROULG _ _ _ factIRV2KEY44AOZ («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factW6RBYTVU5X7U : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := by
  have h603 : (SecondCountableTopology TopologyByExample.CompactCubes) → (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompactCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
  have h602 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) Shared00.factC4HFFYA3SET3 Shared00.factLIIWFY3TOXAQ h603
  exact h602
private theorem factJXRJHMCQACWW : ¬(∃ o : LinearOrder (spRWNQN6RY2ORD), @OrderTopology (spRWNQN6RY2ORD) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared00.fact4MWDKTT6UQMA Shared00.factDQORMFDCDOSA factW6RBYTVU5X7U («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factCA3IGAXBQPLD : ¬(TopologyByExample.EmbeddableInRealLine (spRWNQN6RY2ORD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factLIIWFY3TOXAQ («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factFP7PGFEZG26U : ¬(TopologyByExample.DimAtMostOneSpace (spRWNQN6RY2ORD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factT5PGSBOO25PM («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact2BJQIFIRAKIJ : ¬(TopologyByExample.FiniteDimensionalSpace (spRWNQN6RY2ORD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factLSXSSQPDTHM3 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factFABS6BDJHJUS : TopologyByExample.CountableDimensionalSpace (spRWNQN6RY2ORD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factGPTAKFMAMJB3 Shared00.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factEHO3HOF2UIJI : TopologyByExample.WeaklyInfiniteDimensionalSpace (spRWNQN6RY2ORD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSUOTT6NUVB2T Shared00.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact4H4CT4BHEUHY : TopologicalSpace.IsCompletelyMetrizableSpace (spRWNQN6RY2ORD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factNBQMXDLUH76T Shared00.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem factFEIRO6NGNTBT : TopologicalSpace.SeparableSpace (spRWNQN6RY2ORD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4ZYBHEO5WNRB Shared00.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h622 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYT6SIA4DIKZK : Nonempty (ℝ × ℝ) := by
  have h623 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h623
  have h624 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h624
  have h621 : Nonempty (ℝ × ℝ) := inferInstance
  exact h621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionS7HVRDG2WXZA : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := by
  have h625 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  let : Nonempty (ℝ × ℝ) := h625
  have h620 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := inferInstance
  exact h620
private theorem factITCGX4BSXUFQ : ¬(PreconnectedSpace (spCS5WL4KKY5SE)) :=
  have _h626 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := conditionS7HVRDG2WXZA
  have _h627 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact2MOOEPH3QYWX : ¬(TopologyByExample.PathPreconnectedSpace (spCS5WL4KKY5SE)) :=
  have _h630 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := conditionS7HVRDG2WXZA
  have _h631 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factYPPUZM4KPUP5 : ¬(LocallyConnectedSpace (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMGJTY4F2PX2X («conditional_rule.sum-locally-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factKUH233KZ4B26 : ¬(TopologyByExample.BiconnectedSpace (spCS5WL4KKY5SE)) :=
  propLogicHSOW4744KAQM _ _ factITCGX4BSXUFQ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spCS5WL4KKY5SE)))
private theorem fact2VBLYTMMOL6Y : ¬(TopologyByExample.HasCountableDispersionSet (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGZ2TTQA2KYEZ («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact3SXVXZW4GQ7A : ¬(TopologyByExample.HasDispersionPoint (spCS5WL4KKY5SE)) :=
  propLogicBTI3WTX5LYSO _ _ fact2VBLYTMMOL6Y (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spCS5WL4KKY5SE)))
private theorem fact3BWPPFUNMDBO : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQQ276JJBS532 («conditional_rule.sum-totally-path-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factJBPYYTQ3ID3V : ¬(TotallyDisconnectedSpace (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUNLCIYSJ6Y4Z («conditional_rule.sum-totally-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factQBRB6HJYBWLK : ¬(TotallySeparatedSpace (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIUHVEDLEUPW3 («conditional_rule.sum-totally-separated» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factWVMIZLBQQCKS : ¬(ZeroDimensionalSpace (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact355GSKBK4PH4 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factQHPIOIRXJ3JJ : ¬(TopologyByExample.ScatteredSpace (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factH2PWUBXVKHZV («conditional_rule.sum-scattered» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factPG2BGFV7MI7Q : ¬(DiscreteTopology (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7LKEJ6ZS5KO7 («conditional_rule.sum-discrete» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factNYYYZS7NXFQC : ¬(TopologyByExample.PunctiformSpace (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEUESS2AASQJX («conditional_rule.sum-punctiform» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact3TP4DHL57RGV : ¬(ContractibleSpace (spCS5WL4KKY5SE)) :=
  propLogicHSOW4744KAQM _ _ fact2MOOEPH3QYWX (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spCS5WL4KKY5SE)))
private theorem factENXLPZUEQYES : ¬(TopologyByExample.FixedPointProperty (spCS5WL4KKY5SE)) :=
  propLogicBTI3WTX5LYSO _ _ factITCGX4BSXUFQ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spCS5WL4KKY5SE)))
private theorem factVESSIBQEXPYU : ¬(CompactSpace (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factI66T5RWPJWRR («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact7CYE56XNMQIX : ¬(LocallyCompactSpace (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKPW5AP4NSU47 («conditional_rule.sum-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factULGXMCWQVF37 : ¬(SigmaCompactSpace (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSWUW4DQ2GJXE («conditional_rule.sum-sigma-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factEVMGFQEM7QFT : ¬(TopologyByExample.NowhereLocallyCompactSpace (spCS5WL4KKY5SE)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact3LKAG446D3SB : TopologyByExample.HasIsolatedPoint (spCS5WL4KKY5SE) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factFFO32ES6I7NF : ¬(TopologyByExample.HomogeneousSpace (spCS5WL4KKY5SE)) :=
  have _h670 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := conditionS7HVRDG2WXZA
  have _h671 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicTFPEMK7M3Q2Y _ _ _ Shared00.factMGJTY4F2PX2X Shared00.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factUG22AOZHK2LN : ¬(TopologyByExample.BihomogeneousSpace (spCS5WL4KKY5SE)) :=
  propLogicHSOW4744KAQM _ _ factFFO32ES6I7NF (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spCS5WL4KKY5SE)))
private theorem factGEYFRGVW4NFZ : TopologyByExample.CountableDenseHomogeneousSpace (spCS5WL4KKY5SE) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factTG23NFSBMEKS Shared00.fact5HGB5JK5XPOU (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factFELOV22SIU7F : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spCS5WL4KKY5SE)) :=
  propLogicHSOW4744KAQM _ _ factUG22AOZHK2LN (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spCS5WL4KKY5SE)))
private theorem fact26FO453OKD4C : ¬(TopologyByExample.RigidSpace (spCS5WL4KKY5SE)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factVUY57D4HBNYZ : ¬(TopologyByExample.LocallyOrderableSpace (spCS5WL4KKY5SE)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factOV5WSHS4CLHJ («conditional_rule.sum-locally-orderable-reflects» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67TAMSZ4WLZ4 : ¬(∃ o : LinearOrder (spCS5WL4KKY5SE), @OrderTopology (spCS5WL4KKY5SE) _ o.toPreorder) := by
  have h684 : (∃ o : LinearOrder (spCS5WL4KKY5SE), @OrderTopology (spCS5WL4KKY5SE) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (spCS5WL4KKY5SE)) := by
    clear * -
    let X : Type _ := spCS5WL4KKY5SE
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (spCS5WL4KKY5SE))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (spCS5WL4KKY5SE))
  have h681 : ¬(∃ o : LinearOrder (spCS5WL4KKY5SE), @OrderTopology (spCS5WL4KKY5SE) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (spCS5WL4KKY5SE), @OrderTopology (spCS5WL4KKY5SE) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (spCS5WL4KKY5SE)) factVUY57D4HBNYZ h684
  exact h681
private theorem factWI22JWF5ZDKI : ¬(TopologyByExample.EmbeddableInRealLine (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQOVX2UQPG4E7 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact4ALZONFNHK3P : ¬(TopologyByExample.DimAtMostOneSpace (spCS5WL4KKY5SE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQPWQKW6BUF3E («conditional_rule.sum-dim-at-most-one» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factURFJM2RGTE3Y : TopologyByExample.FiniteDimensionalSpace (spCS5WL4KKY5SE) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factLRHDCPJS6NAU Shared00.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factSUTHKDIEBYW7 : TopologyByExample.CountableDimensionalSpace (spCS5WL4KKY5SE) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factIFKJQF3PMBD3 Shared00.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factJSNJNYA32UNQ : TopologyByExample.WeaklyInfiniteDimensionalSpace (spCS5WL4KKY5SE) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factQOZM6K2NOLJ3 Shared00.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factQIOQYKLHYLNY : TopologicalSpace.IsCompletelyMetrizableSpace (spCS5WL4KKY5SE) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factEODVB5EGJHER Shared00.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factJCJBBL3SV7WX : TopologicalSpace.SeparableSpace (spCS5WL4KKY5SE) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factQSLQPGL32M4O Shared00.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact63CJPHBHRVJL : ¬(PreconnectedSpace (spOCFM7ZLSLQZG)) :=
  have _h700 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h701 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factM4SMJ5H6WTMY : ¬(TopologyByExample.PathPreconnectedSpace (spOCFM7ZLSLQZG)) :=
  have _h704 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h705 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factCRMGTH6JDVIB : ¬(LocallyConnectedSpace (spOCFM7ZLSLQZG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factQPKLZT3QEDNX : ¬(TopologyByExample.BiconnectedSpace (spOCFM7ZLSLQZG)) :=
  propLogicHSOW4744KAQM _ _ fact63CJPHBHRVJL (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spOCFM7ZLSLQZG)))
private theorem factI5YKRZNF57P5 : ¬(TopologyByExample.HasCountableDispersionSet (spOCFM7ZLSLQZG)) :=
  propLogicEORSNBC7IGRK _ _ _ factWYU3IXPJXOVW («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factDPZR7HM4QC6R : ¬(TopologyByExample.HasDispersionPoint (spOCFM7ZLSLQZG)) :=
  propLogicBTI3WTX5LYSO _ _ factI5YKRZNF57P5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spOCFM7ZLSLQZG)))
private theorem factP2XIXZOPN6JY : TopologyByExample.TotallyPathDisconnectedSpace (spOCFM7ZLSLQZG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factNP27VFGVYMOH factQTAAXH45RBMA («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5SDPF6VUP3BX : ¬(TotallyDisconnectedSpace (spOCFM7ZLSLQZG)) :=
  propLogicEORSNBC7IGRK _ _ _ factF43IHOCOTB66 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factMDA4TCG2B3YG : ¬(TotallySeparatedSpace (spOCFM7ZLSLQZG)) :=
  propLogicEORSNBC7IGRK _ _ _ factIIBV5QUCXVLR («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factEMCDNRIN74SR : ¬(ZeroDimensionalSpace (spOCFM7ZLSLQZG)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3LYQESNYS4GC («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZQ2CAW5GWAGU : ¬(TopologyByExample.ScatteredSpace (spOCFM7ZLSLQZG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factVGHDI3RTLUQB : ¬(DiscreteTopology (spOCFM7ZLSLQZG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factLFJD7RWZ2W3O : ¬(TopologyByExample.PunctiformSpace (spOCFM7ZLSLQZG)) :=
  propLogicEORSNBC7IGRK _ _ _ fact4KGSJ6XRSRSS («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factEY4AVSCO5RMI : ¬(ContractibleSpace (spOCFM7ZLSLQZG)) :=
  propLogicHSOW4744KAQM _ _ factM4SMJ5H6WTMY (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spOCFM7ZLSLQZG)))
private theorem factIS2FCHZK6L64 : ¬(TopologyByExample.FixedPointProperty (spOCFM7ZLSLQZG)) :=
  propLogicBTI3WTX5LYSO _ _ fact63CJPHBHRVJL (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spOCFM7ZLSLQZG)))
private theorem factCA5N2TL5RENN : ¬(CompactSpace (spOCFM7ZLSLQZG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factOM4PM27WUQBP : ¬(LocallyCompactSpace (spOCFM7ZLSLQZG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factRQDQOPEIPBOC : ¬(SigmaCompactSpace (spOCFM7ZLSLQZG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5PV5L4TPAGLM : ¬(TopologyByExample.NowhereLocallyCompactSpace (spOCFM7ZLSLQZG)) :=
  propLogicEORSNBC7IGRK _ _ _ factJX6DY3I26D3G («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factT7OXAF4EHP2Y : ¬(TopologyByExample.HasIsolatedPoint (spOCFM7ZLSLQZG)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factA4WH2RFKMWJX factW5VMAJSPKKDB («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factOSOOBTLG5Z4C : ¬(TopologyByExample.HomogeneousSpace (spOCFM7ZLSLQZG)) :=
  have _h744 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h745 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared00.factV7XBV4C2KWCK factVRBLL2DX3FKH («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factO7FTZ5W6UR36 : ¬(TopologyByExample.BihomogeneousSpace (spOCFM7ZLSLQZG)) :=
  propLogicHSOW4744KAQM _ _ factOSOOBTLG5Z4C (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spOCFM7ZLSLQZG)))
private theorem factRA7HWWQ4AI6A : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spOCFM7ZLSLQZG)) :=
  have _h750 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h751 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ Shared00.factS3AVZIU5ZFIB factJCCGHPON2GYX Shared00.factV7XBV4C2KWCK factVRBLL2DX3FKH factT4Z4TXHAOYZD («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGKLEH5IW2CYF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spOCFM7ZLSLQZG)) :=
  propLogicHSOW4744KAQM _ _ factO7FTZ5W6UR36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spOCFM7ZLSLQZG)))
private theorem fact4PXTBFSNPKK3 : ¬(TopologyByExample.RigidSpace (spOCFM7ZLSLQZG)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact6NNOOS2MHOVZ : SecondCountableTopology (spOCFM7ZLSLQZG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKH3PD26I725J fact2MRZEV6WOUVR («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factHXESHWJX2QY3 : ¬(TopologyByExample.EmbeddableInRealLine (spOCFM7ZLSLQZG)) :=
  propLogicEORSNBC7IGRK _ _ _ factRXAQ6BJROY4Q («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWQ3GVDAQ5YJ6 : ¬(∃ o : LinearOrder (spOCFM7ZLSLQZG), @OrderTopology (spOCFM7ZLSLQZG) _ o.toPreorder) := by
  have h762 : (SecondCountableTopology (spOCFM7ZLSLQZG)) → (∃ o : LinearOrder (spOCFM7ZLSLQZG), @OrderTopology (spOCFM7ZLSLQZG) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spOCFM7ZLSLQZG)) := by
    clear * -
    let X : Type _ := spOCFM7ZLSLQZG
    intro h1 h2
    let : SecondCountableTopology (spOCFM7ZLSLQZG) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spOCFM7ZLSLQZG))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spOCFM7ZLSLQZG))
  have h757 : ¬(∃ o : LinearOrder (spOCFM7ZLSLQZG), @OrderTopology (spOCFM7ZLSLQZG) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spOCFM7ZLSLQZG)) (∃ o : LinearOrder (spOCFM7ZLSLQZG), @OrderTopology (spOCFM7ZLSLQZG) _ o.toPreorder) (SecondCountableTopology (spOCFM7ZLSLQZG)) fact6NNOOS2MHOVZ factHXESHWJX2QY3 h762
  exact h757
private theorem factBC3YZJRKJS7E : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
private theorem factNVASHWJFX3AW : TopologyByExample.DimAtMostOneSpace (spOCFM7ZLSLQZG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact37ECF7CLB6QH factBC3YZJRKJS7E («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact6WIHPMQVVKFE : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factBC3YZJRKJS7E (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factKYBJRSTJSF4W : TopologyByExample.FiniteDimensionalSpace (spOCFM7ZLSLQZG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFQWOGDOBUFFM fact6WIHPMQVVKFE («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factL7NG226UKLRR : TopologyByExample.EuclideanEmbeddable TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.EuclideanEmbeddable.planar
private theorem factF3NDL6KG3L52 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factL7NG226UKLRR (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-countable-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factN2XPJGWWTPSV : TopologyByExample.CountableDimensionalSpace (spOCFM7ZLSLQZG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factIVZVLOMIR6MT factF3NDL6KG3L52 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factSV5XQVAVPYCR : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factTVNPMGDMDN6V (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factAJXA76RRHURO : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicB6XQEAJICZUX _ _ _ factPI2Q42V52REO factSV5XQVAVPYCR (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factXBFVPIEDVFGX : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factAJXA76RRHURO fact6WIHPMQVVKFE (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGGG2NUWQIMJ3 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spOCFM7ZLSLQZG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factODQBWEYKKRH5 factXBFVPIEDVFGX («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factAJLZAYP2M4OX : TopologicalSpace.IsCompletelyMetrizableSpace (spOCFM7ZLSLQZG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factBBYOC3E5WOK3 fact5GTO63DFULGW («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factXE5WGVI2FJ3E : TopologicalSpace.SeparableSpace (spOCFM7ZLSLQZG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factS3AVZIU5ZFIB factJCCGHPON2GYX («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h787 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h787
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBKIKDJYHEFYY : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h788 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h788
  have h786 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h786
private theorem factPQ3MXRLM3BRM : ¬(PreconnectedSpace (spNSPOWFS5YNQQ)) :=
  have _h789 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := conditionBKIKDJYHEFYY
  have _h790 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factX4HIKXCPJ6FR : ¬(TopologyByExample.PathPreconnectedSpace (spNSPOWFS5YNQQ)) :=
  have _h793 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := conditionBKIKDJYHEFYY
  have _h794 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factM327MG7P5GYD : ¬(LocallyConnectedSpace (spNSPOWFS5YNQQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGFGXRC4MRNXK («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factXZ33EKJBRCFR : ¬(TopologyByExample.BiconnectedSpace (spNSPOWFS5YNQQ)) :=
  propLogicHSOW4744KAQM _ _ factPQ3MXRLM3BRM (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spNSPOWFS5YNQQ)))
private theorem factYPRDU5ETZSWF : T1Space (spNSPOWFS5YNQQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factMC3JQAH7YP73 Shared00.factIVLTXHFEXM4G («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factK7B7WZOOZKDI : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spNSPOWFS5YNQQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factISVC4XO4VBWO («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factXROMLLC6BXIS : ¬(TopologyByExample.HasDispersionPoint (spNSPOWFS5YNQQ)) :=
  propLogicNXLAYIACK4BU _ _ _ factYPRDU5ETZSWF factK7B7WZOOZKDI (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spNSPOWFS5YNQQ)))
private theorem factWRB7HBZBLNCC : ¬(TotallyDisconnectedSpace (spNSPOWFS5YNQQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS4OBOQEM2OVT («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factVOF3CXY3KBRJ : ¬(TotallySeparatedSpace (spNSPOWFS5YNQQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factTCLXWEIQA5DP («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact2KD6FAMYUPYV : ¬(ZeroDimensionalSpace (spNSPOWFS5YNQQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7VW5BB4CLONU («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factGAGOE2LJOLEN : ¬(TopologyByExample.ScatteredSpace (spNSPOWFS5YNQQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMCZ3DICGKBLH («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factEBQFJB4IQTJM : ¬(DiscreteTopology (spNSPOWFS5YNQQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact3WQFXRKTFK6X («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact6V2H3IBBBHN6 : ¬(TopologyByExample.PunctiformSpace (spNSPOWFS5YNQQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBMZKZEBDYW3I («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factVQNTB6UOOYBJ : TopologyByExample.HasCountableDispersionSet (spNSPOWFS5YNQQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factNMJ6GXLYSSPB Shared00.factHIGK3ZGWBAPV («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact7IPF7S2NLHEE : ¬(ContractibleSpace (spNSPOWFS5YNQQ)) :=
  propLogicHSOW4744KAQM _ _ factX4HIKXCPJ6FR (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spNSPOWFS5YNQQ)))
private theorem fact45BGALJ77WK4 : ¬(TopologyByExample.FixedPointProperty (spNSPOWFS5YNQQ)) :=
  propLogicBTI3WTX5LYSO _ _ factPQ3MXRLM3BRM (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spNSPOWFS5YNQQ)))
private theorem factBPFTQ3XDDLZP : CompactSpace (spNSPOWFS5YNQQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factLZ5UCB5GGX7U Shared00.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact6EWOXJBKRY7S : LocallyCompactSpace (spNSPOWFS5YNQQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKQU4LYRRJAWE Shared00.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factHPRBA5TTGY3C : SigmaCompactSpace (spNSPOWFS5YNQQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factABVI3O6SIS34 Shared00.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact4UOPJMANIBPM : ¬(TopologyByExample.NowhereLocallyCompactSpace (spNSPOWFS5YNQQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factIC5SM3YVFBL2 : TopologyByExample.HasIsolatedPoint (spNSPOWFS5YNQQ) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factF3EGJOLS7HQG : ¬(TopologyByExample.HomogeneousSpace (spNSPOWFS5YNQQ)) :=
  have _h835 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := conditionBKIKDJYHEFYY
  have _h836 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicTFPEMK7M3Q2Y _ _ _ Shared00.factGFGXRC4MRNXK Shared00.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factZ6YE3OBX6VOP : ¬(TopologyByExample.BihomogeneousSpace (spNSPOWFS5YNQQ)) :=
  propLogicHSOW4744KAQM _ _ factF3EGJOLS7HQG (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spNSPOWFS5YNQQ)))
private theorem fact4CAGYR32QEM5 : TopologyByExample.CountableDenseHomogeneousSpace (spNSPOWFS5YNQQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factJOS2YPWQDQNK Shared00.fact5HGB5JK5XPOU (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factUGFVDCMLQA4V : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spNSPOWFS5YNQQ)) :=
  propLogicHSOW4744KAQM _ _ factZ6YE3OBX6VOP (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spNSPOWFS5YNQQ)))
private theorem factLHSP4MAZFZQP : ¬(TopologyByExample.RigidSpace (spNSPOWFS5YNQQ)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factTZYDJPEO5BTI : ¬(∃ o : LinearOrder (spNSPOWFS5YNQQ), @OrderTopology (spNSPOWFS5YNQQ) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared00.factLZ5UCB5GGX7U Shared00.factDQORMFDCDOSA Shared00.factVJZAVCMEOAEP («conditional_rule.sum-linearly-orderable-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factGQ32JVWITMV5 : ¬(TopologyByExample.EmbeddableInRealLine (spNSPOWFS5YNQQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDYG7ZVWLMZEB («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factLKLDJXN56WDM : TopologyByExample.DimAtMostOneSpace (spNSPOWFS5YNQQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4KCRV7KAWBAH Shared00.fact5GHANZSUCI62 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact2PCF6WMKBLRJ : TopologyByExample.FiniteDimensionalSpace (spNSPOWFS5YNQQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact3FDGMGSB2TZI Shared00.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact2RGLRCX3DHTL : TopologyByExample.CountableDimensionalSpace (spNSPOWFS5YNQQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGTQSZAQKKRBM Shared00.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact35YRTABL4HRN : TopologyByExample.WeaklyInfiniteDimensionalSpace (spNSPOWFS5YNQQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factQMSLZ4RO6LPQ Shared00.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact5Q7BX55526Y4 : TopologicalSpace.IsCompletelyMetrizableSpace (spNSPOWFS5YNQQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOYI6V5VQQND7 Shared00.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factFYUORQCSY2FZ : TopologicalSpace.SeparableSpace (spNSPOWFS5YNQQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKZ7SWXWPODSH Shared00.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h865 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h865
  have h864 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h865
    exact (inferInstance))
  exact h864
private theorem factKT6WS5JDNV32 : ¬(PreconnectedSpace ((Circle) × (ℕ))) :=
  have _h863 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h866 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXTPYIX4NOJ7A («conditional_rule.product-connected» (X := (Circle)) (Y := (ℕ)))
private theorem factO5EQI4IOWMJS : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ))) :=
  have _h869 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h870 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact6HBVRYYHNB2Q («conditional_rule.product-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact3FBCJGHO76VR : LocallyConnectedSpace ((Circle) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factBAXPULWZJPXK Shared00.fact276S4DMEXZMQ (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (ℕ)))
private theorem factWJBQWV7TRFBY : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ))) :=
  have _h875 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h876 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNACS6WE5I6RT _ _ _ Shared00.factM35NSLEKYFDJ («conditional_rule.product-biconnected-factors» (X := (Circle)) (Y := (ℕ)))
private theorem factUDAHIP5PIDV4 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact2DLSVGBFGUA4 («conditional_rule.product-has-dispersion-point-factors» (X := (Circle)) (Y := (ℕ)))
private theorem factASBD66YWF7HU : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h881 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h882 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factE5O74DQ6ZXEW («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem factWX7BLYPN6JFJ : ¬(TotallyDisconnectedSpace ((Circle) × (ℕ))) :=
  have _h885 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h886 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSBM5QDAJRNIY («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact7K3AY7XKUGYJ : ¬(TotallySeparatedSpace ((Circle) × (ℕ))) :=
  have _h889 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h890 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact2NDWCT2EKYLX : ¬(ZeroDimensionalSpace ((Circle) × (ℕ))) :=
  have _h893 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h894 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem factULGFNL2ZRYT4 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ))) :=
  have _h897 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h898 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.product-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem factNWHPXPKB7KGL : ¬(DiscreteTopology ((Circle) × (ℕ))) :=
  have _h901 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMFBO3QBI4TO _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (ℕ)))
private theorem factROW6IZIK6U3A : ¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ))) :=
  have _h904 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h905 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNACS6WE5I6RT _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem factM2Y62M4NB5AR : TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ)) :=
  have _h908 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h909 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicQS2ZUSL6F4H4 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factYNCBYVREKFPJ Shared00.factHOXYCXMPGV2K Shared00.factUVHLNSEAZAAW («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact65TYQT2T73LS : ¬(ContractibleSpace ((Circle) × (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5BF4YIWU5KYP («conditional_rule.product-contractible» (X := (Circle)) (Y := (ℕ)))
private theorem fact4X27CNKZXGOJ : ¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact72L2FNRJHNBK : ¬(CompactSpace ((Circle) × (ℕ))) :=
  have _h916 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h917 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (Circle)) (Y := (ℕ)))
private theorem factSZHUU5NDDCQV : LocallyCompactSpace ((Circle) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factK6TBV6VPJPSI Shared00.factD6VHW4RVWGLK (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem factI52RTYYPCGUR : SigmaCompactSpace ((Circle) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factTEVRI4M5X6D6 Shared00.factSEID3ZHK6EUD (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (ℕ)))
private theorem factLOJM57XGAH72 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ))) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factK6VRVHNZ5WVX Shared00.factDT647Q4HHE2V («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem factUGHL3MBB37BZ : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factG3RFBMITES34 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (ℕ)))
private theorem fact6SRWBBCXR5QR : TopologyByExample.HomogeneousSpace ((Circle) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact3YBNUIIUYUH2 Shared00.factHGPMQ6ALBPPA (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem factIX7ABBL3TXDU : TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factO3ML7JGPAGWD Shared00.factDK2VU2T23QOX (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact2TTO5JSMXZKJ : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ)) :=
  propLogicH7Q3W3LMIXFU _ _ _ _ _ Shared00.factWA4Q7P5DOF7M Shared00.factRSWT63ZE73VV («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (ℕ)))
private theorem factGCCHTUARAVHR : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factUGFSLWTW37TR Shared00.factXOBO2ILNO2ST (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (ℕ)))
private theorem factRZSM6BOTE3AY : ¬(TopologyByExample.RigidSpace ((Circle) × (ℕ))) :=
  have _h936 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h937 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem factMJQWRKU64MQ6 : ¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder) :=
  have _h940 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h941 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factHX7DJF3KQS3K («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (ℕ)))
private theorem fact6E4JEFB22BIP : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ))) :=
  have _h944 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h945 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact34FNPVYI4EDS («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (ℕ)))
private theorem factS77EQSI6ERNP : RegularSpace ((Circle) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factF4RIIKJRLRUL Shared00.fact64RFBAA7DS3F (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (ℕ)))
private theorem factDFZPDIZL43KL : T1Space ((Circle) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factOVXCWNN4WN4W Shared00.factJLP57V5TYRIU (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (ℕ)))
private theorem fact77QZC7NLQIMD : TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ)) :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factI52RTYYPCGUR factS77EQSI6ERNP factDFZPDIZL43KL factM2Y62M4NB5AR (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (ℕ))))
private theorem factC7QZBZO7IPOY : TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ fact77QZC7NLQIMD (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (ℕ))))
private theorem factNLX5W4OSK5Z5 : TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factFSQKY2ONKWHO Shared00.factVHFYU5U3RL45 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (ℕ)))
private theorem fact7QTYUFEQVR5C : SecondCountableTopology ((Circle) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factZMIH2WLE7WN7 Shared00.factQKYQHGSQS6WJ (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem factNZ3BOMVZXAO4 : CompletelyNormalSpace ((Circle) × (ℕ)) :=
  have _h961 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicO42LYDPA36XR _ _ _ Shared00.factRSWT63ZE73VV Shared00.factSBD3ZWPS66YB («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (ℕ)))
private theorem factOETCYDTG5L7K : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ)) :=
  propLogic7TZYYRTXJ2KD _ _ _ _ fact7QTYUFEQVR5C factNZ3BOMVZXAO4 factNLX5W4OSK5Z5 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (ℕ))))
private theorem factPWBJGYBLFNJW : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factKXM4P5V2OUKI Shared00.factAYT723KE6FN7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (ℕ)))
private theorem factPH2ZG4TZFWOY : TopologicalSpace.SeparableSpace ((Circle) × (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factTGINRJEPPBZW Shared00.factDA5EWWZ2Q4L7 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact62DXRQJVNWLR : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h969 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h970 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factBRKCCUCUPDFM : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h973 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h974 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factHLSBVPK5UVSL : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factH4KS6F5EAQMA : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ fact62DXRQJVNWLR (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem factW2TGDWXSATB7 : T1Space ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact2BL7I3WPHVZ6 Shared00.factIVLTXHFEXM4G («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factUCBSXEJ2ZZKR : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.factU3N3TVTXNVRE Shared00.fact3XDCPFZ2Y5CU («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factF77IGQPUS6E7 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogicNDFIW4KYMVYV _ _ _ factW2TGDWXSATB7 factUCBSXEJ2ZZKR (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem factQF3J7PGCSNTE : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factNP27VFGVYMOH Shared00.factV6SRVIS74AII («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factNUOJNBCKBHKN : TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factV7XBV4C2KWCK Shared00.factZ3ROQCLJ63DT («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact4PY3QQ2OX5B6 : TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJBM57BVFZCP3 Shared00.factHLFWBCIC7ETO («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factNUSKE26A6UQB : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTIHFQXKXT73R Shared00.factI6M7N4X37LMJ («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factKKERPVQXSKTB : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact27UG7EEPEIYR : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factOA243YOBW5FG : TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factEMKLXKW74JXR Shared00.factVEAI6L7Z6URU («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factSTUOC5EHFYY3 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factRX3P67KREOVR Shared00.factHIGK3ZGWBAPV («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact7FIND2THAVNG : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factBRKCCUCUPDFM (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem factSVFTGJQUJRUM : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogicBTI3WTX5LYSO _ _ fact62DXRQJVNWLR (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem factDOHKXY5N624Q : ¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact74DUKL23YR3Z : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factQP7KOJUDHY2M : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factGDVZJFHLZIJ3 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factQFQJDAZWDCBI : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogic6HVVHUFGWDES _ _ _ Shared00.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factXA4BM4FOMYPZ : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  have _h1017 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1018 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicQWYIEXF7PNPU _ _ _ Shared00.factVKESGRVJNIVL Shared00.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factYTTVWHVMVOAO : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factXA4BM4FOMYPZ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem factLC6EXIOKUTSK : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factRHPS45AXKOVD Shared00.fact5HGB5JK5XPOU (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factANVF6HBGERHD : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogicHSOW4744KAQM _ _ factYTTVWHVMVOAO (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (Bool))))
private theorem factBX3PMUJODD7Q : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool))) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factCYLWDTJNGF3B : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKH3PD26I725J Shared00.factXPUREMU64WBM («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHJW65EAER72D : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1031 : (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) → (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) → (T1Space ((ℕ → ℕ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → ℕ) ⊕ (Bool)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) := h1
      let : SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool)) := h2
      let : T1Space ((ℕ → ℕ) ⊕ (Bool)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder)
    have h1028 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℕ) ⊕ (Bool))) (T1Space ((ℕ → ℕ) ⊕ (Bool))) (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) factNUSKE26A6UQB factCYLWDTJNGF3B factW2TGDWXSATB7 h1031
    exact h1028
private theorem fact3RWMLMEMHZFK : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factI6J5PHW6NQ4D Shared00.factUALHLJXZ5F6V («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factZIOSTQZKYCKI : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact37ECF7CLB6QH Shared00.fact5GHANZSUCI62 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factKJKCR7BZYROF : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFQWOGDOBUFFM Shared00.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factB3RR3CLXES3C : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factIVZVLOMIR6MT Shared00.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem fact2JX6PRMABPG4 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factODQBWEYKKRH5 Shared00.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factZQDBRRCKF7XB : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factBBYOC3E5WOK3 Shared00.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (Bool)))
private theorem factUT7N4N3IK6GH : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factS3AVZIU5ZFIB Shared00.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSADU7DVSWAMH : Nonempty (ℕ → ℝ) := by
  have h1048 : Nonempty (ℕ → ℝ) := inferInstance
  exact h1048
private theorem fact3XO4YPV5PBHR : ¬(PreconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1047 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1049 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXTPYIX4NOJ7A («conditional_rule.product-connected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factDW5PAQ56AGFQ : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1052 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1053 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact6HBVRYYHNB2Q («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factZ5RO3SXZQGPL : LocallyConnectedSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact276S4DMEXZMQ Shared00.factYSDKNFYBCRD7 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factN7WLAL6FUX3S : ¬(TopologyByExample.BiconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1058 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1059 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact46ZZDQRL7VW3 («conditional_rule.product-biconnected-factors» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factBG5CVHLG4R7T : ¬(TopologyByExample.HasDispersionPoint ((ℕ) × (ℕ → ℝ))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factVPPZLQ4ICURE («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factQ6DM4L2ONFPK : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1064 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1065 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact657U7IQ2QLBM («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factX6XAQUAGL2J7 : ¬(TotallyDisconnectedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1068 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1069 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factRDKRZTJ2HY2Q («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factQDJPTK2YFUZE : ¬(TotallySeparatedSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1072 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1073 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDEIWCVNVSXVX («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factOECV4IBLWCUC : ¬(ZeroDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1076 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1077 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEE4CLGCIJQKI («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factEZ2CEDYUEU3L : ¬(TopologyByExample.ScatteredSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1080 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1081 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact4IGG6PHLSY5T («conditional_rule.product-scattered» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factUKJDBQ576OBI : ¬(DiscreteTopology ((ℕ) × (ℕ → ℝ))) :=
  have _h1084 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMFBO3QBI4TO _ _ Shared00.factGETCK3A3F3AO («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact4YOOJIVEY4Y7 : ¬(TopologyByExample.PunctiformSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1087 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1088 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicJTINVRQPEKBV _ _ _ Shared00.factUQT4WQHMHBF4 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factJK7XWBTDWD33 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (ℕ → ℝ))) :=
  have _h1091 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1092 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact6MOU4W3U26MM («conditional_rule.product-has-countable-dispersion-set-factors» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factZQUYXT6LRLES : ¬(ContractibleSpace ((ℕ) × (ℕ → ℝ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4LFCQEDUHDVY («conditional_rule.product-contractible» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factBVDBLJASOLFT : ¬(TopologyByExample.FixedPointProperty ((ℕ) × (ℕ → ℝ))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact5MDG3442QGXJ («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factYU2JFHNMVDIV : ¬(CompactSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1099 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1100 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factUDFNAYI62JDV : ¬(LocallyCompactSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1103 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1104 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicJTINVRQPEKBV _ _ _ Shared00.factE2P7EWTN2AXP («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factIPU6YRUAWTZQ : ¬(SigmaCompactSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1107 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1108 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJRHNZX4R3UDF («conditional_rule.product-sigma-compact» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factFMETBTUQSCIG : TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.factSOL37IGTIBFZ («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factSKJVHJSRIQU4 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (ℕ → ℝ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZX7D25WDHOXT («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factO6QHRVHXZNXA : TopologyByExample.HomogeneousSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factHGPMQ6ALBPPA Shared00.factZV3LPOKLV3CB (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact4MJENP62OWCJ : TopologyByExample.BihomogeneousSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factDK2VU2T23QOX Shared00.factHHKDU5WUMUAB (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factJPILINBOP36C : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogicCW224JL2XRFV _ _ _ _ _ Shared00.factRSWT63ZE73VV Shared00.factN37GVEURTHEC («conditional_rule.product-discrete-cdh» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factVUHAC5REE4JB : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (ℕ → ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factXOBO2ILNO2ST Shared00.factI32JD5S6NSWH (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact454GRV7NZVLB : ¬(TopologyByExample.RigidSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1123 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1124 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicNACS6WE5I6RT _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3JEF2UBKUV3Q : ¬(∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) := by
  have h1127 : (LocallyConnectedSpace ((ℕ) × (ℕ → ℝ))) → (∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) → (LocallyCompactSpace ((ℕ) × (ℕ → ℝ))) := by
    clear * -
    let X : Type _ := (ℕ) × (ℕ → ℝ)
    intro h1 h2
    let : LocallyConnectedSpace ((ℕ) × (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace ((ℕ) × (ℕ → ℝ)))
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace ((ℕ) × (ℕ → ℝ)))
  have h1126 : ¬(∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) := propLogicNDFIW4KYMVYV (∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder) (LocallyCompactSpace ((ℕ) × (ℕ → ℝ))) (LocallyConnectedSpace ((ℕ) × (ℕ → ℝ))) factZ5RO3SXZQGPL factUDFNAYI62JDV h1127
  exact h1126
private theorem factEGLJKSN6HTY6 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ))) :=
  have _h1129 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1130 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact4QP3ZRXUPCXD («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factCGVPOBEPJA2V : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1133 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1134 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicJTINVRQPEKBV _ _ _ Shared00.factD5XVU5EQR2K5 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem fact32BCSRB62FZN : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1137 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1138 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact2KWUSGUXN3ZB («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factPF5LUZI6VMWD : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1141 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1142 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicJTINVRQPEKBV _ _ _ Shared00.factHJOR7KBBGYRF («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factHNAZIKSIMQGU : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (ℕ → ℝ))) :=
  have _h1145 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1146 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicJTINVRQPEKBV _ _ _ Shared00.factFZD5FG33RSJP («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factM5FJO74SCBS7 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factAYT723KE6FN7 Shared00.fact3J3KNAJMNSYU (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (ℕ → ℝ)))
private theorem factK2GBGIHGEBLQ : TopologicalSpace.SeparableSpace ((ℕ) × (ℕ → ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factDA5EWWZ2Q4L7 Shared00.factGUYY32KZSILW (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionPOIKX6ILNV4H : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := by
  have h1154 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := ⟨TopologyByExample.Spaces.HighDimDispersionPolishSpace.hasDispersionPoint.exists_point.choose⟩
  exact h1154
private theorem factUDUPY4RUDSR3 : ¬(PreconnectedSpace (spYEKAXAXDCEBP)) :=
  have _h1153 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1155 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factEUL2RD7B7BWZ : ¬(TopologyByExample.PathPreconnectedSpace (spYEKAXAXDCEBP)) :=
  have _h1158 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1159 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factUT2BU5EXFP4B : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := TopologyByExample.Spaces.HighDimDispersionPolishSpace.hasDispersionPoint
private theorem factXUBQB3HYE3Q4 : TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factUT2BU5EXFP4B (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factIZBGDEGWICXT : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := TopologyByExample.Spaces.HighDimDispersionPolishSpace.isCompletelyMetrizableSpace
private theorem factY34W2GGDTFUM : TopologyByExample.DieudonneCompleteSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2ONNXVYZFURY _ _ factIZBGDEGWICXT (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factW4FGJOAYAGYC : CompletelyRegularSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factY34W2GGDTFUM (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factSDLWBKD5LFEZ : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) := TopologyByExample.Spaces.HighDimDispersionPolishSpace.not_dimAtMostOneSpace
private theorem factPC5FROMTWHQS : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicBTI3WTX5LYSO _ _ factSDLWBKD5LFEZ (fun _ ↦ «conditional_rule.ultraconnected-implies-dim-at-most-one» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factTGPJR5DMEB3R : ¬(IndiscreteTopology TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicHSOW4744KAQM _ _ factPC5FROMTWHQS (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact6S4UBWLK3GEV : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factW4FGJOAYAGYC factTGPJR5DMEB3R (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factDT7IBS4KMMMQ : ¬(LocallyConnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factXUBQB3HYE3Q4 fact6S4UBWLK3GEV (fun _ _ ↦ «conditional_rule.biconnected-locally-connected-implies-strongly-connected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factVKBHLID3Q6KK : ¬(LocallyConnectedSpace (spYEKAXAXDCEBP)) :=
  propLogicFV2LFWBCLOWO _ _ _ factDT7IBS4KMMMQ («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factFBRNEML6ADID : ¬(TopologyByExample.BiconnectedSpace (spYEKAXAXDCEBP)) :=
  propLogicHSOW4744KAQM _ _ factUDUPY4RUDSR3 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spYEKAXAXDCEBP)))
private theorem factZGCDYZLAHADH : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2ONNXVYZFURY _ _ factIZBGDEGWICXT (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factMRKGXVV45BHH : T2Space TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2ONNXVYZFURY _ _ factZGCDYZLAHADH (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factN6ZDGKUWGE5O : T1Space TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMRKGXVV45BHH (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factTQZL2X6XFZKT : T1Space (spYEKAXAXDCEBP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOVXCWNN4WN4W factN6ZDGKUWGE5O («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact2F2WBE6VDOWN : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spYEKAXAXDCEBP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factE5O74DQ6ZXEW («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factCS75IVOKW343 : ¬(TopologyByExample.HasDispersionPoint (spYEKAXAXDCEBP)) :=
  propLogicNXLAYIACK4BU _ _ _ factTQZL2X6XFZKT fact2F2WBE6VDOWN (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spYEKAXAXDCEBP)))
private theorem factJHKGJAGK6KJZ : ¬(TotallyDisconnectedSpace (spYEKAXAXDCEBP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSBM5QDAJRNIY («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factAG3FMT6FKJYM : ¬(TotallySeparatedSpace (spYEKAXAXDCEBP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factODA55OK34ITW : ¬(ZeroDimensionalSpace (spYEKAXAXDCEBP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factIIEPDRQ4BOE4 : ¬(TopologyByExample.ScatteredSpace (spYEKAXAXDCEBP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factBCEQZFQ5VVWQ : ¬(DiscreteTopology (spYEKAXAXDCEBP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factMHGMVDFQ2V77 : ¬(TopologyByExample.PunctiformSpace (spYEKAXAXDCEBP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact2SHPUGEFVHBS : TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factUT2BU5EXFP4B (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factJXB5BVWSM2VM : TopologyByExample.HasCountableDispersionSet (spYEKAXAXDCEBP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYNCBYVREKFPJ fact2SHPUGEFVHBS («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact2GZU6GMTGTW2 : ¬(ContractibleSpace (spYEKAXAXDCEBP)) :=
  propLogicHSOW4744KAQM _ _ factEUL2RD7B7BWZ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spYEKAXAXDCEBP)))
private theorem fact5CAGYHXCHV62 : ¬(TopologyByExample.FixedPointProperty (spYEKAXAXDCEBP)) :=
  propLogicBTI3WTX5LYSO _ _ factUDUPY4RUDSR3 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spYEKAXAXDCEBP)))
private theorem factCOMAJ2AWFZP2 : ParacompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2ONNXVYZFURY _ _ factZGCDYZLAHADH (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factILFST4AAH3FU : NormalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factCOMAJ2AWFZP2 factMRKGXVV45BHH (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact3EIKHP5F2XCD : ¬(CompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicBXRAZSADRPGD _ _ _ _ factILFST4AAH3FU factXUBQB3HYE3Q4 fact6S4UBWLK3GEV (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factGPFN5PUFDFED : ¬(CompactSpace (spYEKAXAXDCEBP)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact3EIKHP5F2XCD («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact43EPYKT3FYCU : 4 ≤ Cardinal.mk TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogicDK4AZQL7P6IZ _ _ factSDLWBKD5LFEZ (fun h1 ↦ «conditional_rule.not-at-least-four-points-implies-dim-at-most-one» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) (h1 := h1))
private theorem factCHD4GBHA4HFH : 3 ≤ Cardinal.mk TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2ONNXVYZFURY _ _ fact43EPYKT3FYCU (fun h1 ↦ «conditional_rule.at-least-four-points-implies-at-least-three-points» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) (h1 := h1))
private theorem factJUXWQOLNG6B5 : ¬(Subsingleton TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic5WFBFOOQH3TN _ _ factCHD4GBHA4HFH (fun h1 ↦ «conditional_rule.at-least-three-points-implies-nontrivial» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) (h1 := h1))
private theorem factYSXXQMDSDVJK : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicVRXQJ3DJSTRX _ _ _ _ factMRKGXVV45BHH factXUBQB3HYE3Q4 factJUXWQOLNG6B5 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factDASPKNDSPDW6 : ¬(LocallyCompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicHSOW4744KAQM _ _ factYSXXQMDSDVJK (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factYOJNGYXRZHUD : ¬(LocallyCompactSpace (spYEKAXAXDCEBP)) :=
  propLogicFV2LFWBCLOWO _ _ _ factDASPKNDSPDW6 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factFBOTT4PXIO4B : RegularSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2ONNXVYZFURY _ _ factZGCDYZLAHADH (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factYXXCAKMNKHMV : TopologyByExample.PunctiformSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factMRKGXVV45BHH factXUBQB3HYE3Q4 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factXWXBHHKHE365 : PreconnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2ONNXVYZFURY _ _ factXUBQB3HYE3Q4 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact5WIJ3FAPIGDY : ¬(ZeroDimensionalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factXWXBHHKHE365 factTGPJR5DMEB3R (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factFQWZLBF5TIDZ : ¬(SigmaCompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicW22LHGFPTENF _ _ _ _ _ factFBOTT4PXIO4B factN6ZDGKUWGE5O factYXXCAKMNKHMV fact5WIJ3FAPIGDY (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factMF5QP2RADTCO : ¬(SigmaCompactSpace (spYEKAXAXDCEBP)) :=
  propLogicFV2LFWBCLOWO _ _ _ factFQWZLBF5TIDZ («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factQANTBPUHXL5X : ¬(TopologyByExample.NowhereLocallyCompactSpace (spYEKAXAXDCEBP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factK6VRVHNZ5WVX («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factKYNQ2HPYZCFK : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factXWXBHHKHE365 factN6ZDGKUWGE5O factJUXWQOLNG6B5 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factZ6XZVH5NVPO5 : ¬(TopologyByExample.HasIsolatedPoint (spYEKAXAXDCEBP)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factG3RFBMITES34 factKYNQ2HPYZCFK («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact4LWF375UERHS : ¬(TopologyByExample.HomogeneousSpace (spYEKAXAXDCEBP)) :=
  have _h1250 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1251 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicWRSDH7H7KJWP _ _ _ Shared00.factBAXPULWZJPXK factDT7IBS4KMMMQ («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact7FDQFWMI35QY : ¬(TopologyByExample.BihomogeneousSpace (spYEKAXAXDCEBP)) :=
  propLogicHSOW4744KAQM _ _ fact4LWF375UERHS (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spYEKAXAXDCEBP)))
private theorem factE3OVHZK5GM7U : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := TopologyByExample.Spaces.HighDimDispersionPolishSpace.separableSpace
private theorem factL4THXFO55OH5 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogicVWKSLQRFF7X5 _ _ _ _ _ factXWXBHHKHE365 factMRKGXVV45BHH factYXXCAKMNKHMV factJUXWQOLNG6B5 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) (h4 := h4))
private theorem factOZSS65CV76KG : SecondCountableTopology TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogicB6XQEAJICZUX _ _ _ factZGCDYZLAHADH factE3OVHZK5GM7U (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factVRPHP34BXSOS : BaireSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factIZBGDEGWICXT (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factRMUSVNFVNMQC : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicD64B6PB763CN _ _ _ _ factUT2BU5EXFP4B factN6ZDGKUWGE5O factJUXWQOLNG6B5 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factWLPRLU4MVYWB : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicQOILV35227B2 _ _ _ _ _ factXWXBHHKHE365 factOZSS65CV76KG factVRPHP34BXSOS factRMUSVNFVNMQC (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factDBTSOYLCO6XN : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spYEKAXAXDCEBP)) :=
  propLogicRYZR3Y7QGOGD _ _ _ _ _ _ _ _ _ _ Shared00.factTGINRJEPPBZW factE3OVHZK5GM7U Shared00.factK6TBV6VPJPSI factL4THXFO55OH5 factWLPRLU4MVYWB («conditional_rule.sum-lc-nlc-symmetry» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factFASG42IAOSAW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spYEKAXAXDCEBP)) :=
  propLogicHSOW4744KAQM _ _ fact7FDQFWMI35QY (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spYEKAXAXDCEBP)))
private theorem factEWVUGSSHCEAL : ¬(TopologyByExample.RigidSpace (spYEKAXAXDCEBP)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factDRHFJ37PDOA6 : SecondCountableTopology (spYEKAXAXDCEBP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZMIH2WLE7WN7 factOZSS65CV76KG («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factWO35G373KV4T : ¬(TopologyByExample.EmbeddableInRealLine (spYEKAXAXDCEBP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact34FNPVYI4EDS («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factU5H535UNJI7K : ¬(∃ o : LinearOrder (spYEKAXAXDCEBP), @OrderTopology (spYEKAXAXDCEBP) _ o.toPreorder) := by
  have h1276 : (SecondCountableTopology (spYEKAXAXDCEBP)) → (∃ o : LinearOrder (spYEKAXAXDCEBP), @OrderTopology (spYEKAXAXDCEBP) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spYEKAXAXDCEBP)) := by
    clear * -
    let X : Type _ := spYEKAXAXDCEBP
    intro h1 h2
    let : SecondCountableTopology (spYEKAXAXDCEBP) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spYEKAXAXDCEBP))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spYEKAXAXDCEBP))
  have h1271 : ¬(∃ o : LinearOrder (spYEKAXAXDCEBP), @OrderTopology (spYEKAXAXDCEBP) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spYEKAXAXDCEBP)) (∃ o : LinearOrder (spYEKAXAXDCEBP), @OrderTopology (spYEKAXAXDCEBP) _ o.toPreorder) (SecondCountableTopology (spYEKAXAXDCEBP)) factDRHFJ37PDOA6 factWO35G373KV4T h1276
  exact h1271
private theorem factKIF37Q7G2SZ4 : ¬(TopologyByExample.DimAtMostOneSpace (spYEKAXAXDCEBP)) :=
  propLogicFV2LFWBCLOWO _ _ _ factSDLWBKD5LFEZ («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factDGEXS4L2LZME : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) := TopologyByExample.Spaces.HighDimDispersionPolishSpace.not_weaklyInfiniteDimensional
private theorem fact3F6OWGNVUHEZ : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factILFST4AAH3FU factDGEXS4L2LZME (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factWVCERRW5EK6T : ¬(TopologyByExample.FiniteDimensionalSpace (spYEKAXAXDCEBP)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact3F6OWGNVUHEZ («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact6EZR3QKSA772 : PerfectlyNormalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogic2ONNXVYZFURY _ _ factZGCDYZLAHADH (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factGQ7JFZBU2Z5W : CompletelyNormalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact6EZR3QKSA772 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factRYHA32OGTJXM : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicAWLGMXG4S3EI _ _ _ _ factOZSS65CV76KG factGQ7JFZBU2Z5W factDGEXS4L2LZME (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact7L5Y723ZDLYU : ¬(TopologyByExample.CountableDimensionalSpace (spYEKAXAXDCEBP)) :=
  propLogicFV2LFWBCLOWO _ _ _ factRYHA32OGTJXM («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factE6SXS36JGJYY : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spYEKAXAXDCEBP)) :=
  propLogicFV2LFWBCLOWO _ _ _ factDGEXS4L2LZME («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factRM6FLKN2ES6N : TopologicalSpace.IsCompletelyMetrizableSpace (spYEKAXAXDCEBP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKXM4P5V2OUKI factIZBGDEGWICXT («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factQMJKFC3RN7QG : TopologicalSpace.SeparableSpace (spYEKAXAXDCEBP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTGINRJEPPBZW factE3OVHZK5GM7U («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact35KPN5J7V22H : ¬(PreconnectedSpace (spNTNKUNM5ZD6Z)) :=
  have _h1298 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1299 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factZVWYEGJ642MB : ¬(TopologyByExample.PathPreconnectedSpace (spNTNKUNM5ZD6Z)) :=
  have _h1302 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1303 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factI4235PVDBNUR : ¬(LocallyConnectedSpace (spNTNKUNM5ZD6Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact5YXJL3A5YVIU : ¬(TopologyByExample.BiconnectedSpace (spNTNKUNM5ZD6Z)) :=
  propLogicHSOW4744KAQM _ _ fact35KPN5J7V22H (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spNTNKUNM5ZD6Z)))
private theorem fact425MSCMC2POG : ¬(TopologyByExample.HasDispersionPoint (spNTNKUNM5ZD6Z)) :=
  propLogicBTI3WTX5LYSO _ _ fact5YXJL3A5YVIU (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spNTNKUNM5ZD6Z)))
private theorem factS2UK6KNLVSWC : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factXUBQB3HYE3Q4 factMRKGXVV45BHH (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact34V373TTP56Z : TopologyByExample.TotallyPathDisconnectedSpace (spNTNKUNM5ZD6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJENTAEOU43NR factS2UK6KNLVSWC («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact222LCCGFQUB5 : ¬(TopologyByExample.GeneralizedOrderedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicBTI3WTX5LYSO _ _ factSDLWBKD5LFEZ (fun _ ↦ «conditional_rule.go-space-implies-dim-at-most-one» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factN6S2XBE6PTVZ : ¬(∃ o : LinearOrder TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space, @OrderTopology TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space _ o.toPreorder) := by
  have h1321 : (∃ o : LinearOrder TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space, @OrderTopology TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)
    | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)
  have h1318 : ¬(∃ o : LinearOrder TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space, @OrderTopology TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space _ o.toPreorder) := propLogicBTI3WTX5LYSO (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) (∃ o : LinearOrder TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space, @OrderTopology TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space _ o.toPreorder) fact222LCCGFQUB5 h1321
  exact h1318
private theorem factKI3EZU2ZLVQE : ¬(DiscreteTopology TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicHSOW4744KAQM _ _ factN6S2XBE6PTVZ (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factKO3RCCBY2Z3B : ¬(TotallyDisconnectedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factXWXBHHKHE365 factKI3EZU2ZLVQE (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact4AAVS2G7S7U7 : ¬(TotallyDisconnectedSpace (spNTNKUNM5ZD6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ factKO3RCCBY2Z3B («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factKFUDGY2AYM3P : ¬(TotallySeparatedSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicBTI3WTX5LYSO _ _ factKO3RCCBY2Z3B (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factYT5K7NFXQGJK : ¬(TotallySeparatedSpace (spNTNKUNM5ZD6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ factKFUDGY2AYM3P («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact2OMM7YJPV4LC : ¬(ZeroDimensionalSpace (spNTNKUNM5ZD6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ fact5WIJ3FAPIGDY («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factTX6EJI5Q35F3 : ¬(TopologyByExample.ScatteredSpace (spNTNKUNM5ZD6Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factXRWS66SWNMQN : ¬(DiscreteTopology (spNTNKUNM5ZD6Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factHJK7ST3XEYVY : TopologyByExample.PunctiformSpace (spNTNKUNM5ZD6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factY2RQGTUFGCS6 factYXXCAKMNKHMV («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factFYEYUX2XWHLW : TopologyByExample.HasCountableDispersionSet (spNTNKUNM5ZD6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOILS73XWGSG5 fact2SHPUGEFVHBS («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factLOIPPHL7Q4HF : ¬(ContractibleSpace (spNTNKUNM5ZD6Z)) :=
  propLogicHSOW4744KAQM _ _ factZVWYEGJ642MB (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spNTNKUNM5ZD6Z)))
private theorem fact5QV5FXUVWZ3Q : ¬(TopologyByExample.FixedPointProperty (spNTNKUNM5ZD6Z)) :=
  propLogicBTI3WTX5LYSO _ _ fact35KPN5J7V22H (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spNTNKUNM5ZD6Z)))
private theorem fact6LK7FODDIPVU : ¬(CompactSpace (spNTNKUNM5ZD6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3EIKHP5F2XCD («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factUNRBKMVNGVF7 : ¬(LocallyCompactSpace (spNTNKUNM5ZD6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ factDASPKNDSPDW6 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact5VH3THWAETO3 : ¬(SigmaCompactSpace (spNTNKUNM5ZD6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ factFQWZLBF5TIDZ («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factKABT4S7BUX3M : ¬(TopologyByExample.NowhereLocallyCompactSpace (spNTNKUNM5ZD6Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factPVMALTHBFRK4 : ¬(TopologyByExample.HasIsolatedPoint (spNTNKUNM5ZD6Z)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.fact3U4CR55TYHCD factKYNQ2HPYZCFK («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factHBCLQ3EBNZJH : ¬(TopologyByExample.HomogeneousSpace (spNTNKUNM5ZD6Z)) :=
  have _h1354 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1355 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared00.factY4JKAKQJQ4AV factKO3RCCBY2Z3B («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact7YLVJAVF6JO5 : ¬(TopologyByExample.BihomogeneousSpace (spNTNKUNM5ZD6Z)) :=
  propLogicHSOW4744KAQM _ _ factHBCLQ3EBNZJH (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spNTNKUNM5ZD6Z)))
private theorem factGKUWIXPLOYAJ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spNTNKUNM5ZD6Z)) :=
  propLogicEMPK6NSFJ7RF _ _ _ _ _ _ _ _ _ _ Shared00.factK6ZP6FDQYJS2 factE3OVHZK5GM7U Shared00.factTTOL2UZI6OBG factL4THXFO55OH5 factWLPRLU4MVYWB («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact7SDNG66MSXQB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spNTNKUNM5ZD6Z)) :=
  propLogicHSOW4744KAQM _ _ fact7YLVJAVF6JO5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spNTNKUNM5ZD6Z)))
private theorem factL6IFVNDDWFRX : ¬(TopologyByExample.RigidSpace (spNTNKUNM5ZD6Z)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact6SKIT4DOFYAK : SecondCountableTopology (spNTNKUNM5ZD6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factBT7MKTLRPNFQ factOZSS65CV76KG («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factZ66TATHD64A7 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicBTI3WTX5LYSO _ _ factSDLWBKD5LFEZ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factPXMLV4OTOC5A : ¬(TopologyByExample.EmbeddableInRealLine (spNTNKUNM5ZD6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ factZ66TATHD64A7 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6JHENE63Y77Y : ¬(∃ o : LinearOrder (spNTNKUNM5ZD6Z), @OrderTopology (spNTNKUNM5ZD6Z) _ o.toPreorder) := by
  have h1372 : (SecondCountableTopology (spNTNKUNM5ZD6Z)) → (∃ o : LinearOrder (spNTNKUNM5ZD6Z), @OrderTopology (spNTNKUNM5ZD6Z) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spNTNKUNM5ZD6Z)) := by
    clear * -
    let X : Type _ := spNTNKUNM5ZD6Z
    intro h1 h2
    let : SecondCountableTopology (spNTNKUNM5ZD6Z) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spNTNKUNM5ZD6Z))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spNTNKUNM5ZD6Z))
  have h1365 : ¬(∃ o : LinearOrder (spNTNKUNM5ZD6Z), @OrderTopology (spNTNKUNM5ZD6Z) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spNTNKUNM5ZD6Z)) (∃ o : LinearOrder (spNTNKUNM5ZD6Z), @OrderTopology (spNTNKUNM5ZD6Z) _ o.toPreorder) (SecondCountableTopology (spNTNKUNM5ZD6Z)) fact6SKIT4DOFYAK factPXMLV4OTOC5A h1372
  exact h1365
private theorem factLDKL3OTBYI56 : ¬(TopologyByExample.DimAtMostOneSpace (spNTNKUNM5ZD6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ factSDLWBKD5LFEZ («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact4EIW5SJPCINX : ¬(TopologyByExample.FiniteDimensionalSpace (spNTNKUNM5ZD6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3F6OWGNVUHEZ («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factELMDTNX7VNLN : ¬(TopologyByExample.CountableDimensionalSpace (spNTNKUNM5ZD6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ factRYHA32OGTJXM («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factQC4QR4BHOZOR : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spNTNKUNM5ZD6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ factDGEXS4L2LZME («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factQ2UPBRZYUUB2 : TopologicalSpace.IsCompletelyMetrizableSpace (spNTNKUNM5ZD6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factF3TXXHE7LFMZ factIZBGDEGWICXT («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factNWAPHZ66AY6B : TopologicalSpace.SeparableSpace (spNTNKUNM5ZD6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factK6ZP6FDQYJS2 factE3OVHZK5GM7U («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYO4W6OLHZPDY : Nonempty (OnePoint ℕ) := by
  have h1388 : Nonempty (OnePoint ℕ) := inferInstance
  exact h1388
private theorem factZB3CNZBP7A7U : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h1387 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1389 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicLPSBYM6D73SM _ _ _ Shared00.factXTPYIX4NOJ7A («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition35K5G4BI2PVC : Nonempty (ℕ × OnePoint ℕ) := by
  have h1392 : Nonempty ℕ := conditionA2PR2OKYK3HD
  let : Nonempty ℕ := h1392
  have h1393 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  let : Nonempty (OnePoint ℕ) := h1393
  have h1391 : Nonempty (ℕ × OnePoint ℕ) := inferInstance
  exact h1391
private theorem factBVCUBHYNTRYY : ¬(PreconnectedSpace (spZLIJ453VH3QD)) :=
  have _h1394 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1395 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogic6LDRQV7FJAA5 _ _ _ factZB3CNZBP7A7U («conditional_rule.product-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factWMFH4AEPG2D6 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h1399 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1400 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicLPSBYM6D73SM _ _ _ Shared00.fact6HBVRYYHNB2Q («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factUSFH3XRYOVS5 : ¬(TopologyByExample.PathPreconnectedSpace (spZLIJ453VH3QD)) :=
  have _h1402 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1403 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogic6LDRQV7FJAA5 _ _ _ factWMFH4AEPG2D6 («conditional_rule.product-path-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factVPLAAKWJO67M : ZeroDimensionalSpace (OnePoint ℕ) :=
  propLogicVSDGXN4GWEPC _ _ _ Shared00.factBDRKDOJASCVW Shared00.factCB4WWIUZAGXW («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem factRIOATYKJ23KW : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factYH63BDNP45YY («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (ℕ)))
private theorem factKE7NWQH5YH4U : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem factMPGJMDRECSKY : ¬(LocallyPathConnectedSpace (OnePoint ℕ)) :=
  propLogic7P4VMALEVM6E _ _ _ factRIOATYKJ23KW factKE7NWQH5YH4U (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint ℕ)))
private theorem factQ6OVP5UW4C3O : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factVPLAAKWJO67M factMPGJMDRECSKY (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (OnePoint ℕ)))
private theorem factB6ZIFGLAGZ5V : ¬(LocallyConnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h1417 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1418 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogic7WTFSRG6QWBW _ _ _ factQ6OVP5UW4C3O («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factAAX77I4D7F5P : ¬(LocallyConnectedSpace (spZLIJ453VH3QD)) :=
  have _h1420 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1421 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogic6LDRQV7FJAA5 _ _ _ factB6ZIFGLAGZ5V («conditional_rule.product-locally-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factWWRZYPB7CWLB : ¬(TopologyByExample.BiconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h1425 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1426 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.fact46ZZDQRL7VW3 («conditional_rule.product-biconnected-factors» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factCD77Q3XK6DX3 : ¬(TopologyByExample.BiconnectedSpace (spZLIJ453VH3QD)) :=
  have _h1428 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1429 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicAQEP42RROULG _ _ _ factWWRZYPB7CWLB («conditional_rule.product-biconnected-factors» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factH3JAO2Q7MQJX : ¬(TopologyByExample.HasDispersionPoint (ℕ × OnePoint ℕ)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.factVPPZLQ4ICURE («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factFHX2PHI3YPWQ : ¬(TopologyByExample.HasDispersionPoint (spZLIJ453VH3QD)) :=
  propLogicAQEP42RROULG _ _ _ factH3JAO2Q7MQJX («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factKD2KDXNWNKB5 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factYH63BDNP45YY factRIOATYKJ23KW (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factRETSNX2DTV3N : TopologyByExample.TotallyPathDisconnectedSpace (spZLIJ453VH3QD) :=
  propLogicZ5QG5UVBVFQI _ _ _ factKD2KDXNWNKB5 factS2UK6KNLVSWC (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factUPCFYPBDGDTS : ¬(TotallyDisconnectedSpace (spZLIJ453VH3QD)) :=
  have _h1440 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1441 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicEORSNBC7IGRK _ _ _ factKO3RCCBY2Z3B («conditional_rule.product-totally-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact4V6JIFEQSHRL : ¬(TotallySeparatedSpace (spZLIJ453VH3QD)) :=
  have _h1444 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1445 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicEORSNBC7IGRK _ _ _ factKFUDGY2AYM3P («conditional_rule.product-totally-separated» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact2UL26JBVZIGV : ¬(ZeroDimensionalSpace (spZLIJ453VH3QD)) :=
  have _h1448 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1449 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicEORSNBC7IGRK _ _ _ fact5WIJ3FAPIGDY («conditional_rule.product-zero-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact5U2G4YCWPWHJ : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factZGCDYZLAHADH fact5WIJ3FAPIGDY (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factB7EOM5SM5J7W : ¬(TopologyByExample.ScatteredSpace (spZLIJ453VH3QD)) :=
  have _h1454 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1455 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicEORSNBC7IGRK _ _ _ fact5U2G4YCWPWHJ («conditional_rule.product-scattered» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factGCM5ISQDUGI5 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h1459 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicAHLBXSEGHYIE _ _ factKE7NWQH5YH4U («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factITSV5A45ALWJ : ¬(DiscreteTopology (spZLIJ453VH3QD)) :=
  have _h1461 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicFMFBO3QBI4TO _ _ factGCM5ISQDUGI5 («conditional_rule.product-discrete-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact6TTNLTE7KU5N : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factJY2G4VY62ZXB («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem factLEYTNCXV3O3B : T1Space (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factJLP57V5TYRIU («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem factCKAFGZPMHUHI : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogicVXPYTCAQVOBL _ _ _ fact6TTNLTE7KU5N factLEYTNCXV3O3B (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
private theorem factULEMQRXJHQMM : TopologyByExample.PunctiformSpace (OnePoint ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factCKAFGZPMHUHI (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint ℕ)))
private theorem factPGKGM6BUP4AX : TopologyByExample.PunctiformSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factNHG6CL5TYFXT factULEMQRXJHQMM (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact6URROOJJN25T : TopologyByExample.PunctiformSpace (spZLIJ453VH3QD) :=
  propLogicZ5QG5UVBVFQI _ _ _ factPGKGM6BUP4AX factYXXCAKMNKHMV (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factLN4ZG2CI54LS : Countable (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factHOXYCXMPGV2K («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem factRTTNVUDONCGZ : Countable (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factHOXYCXMPGV2K factLN4ZG2CI54LS (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factIBDRQIKXXKRL : TotallyDisconnectedSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factUVHLNSEAZAAW factCKAFGZPMHUHI (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factXXG2XISWXF3U : TopologyByExample.HasCountableDispersionSet (spZLIJ453VH3QD) :=
  have _h1482 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1483 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicGUUBEVDADQQW _ _ _ _ _ _ _ _ _ _ _ _ _ factRTTNVUDONCGZ factIBDRQIKXXKRL fact2SHPUGEFVHBS («conditional_rule.product-cds-polish-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact7VZXF2HPWKXL : ¬(ContractibleSpace (ℕ × OnePoint ℕ)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.fact4LFCQEDUHDVY («conditional_rule.product-contractible» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factOEBYPLZU6V27 : ¬(ContractibleSpace (spZLIJ453VH3QD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact7VZXF2HPWKXL («conditional_rule.product-contractible» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact4XUE4IRHSWRR : ¬(TopologyByExample.FixedPointProperty (ℕ × OnePoint ℕ)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.fact5MDG3442QGXJ («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact3Z5UOJX2NZH3 : ¬(TopologyByExample.FixedPointProperty (spZLIJ453VH3QD)) :=
  propLogicAQEP42RROULG _ _ _ fact4XUE4IRHSWRR («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factEALFXD5NEGMN : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h1495 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1496 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicLPSBYM6D73SM _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factLJ77QLUR2J2X : ¬(CompactSpace (spZLIJ453VH3QD)) :=
  have _h1498 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1499 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogic6LDRQV7FJAA5 _ _ _ factEALFXD5NEGMN («conditional_rule.product-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factF2DZGN27R3CB : ¬(LocallyCompactSpace (spZLIJ453VH3QD)) :=
  have _h1502 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1503 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicYVBQRYXDBRBZ _ _ _ factDASPKNDSPDW6 («conditional_rule.product-locally-compact-factors» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact63FJZ3SP4YCU : ¬(SigmaCompactSpace (spZLIJ453VH3QD)) :=
  have _h1506 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1507 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicEORSNBC7IGRK _ _ _ factFQWZLBF5TIDZ («conditional_rule.product-sigma-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factUHKJ73DWR7AL : TopologyByExample.NowhereLocallyCompactSpace (spZLIJ453VH3QD) :=
  propLogic6HVVHUFGWDES _ _ _ factL4THXFO55OH5 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factDTZS6AMAFH4T : ¬(TopologyByExample.HasIsolatedPoint (spZLIJ453VH3QD)) :=
  propLogicEORSNBC7IGRK _ _ _ factKYNQ2HPYZCFK («conditional_rule.product-has-isolated-point» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factIXRV7GE75SQP : ¬(TopologyByExample.HomogeneousSpace (spZLIJ453VH3QD)) :=
  have _h1514 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1515 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicS3VQRUU4ERYS _ _ _ _ _ _ _ _ _ _ _ _ factIBDRQIKXXKRL factXWXBHHKHE365 factRMUSVNFVNMQC («conditional_rule.product-td-connected-symmetry» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factPRMLUATP2SZ6 : ¬(TopologyByExample.BihomogeneousSpace (spZLIJ453VH3QD)) :=
  propLogicHSOW4744KAQM _ _ factIXRV7GE75SQP (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spZLIJ453VH3QD)))
private theorem fact3ZNVC56V2Y27 : TopologicalSpace.SeparableSpace (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factDA5EWWZ2Q4L7 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact7UGBBLVBYPAB : TopologicalSpace.SeparableSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factDA5EWWZ2Q4L7 fact3ZNVC56V2Y27 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factLKQFFCBKVDEJ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spZLIJ453VH3QD)) :=
  have _h1524 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1525 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicKNIQEDNPRVKS _ _ _ _ _ _ _ _ _ _ _ _ factIBDRQIKXXKRL fact7UGBBLVBYPAB factXWXBHHKHE365 factOZSS65CV76KG factRMUSVNFVNMQC («conditional_rule.product-td-connected-symmetry» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factLHIZG6P57DY4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZLIJ453VH3QD)) :=
  propLogicHSOW4744KAQM _ _ factPRMLUATP2SZ6 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spZLIJ453VH3QD)))
private theorem factB57HOVINYIEO : ¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ)) :=
  have _h1531 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1532 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factC5FV5XDNJTF5 : ¬(TopologyByExample.RigidSpace (spZLIJ453VH3QD)) :=
  have _h1534 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1535 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicAQEP42RROULG _ _ _ factB57HOVINYIEO («conditional_rule.product-rigid-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factFRIZUOMV3AWQ : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic5NROYUJ75XQI _ _ _ _ _ _ _ _ Shared00.factRSWT63ZE73VV Shared00.factHOXYCXMPGV2K («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem factO2W4VYGXXUK7 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic2ONNXVYZFURY _ _ factFRIZUOMV3AWQ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem factIUSZZPVZLBLT : SecondCountableTopology (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factQKYQHGSQS6WJ factO2W4VYGXXUK7 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factCD4S5N7QUEEL : SecondCountableTopology (spZLIJ453VH3QD) :=
  propLogicZ5QG5UVBVFQI _ _ _ factIUSZZPVZLBLT factOZSS65CV76KG (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact7OCOKCDEC3JM : ¬(TopologyByExample.EmbeddableInRealLine (spZLIJ453VH3QD)) :=
  have _h1547 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1548 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicYVBQRYXDBRBZ _ _ _ factZ66TATHD64A7 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX5G7DC72WEFQ : ¬(∃ o : LinearOrder (spZLIJ453VH3QD), @OrderTopology (spZLIJ453VH3QD) _ o.toPreorder) := by
  have h1550 : (SecondCountableTopology (spZLIJ453VH3QD)) → (∃ o : LinearOrder (spZLIJ453VH3QD), @OrderTopology (spZLIJ453VH3QD) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spZLIJ453VH3QD)) := by
    clear * -
    let X : Type _ := spZLIJ453VH3QD
    intro h1 h2
    let : SecondCountableTopology (spZLIJ453VH3QD) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spZLIJ453VH3QD))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spZLIJ453VH3QD))
  have h1537 : ¬(∃ o : LinearOrder (spZLIJ453VH3QD), @OrderTopology (spZLIJ453VH3QD) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spZLIJ453VH3QD)) (∃ o : LinearOrder (spZLIJ453VH3QD), @OrderTopology (spZLIJ453VH3QD) _ o.toPreorder) (SecondCountableTopology (spZLIJ453VH3QD)) factCD4S5N7QUEEL fact7OCOKCDEC3JM h1550
  exact h1537
private theorem factFL37MWCFTA7K : ¬(TopologyByExample.DimAtMostOneSpace (spZLIJ453VH3QD)) :=
  have _h1552 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1553 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicYVBQRYXDBRBZ _ _ _ factSDLWBKD5LFEZ («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem fact6JRAXYEXBQCJ : ¬(TopologyByExample.FiniteDimensionalSpace (spZLIJ453VH3QD)) :=
  have _h1556 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1557 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicYVBQRYXDBRBZ _ _ _ fact3F6OWGNVUHEZ («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factPE2MNI3RX3F5 : ¬(TopologyByExample.CountableDimensionalSpace (spZLIJ453VH3QD)) :=
  have _h1560 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1561 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicYVBQRYXDBRBZ _ _ _ factRYHA32OGTJXM («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factPZXZFVB63LRW : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spZLIJ453VH3QD)) :=
  have _h1564 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1565 : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := conditionPOIKX6ILNV4H
  propLogicYVBQRYXDBRBZ _ _ _ factDGEXS4L2LZME («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factZGA4XCTFDWJT : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic2ONNXVYZFURY _ _ factFRIZUOMV3AWQ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint ℕ)))
private theorem factZZIFOKLGS7S3 : CompactSpace (OnePoint ℕ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem factCRZGMKNFOZME : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic2ONNXVYZFURY _ _ factZZIFOKLGS7S3 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
private theorem factRHPDGPM6B4KQ : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint ℕ) :=
  propLogicNA4FZDH3CX7X _ _ _ factZGA4XCTFDWJT factCRZGMKNFOZME (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint ℕ)))
private theorem factAZSG2AKP6HRF : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factAYT723KE6FN7 factRHPDGPM6B4KQ (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factPWYZKORLZSGT : TopologicalSpace.IsCompletelyMetrizableSpace (spZLIJ453VH3QD) :=
  propLogicZ5QG5UVBVFQI _ _ _ factAZSG2AKP6HRF factIZBGDEGWICXT (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
private theorem factOKXRBTTK7BSP : TopologicalSpace.SeparableSpace (spZLIJ453VH3QD) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact7UGBBLVBYPAB factE3OVHZK5GM7U (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionXGVDK7UZ52P5 : Nonempty TopologyByExample.FiniteRSW.SumSpace := by
  have h1583 : Nonempty TopologyByExample.FiniteRSW.SumSpace := inferInstance
  exact h1583
private theorem factXQ2XREXBGRPO : ¬(PreconnectedSpace (spLNXNAMC7RJAF)) :=
  have _h1582 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1584 : Nonempty TopologyByExample.FiniteRSW.SumSpace := conditionXGVDK7UZ52P5
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factVHWGNEZBYOV7 : ¬(TopologyByExample.PathPreconnectedSpace (spLNXNAMC7RJAF)) :=
  have _h1587 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1588 : Nonempty TopologyByExample.FiniteRSW.SumSpace := conditionXGVDK7UZ52P5
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factRGM5GGXP6AQY : ¬(LocallyConnectedSpace (spLNXNAMC7RJAF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factB6ZIFGLAGZ5V («conditional_rule.sum-locally-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factWONDKMGPWYGT : ¬(TopologyByExample.BiconnectedSpace (spLNXNAMC7RJAF)) :=
  propLogicHSOW4744KAQM _ _ factXQ2XREXBGRPO (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spLNXNAMC7RJAF)))
private theorem factA4LVEBXEWMVL : ¬(TopologyByExample.HasDispersionPoint (spLNXNAMC7RJAF)) :=
  propLogicBTI3WTX5LYSO _ _ factWONDKMGPWYGT (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spLNXNAMC7RJAF)))
private theorem factPUF76SVKRTPY : TotallySeparatedSpace TopologyByExample.FiniteRSW.SumSpace := TopologyByExample.FiniteRSW.sum_totallySeparated
private theorem factKWB7YE2BOKRU : TotallyDisconnectedSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factPUF76SVKRTPY (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factCPVL2H336QXE : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic2ONNXVYZFURY _ _ factKWB7YE2BOKRU (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factXTOLE6LAYIWP : TopologyByExample.TotallyPathDisconnectedSpace (spLNXNAMC7RJAF) :=
  propLogicWZFWVUAVDWQS _ _ _ factKD2KDXNWNKB5 factCPVL2H336QXE («conditional_rule.sum-totally-path-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factLXVY7RTUUVJ7 : TotallyDisconnectedSpace (spLNXNAMC7RJAF) :=
  propLogicWZFWVUAVDWQS _ _ _ factIBDRQIKXXKRL factKWB7YE2BOKRU («conditional_rule.sum-totally-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factI5XKYE2TLSHR : T0Space (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ Shared00.fact653MRF5ZY6ZJ («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem factS7PIY6BQBY4J : TotallySeparatedSpace (OnePoint ℕ) :=
  propLogicILAKSUV5ZV37 _ _ _ factVPLAAKWJO67M factI5XKYE2TLSHR (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint ℕ)))
private theorem factV4G4VOULASSG : TotallySeparatedSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factELKY6ICUKC7W factS7PIY6BQBY4J (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factIQ65O7BIBEUL : TotallySeparatedSpace (spLNXNAMC7RJAF) :=
  propLogicWZFWVUAVDWQS _ _ _ factV4G4VOULASSG factPUF76SVKRTPY («conditional_rule.sum-totally-separated» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factB64VTBPF3YCH : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.FiniteRSW.SumSpace := inferInstance
private theorem factA6DCQXG5ZJYY : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic2ONNXVYZFURY _ _ factB64VTBPF3YCH (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact6NSNZDBIQ7EP : TopologicalSpace.SeparableSpace TopologyByExample.FiniteRSW.SumSpace := inferInstance
private theorem fact47G6OUZFRQCD : SecondCountableTopology TopologyByExample.FiniteRSW.SumSpace :=
  propLogicB6XQEAJICZUX _ _ _ factA6DCQXG5ZJYY fact6NSNZDBIQ7EP (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factB7X5GOQK6VLU : T2Space TopologyByExample.FiniteRSW.SumSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factPUF76SVKRTPY (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factADOK47YR2HQS : T1Space TopologyByExample.FiniteRSW.SumSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factB7X5GOQK6VLU (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factIXKJ6G6ZHIKX : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.FiniteRSW.SumSpace) := TopologyByExample.FiniteRSW.not_finiteDimensional
private theorem factTCS5WHIUGTPN : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.FiniteRSW.SumSpace) :=
  propLogicHSOW4744KAQM _ _ factIXKJ6G6ZHIKX (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factZ77RLXNC6Y33 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteRSW.SumSpace) :=
  propLogicBTI3WTX5LYSO _ _ factTCS5WHIUGTPN (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factQHIJEYOQ3MP5 : ¬(ZeroDimensionalSpace TopologyByExample.FiniteRSW.SumSpace) :=
  propLogicUUQU4HMOJRAE _ _ _ _ fact47G6OUZFRQCD factADOK47YR2HQS factZ77RLXNC6Y33 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factVEPL2FS377IO : ¬(ZeroDimensionalSpace (spLNXNAMC7RJAF)) :=
  propLogicEORSNBC7IGRK _ _ _ factQHIJEYOQ3MP5 («conditional_rule.sum-zero-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factFTTNMF73CVGO : RegularSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic2ONNXVYZFURY _ _ factA6DCQXG5ZJYY (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factXPGX6A5RNTDN : TopologyByExample.HasCountableDispersionSet TopologyByExample.FiniteRSW.SumSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factKWB7YE2BOKRU (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factVVFFDTVBTPCZ : ¬(SigmaCompactSpace TopologyByExample.FiniteRSW.SumSpace) :=
  propLogicKBPEVZPWZZDW _ _ _ _ _ factFTTNMF73CVGO factADOK47YR2HQS factXPGX6A5RNTDN factTCS5WHIUGTPN (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factW55AXXBEUWZF : ¬(TopologyByExample.ScatteredSpace TopologyByExample.FiniteRSW.SumSpace) :=
  propLogicNXLAYIACK4BU _ _ _ fact47G6OUZFRQCD factVVFFDTVBTPCZ (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factULVPFJ6MTG2W : ¬(TopologyByExample.ScatteredSpace (spLNXNAMC7RJAF)) :=
  propLogicEORSNBC7IGRK _ _ _ factW55AXXBEUWZF («conditional_rule.sum-scattered» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factR3HIQ2NRL2PI : ¬(DiscreteTopology (spLNXNAMC7RJAF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factGCM5ISQDUGI5 («conditional_rule.sum-discrete» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factQJYCMV7OXZYU : TopologyByExample.PunctiformSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factKWB7YE2BOKRU (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factYEIQ2H7L2E7E : TopologyByExample.PunctiformSpace (spLNXNAMC7RJAF) :=
  propLogicWZFWVUAVDWQS _ _ _ factPGKGM6BUP4AX factQJYCMV7OXZYU («conditional_rule.sum-punctiform» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factGN6S64C7RN23 : TopologyByExample.HasCountableDispersionSet (OnePoint ℕ) :=
  propLogic5FNOLVT54PNP _ _ _ _ _ _ _ _ Shared00.factMFQIINNMXBMT («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem factFGDDT4ZYAZ7O : TopologyByExample.HasCountableDispersionSet (ℕ × OnePoint ℕ) :=
  have _h1648 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1649 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogic3E46LSOS32MX _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factHOXYCXMPGV2K Shared00.factUVHLNSEAZAAW factGN6S64C7RN23 («conditional_rule.product-cds-polish-clauses» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factH4KTBJY57QHH : TopologyByExample.HasCountableDispersionSet (spLNXNAMC7RJAF) :=
  propLogicWZFWVUAVDWQS _ _ _ factFGDDT4ZYAZ7O factXPGX6A5RNTDN («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factFHJTSE5NT6MT : ¬(ContractibleSpace (spLNXNAMC7RJAF)) :=
  propLogicHSOW4744KAQM _ _ factVHWGNEZBYOV7 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spLNXNAMC7RJAF)))
private theorem factC27RBM3NJ3QD : ¬(TopologyByExample.FixedPointProperty (spLNXNAMC7RJAF)) :=
  propLogicBTI3WTX5LYSO _ _ factXQ2XREXBGRPO (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spLNXNAMC7RJAF)))
private theorem factFWKMW2FSFLK2 : ¬(CompactSpace (spLNXNAMC7RJAF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factEALFXD5NEGMN («conditional_rule.sum-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factTDAVCORM2ILX : LindelofSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogicOVQ5B3QYRHE2 _ _ fact47G6OUZFRQCD (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factS2U45Y4EACOR : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteRSW.SumSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ factTDAVCORM2ILX factVVFFDTVBTPCZ (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factR4O5XQC65JWY : ¬(LocallyCompactSpace TopologyByExample.FiniteRSW.SumSpace) :=
  propLogicHSOW4744KAQM _ _ factS2U45Y4EACOR (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factOFPBDOIIAOQP : ¬(LocallyCompactSpace (spLNXNAMC7RJAF)) :=
  propLogicEORSNBC7IGRK _ _ _ factR4O5XQC65JWY («conditional_rule.sum-locally-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factYG3SZ4NXHX24 : ¬(SigmaCompactSpace (spLNXNAMC7RJAF)) :=
  propLogicEORSNBC7IGRK _ _ _ factVVFFDTVBTPCZ («conditional_rule.sum-sigma-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factIVYKMH2ATK4U : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint ℕ)) :=
  propLogicHQO2MM37OGWX _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem factHA2UNB5UQKVP : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ × OnePoint ℕ)) :=
  propLogic26GIZXE643U6 _ _ _ Shared00.factDT647Q4HHE2V factIVYKMH2ATK4U («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factBBZKVYQCWKAS : ¬(TopologyByExample.NowhereLocallyCompactSpace (spLNXNAMC7RJAF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factHA2UNB5UQKVP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact4FGJABYPUGTL : ¬ IsMeagre (Set.univ : Set (OnePoint ℕ)) :=
  propLogicQM2ZADIZB74N _ _ Shared00.factAHSVUTKSGPLY («conditional_rule.one-point-compactification-second-category» (X := (ℕ)))
private theorem factLTJLXJUSNEPU : TopologyByExample.HasIsolatedPoint (OnePoint ℕ) :=
  propLogicDNML6GFQF5Z4 _ _ _ _ factLN4ZG2CI54LS factLEYTNCXV3O3B fact4FGJABYPUGTL (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (OnePoint ℕ)) (h3 := h3))
private theorem fact6BHCMRQNJLOF : TopologyByExample.HasIsolatedPoint (ℕ × OnePoint ℕ) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.fact3S65DDYYO3GP factLTJLXJUSNEPU («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factEYHU3W34543M : TopologyByExample.HasIsolatedPoint (spLNXNAMC7RJAF) :=
  propLogic6MSAPPXFRMD7 _ _ _ fact6BHCMRQNJLOF («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factHF4M3UPN3MIV : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic7WQE6H76QIW7 _ _ _ _ Shared00.factYMJTYCTZIQN4 Shared00.factIQ2O3MPG4YZI («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
private theorem factL73NZQYGU76H : TopologyByExample.HereditarilyParacompactSpace (OnePoint ℕ) :=
  propLogicNWOGHX4ZCO42 _ _ _ _ Shared00.factSKNEE3JBF5W7 Shared00.factCB4WWIUZAGXW Shared00.factQCVMVQCGXYVL («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem factU34KEEJGTFXE : LocallyCompactSpace (OnePoint ℕ) :=
  propLogicVXPYTCAQVOBL _ _ _ factHF4M3UPN3MIV factL73NZQYGU76H (fun _ _ ↦ «conditional_rule.core-compact-hereditarily-paracompact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem factI6E6UNU5U7VO : LocallyCompactSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factD6VHW4RVWGLK factU34KEEJGTFXE (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact6BGNOM4YGONI : ¬(TopologyByExample.HomogeneousSpace (spLNXNAMC7RJAF)) :=
  have _h1691 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1692 : Nonempty TopologyByExample.FiniteRSW.SumSpace := conditionXGVDK7UZ52P5
  propLogic2LQKFKYZ43WA _ _ _ _ _ factI6E6UNU5U7VO factR4O5XQC65JWY («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factY22I2JXKWXX4 : ¬(TopologyByExample.BihomogeneousSpace (spLNXNAMC7RJAF)) :=
  propLogicHSOW4744KAQM _ _ fact6BGNOM4YGONI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spLNXNAMC7RJAF)))
private theorem factEC7ISC5LBEZI : TopologyByExample.ScatteredSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factJY2G4VY62ZXB fact6TTNLTE7KU5N (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factT6FIUJX2SOKK : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spLNXNAMC7RJAF)) :=
  propLogicO7MRA3QZIUNU _ _ _ _ _ _ _ factIUSZZPVZLBLT fact47G6OUZFRQCD factEC7ISC5LBEZI factGCM5ISQDUGI5 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factH2JL4GGVZWWG : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spLNXNAMC7RJAF)) :=
  propLogicHSOW4744KAQM _ _ factY22I2JXKWXX4 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spLNXNAMC7RJAF)))
private theorem fact2J57OGQCMYAB : ¬(TopologyByExample.RigidSpace (spLNXNAMC7RJAF)) :=
  propLogicAQEP42RROULG _ _ _ factB57HOVINYIEO («conditional_rule.sum-not-rigid-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact7MJY6YVLHJJJ : SecondCountableTopology (spLNXNAMC7RJAF) :=
  propLogicWZFWVUAVDWQS _ _ _ factIUSZZPVZLBLT fact47G6OUZFRQCD («conditional_rule.sum-second-countable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factJZ2AIT64SWHC : ¬(TopologyByExample.EmbeddableInRealLine (spLNXNAMC7RJAF)) :=
  propLogicEORSNBC7IGRK _ _ _ factZ77RLXNC6Y33 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUBJEHREY4QDX : ¬(∃ o : LinearOrder (spLNXNAMC7RJAF), @OrderTopology (spLNXNAMC7RJAF) _ o.toPreorder) := by
  have h1709 : (SecondCountableTopology (spLNXNAMC7RJAF)) → (∃ o : LinearOrder (spLNXNAMC7RJAF), @OrderTopology (spLNXNAMC7RJAF) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spLNXNAMC7RJAF)) := by
    clear * -
    let X : Type _ := spLNXNAMC7RJAF
    intro h1 h2
    let : SecondCountableTopology (spLNXNAMC7RJAF) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spLNXNAMC7RJAF))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spLNXNAMC7RJAF))
  have h1704 : ¬(∃ o : LinearOrder (spLNXNAMC7RJAF), @OrderTopology (spLNXNAMC7RJAF) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spLNXNAMC7RJAF)) (∃ o : LinearOrder (spLNXNAMC7RJAF), @OrderTopology (spLNXNAMC7RJAF) _ o.toPreorder) (SecondCountableTopology (spLNXNAMC7RJAF)) fact7MJY6YVLHJJJ factJZ2AIT64SWHC h1709
  exact h1704
private theorem factPQSWSAHK2UIU : ¬(TopologyByExample.DimAtMostOneSpace (spLNXNAMC7RJAF)) :=
  propLogicEORSNBC7IGRK _ _ _ factTCS5WHIUGTPN («conditional_rule.sum-dim-at-most-one» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factJCT5UM3UYHVD : ¬(TopologyByExample.FiniteDimensionalSpace (spLNXNAMC7RJAF)) :=
  propLogicEORSNBC7IGRK _ _ _ factIXKJ6G6ZHIKX («conditional_rule.sum-finite-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factLHQMVAPZ7CWY : TopologyByExample.CountableDimensionalSpace (OnePoint ℕ) :=
  propLogicSEI325XUY5XD _ _ Shared00.factVHFYU5U3RL45 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
private theorem factQPSU7SUMK5LZ : TopologyByExample.CountableDimensionalSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factVHFYU5U3RL45 factLHQMVAPZ7CWY (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact6VWPQSP26XZW : TopologyByExample.CountableDimensionalSpace TopologyByExample.FiniteRSW.SumSpace := inferInstance
private theorem factOK2A3J6KPS5L : TopologyByExample.CountableDimensionalSpace (spLNXNAMC7RJAF) :=
  propLogicWZFWVUAVDWQS _ _ _ factQPSU7SUMK5LZ fact6VWPQSP26XZW («conditional_rule.sum-countable-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem fact7BQ7YZPYTY45 : NormalSpace (OnePoint ℕ) :=
  propLogicXNMFIWURJSDA _ _ _ _ Shared00.factSKNEE3JBF5W7 Shared00.factCB4WWIUZAGXW («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
private theorem factK7DVJOBSHKYH : NormalSpace (ℕ × OnePoint ℕ) :=
  have _h1725 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicX7EGJFB2ERZ6 _ _ _ Shared00.factRSWT63ZE73VV fact7BQ7YZPYTY45 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factYFDK6CI5RPLX : TopologyByExample.FiniteDimensionalSpace (OnePoint ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factKKXKMMLHL6XY (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
private theorem factQXAQI7GBWCND : TopologyByExample.FiniteDimensionalSpace (ℕ × OnePoint ℕ) :=
  propLogicPEIO6K2X23SX _ _ _ _ _ _ _ _ Shared00.factRSWT63ZE73VV factYFDK6CI5RPLX («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factN77ET5ENW62D : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ factK7DVJOBSHKYH factQXAQI7GBWCND (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ × OnePoint ℕ)))
private theorem factN7SVWD5OBAI5 : PerfectlyNormalSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic2ONNXVYZFURY _ _ factA6DCQXG5ZJYY (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factIL3WX2HZLC7P : CompletelyNormalSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factN7SVWD5OBAI5 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factFALQTKBHDAYK : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.FiniteRSW.SumSpace :=
  propLogic7TZYYRTXJ2KD _ _ _ _ fact47G6OUZFRQCD factIL3WX2HZLC7P fact6VWPQSP26XZW (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factVDINITHQHK2L : TopologyByExample.WeaklyInfiniteDimensionalSpace (spLNXNAMC7RJAF) :=
  propLogicWZFWVUAVDWQS _ _ _ factN77ET5ENW62D factFALQTKBHDAYK («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factAAZZZUFGLW4E : TopologicalSpace.IsCompletelyMetrizableSpace (spLNXNAMC7RJAF) :=
  propLogicWZFWVUAVDWQS _ _ _ factAZSG2AKP6HRF factB64VTBPF3YCH («conditional_rule.sum-completely-metrizable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
private theorem factXCEORESGV53D : TopologicalSpace.SeparableSpace (spLNXNAMC7RJAF) :=
  propLogicWZFWVUAVDWQS _ _ _ fact7UGBBLVBYPAB fact6NSNZDBIQ7EP («conditional_rule.sum-separable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.SumSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionXP5EDRM7ZO56 : Nonempty (TopologyByExample.FiniteRSW.Cut 2) := by
  have h1745 : Nonempty (TopologyByExample.FiniteRSW.Cut 2) := inferInstance
  exact h1745
private theorem fact4OKQNYXUJRMI : ¬(PreconnectedSpace (sp3PU6VDR5RT57)) :=
  have _h1744 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1746 : Nonempty (TopologyByExample.FiniteRSW.Cut 2) := conditionXP5EDRM7ZO56
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact2DYPSVSVHPXP : ¬(TopologyByExample.PathPreconnectedSpace (sp3PU6VDR5RT57)) :=
  have _h1749 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1750 : Nonempty (TopologyByExample.FiniteRSW.Cut 2) := conditionXP5EDRM7ZO56
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factRYJFILVPGKHW : ¬(LocallyConnectedSpace (sp3PU6VDR5RT57)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factB6ZIFGLAGZ5V («conditional_rule.sum-locally-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factYRRBZJQNKV5H : ¬(TopologyByExample.BiconnectedSpace (sp3PU6VDR5RT57)) :=
  propLogicHSOW4744KAQM _ _ fact4OKQNYXUJRMI (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3PU6VDR5RT57)))
private theorem factTR6TYYASAL4X : ¬(TopologyByExample.HasDispersionPoint (sp3PU6VDR5RT57)) :=
  propLogicBTI3WTX5LYSO _ _ factYRRBZJQNKV5H (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3PU6VDR5RT57)))
private theorem factGPPILX23IEMD : TotallySeparatedSpace (TopologyByExample.FiniteRSW.Cut 2) := TopologyByExample.FiniteRSW.cut_two_totallySeparated
private theorem fact2QGC3UMQ374Y : TotallyDisconnectedSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogicOVQ5B3QYRHE2 _ _ factGPPILX23IEMD (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factBPF2AJ2W7SNL : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic2ONNXVYZFURY _ _ fact2QGC3UMQ374Y (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factS4FTR7VXU5H2 : TopologyByExample.TotallyPathDisconnectedSpace (sp3PU6VDR5RT57) :=
  propLogicWZFWVUAVDWQS _ _ _ factKD2KDXNWNKB5 factBPF2AJ2W7SNL («conditional_rule.sum-totally-path-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factFWHXEV2C5ACX : TotallyDisconnectedSpace (sp3PU6VDR5RT57) :=
  propLogicWZFWVUAVDWQS _ _ _ factIBDRQIKXXKRL fact2QGC3UMQ374Y («conditional_rule.sum-totally-disconnected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factCLICJZ7NLGXB : TotallySeparatedSpace (sp3PU6VDR5RT57) :=
  propLogicWZFWVUAVDWQS _ _ _ factV4G4VOULASSG factGPPILX23IEMD («conditional_rule.sum-totally-separated» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factQHCRYTWKVMYZ : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.FiniteRSW.Cut 2) := inferInstance
private theorem factZU42OE53BO7L : TopologicalSpace.MetrizableSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic2ONNXVYZFURY _ _ factQHCRYTWKVMYZ (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factNRQANONKBBRB : TopologicalSpace.SeparableSpace (TopologyByExample.FiniteRSW.Cut 2) := inferInstance
private theorem factRNFPBU6KAIKD : SecondCountableTopology (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogicB6XQEAJICZUX _ _ _ factZU42OE53BO7L factNRQANONKBBRB (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factZYQPUTEIO5SU : T2Space (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogicOVQ5B3QYRHE2 _ _ factGPPILX23IEMD (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factYGGXJQHWZKH6 : T1Space (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogicOVQ5B3QYRHE2 _ _ factZYQPUTEIO5SU (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factYTF5ADXPH3XP : ¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.FiniteRSW.Cut 2)) := TopologyByExample.FiniteRSW.not_dimAtMostOne
private theorem fact4DT22PNCKULJ : ¬(TopologyByExample.GeneralizedOrderedSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogicBTI3WTX5LYSO _ _ factYTF5ADXPH3XP (fun _ ↦ «conditional_rule.go-space-implies-dim-at-most-one» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact6L46XNASJUAM : ¬(TopologyByExample.UltrametrizableSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogicBTI3WTX5LYSO _ _ fact4DT22PNCKULJ (fun _ ↦ «conditional_rule.ultrametrizable-implies-go-space» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factNAVTYLA5EUUU : ¬(ZeroDimensionalSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogicHCJW77YT22FH _ _ _ _ factRNFPBU6KAIKD factYGGXJQHWZKH6 fact6L46XNASJUAM (fun _ _ _ ↦ «conditional_rule.second-countable-zero-dimensional-t1-implies-ultrametrizable» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factLZCPGPDJFU3Y : ¬(ZeroDimensionalSpace (sp3PU6VDR5RT57)) :=
  propLogicEORSNBC7IGRK _ _ _ factNAVTYLA5EUUU («conditional_rule.sum-zero-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factYAAR6RDVVW34 : RegularSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic2ONNXVYZFURY _ _ factZU42OE53BO7L (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factY2ADIWGQJATM : TopologyByExample.HasCountableDispersionSet (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogicOVQ5B3QYRHE2 _ _ fact2QGC3UMQ374Y (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factVUQQAUIBSVLB : ¬(SigmaCompactSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogicKBPEVZPWZZDW _ _ _ _ _ factYAAR6RDVVW34 factYGGXJQHWZKH6 factY2ADIWGQJATM factYTF5ADXPH3XP (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factANOS2Q7EZS4U : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogicNXLAYIACK4BU _ _ _ factRNFPBU6KAIKD factVUQQAUIBSVLB (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factUUCXTSLHL765 : ¬(TopologyByExample.ScatteredSpace (sp3PU6VDR5RT57)) :=
  propLogicEORSNBC7IGRK _ _ _ factANOS2Q7EZS4U («conditional_rule.sum-scattered» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factWUTQIGVBI2LN : ¬(DiscreteTopology (sp3PU6VDR5RT57)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factGCM5ISQDUGI5 («conditional_rule.sum-discrete» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact4O6IBTAGLOIN : TopologyByExample.PunctiformSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogicOVQ5B3QYRHE2 _ _ fact2QGC3UMQ374Y (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factJFSAUWHTBLYZ : TopologyByExample.PunctiformSpace (sp3PU6VDR5RT57) :=
  propLogicWZFWVUAVDWQS _ _ _ factPGKGM6BUP4AX fact4O6IBTAGLOIN («conditional_rule.sum-punctiform» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact527F42MHRMTT : TopologyByExample.HasCountableDispersionSet (sp3PU6VDR5RT57) :=
  propLogicWZFWVUAVDWQS _ _ _ factFGDDT4ZYAZ7O factY2ADIWGQJATM («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factUDSKABVHBKIO : ¬(ContractibleSpace (sp3PU6VDR5RT57)) :=
  propLogicHSOW4744KAQM _ _ fact2DYPSVSVHPXP (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3PU6VDR5RT57)))
private theorem factSLOAUYCSAILT : ¬(TopologyByExample.FixedPointProperty (sp3PU6VDR5RT57)) :=
  propLogicBTI3WTX5LYSO _ _ fact4OKQNYXUJRMI (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3PU6VDR5RT57)))
private theorem factJUEPNHKEERIC : ¬(CompactSpace (sp3PU6VDR5RT57)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factEALFXD5NEGMN («conditional_rule.sum-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact7EQV5OG7VENG : LindelofSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogicOVQ5B3QYRHE2 _ _ factRNFPBU6KAIKD (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factBSUMPFBFGS5V : ¬(WeaklyLocallyCompactSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogic35ABAMOZBBM3 _ _ _ fact7EQV5OG7VENG factVUQQAUIBSVLB (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact3IYIUDHLCJM5 : ¬(LocallyCompactSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogicHSOW4744KAQM _ _ factBSUMPFBFGS5V (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factHONM5PSTWZZ3 : ¬(LocallyCompactSpace (sp3PU6VDR5RT57)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3IYIUDHLCJM5 («conditional_rule.sum-locally-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact4ZCGFMZXSKPL : ¬(SigmaCompactSpace (sp3PU6VDR5RT57)) :=
  propLogicEORSNBC7IGRK _ _ _ factVUQQAUIBSVLB («conditional_rule.sum-sigma-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact4N6NGK2XV6H7 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3PU6VDR5RT57)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factHA2UNB5UQKVP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factI57BXBIDZOV4 : TopologyByExample.HasIsolatedPoint (sp3PU6VDR5RT57) :=
  propLogic6MSAPPXFRMD7 _ _ _ fact6BHCMRQNJLOF («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factIO365MVURAR3 : ¬(TopologyByExample.HomogeneousSpace (sp3PU6VDR5RT57)) :=
  have _h1823 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h1824 : Nonempty (TopologyByExample.FiniteRSW.Cut 2) := conditionXP5EDRM7ZO56
  propLogic2LQKFKYZ43WA _ _ _ _ _ factI6E6UNU5U7VO fact3IYIUDHLCJM5 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factHZMVWCVIFRVL : ¬(TopologyByExample.BihomogeneousSpace (sp3PU6VDR5RT57)) :=
  propLogicHSOW4744KAQM _ _ factIO365MVURAR3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3PU6VDR5RT57)))
private theorem factQYXZ37V7I4BS : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3PU6VDR5RT57)) :=
  propLogicO7MRA3QZIUNU _ _ _ _ _ _ _ factIUSZZPVZLBLT factRNFPBU6KAIKD factEC7ISC5LBEZI factGCM5ISQDUGI5 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factY2YIMAT44GME : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3PU6VDR5RT57)) :=
  propLogicHSOW4744KAQM _ _ factHZMVWCVIFRVL (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3PU6VDR5RT57)))
private theorem fact2KKDCD57NHV7 : ¬(TopologyByExample.RigidSpace (sp3PU6VDR5RT57)) :=
  propLogicAQEP42RROULG _ _ _ factB57HOVINYIEO («conditional_rule.sum-not-rigid-clauses» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factHHNLR2V7XVAG : SecondCountableTopology (sp3PU6VDR5RT57) :=
  propLogicWZFWVUAVDWQS _ _ _ factIUSZZPVZLBLT factRNFPBU6KAIKD («conditional_rule.sum-second-countable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factZT76SPHMJUMF : ¬(TopologyByExample.EmbeddableInRealLine (TopologyByExample.FiniteRSW.Cut 2)) :=
  propLogicBTI3WTX5LYSO _ _ factYTF5ADXPH3XP (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factC3TKRVNZ7SS5 : ¬(TopologyByExample.EmbeddableInRealLine (sp3PU6VDR5RT57)) :=
  propLogicEORSNBC7IGRK _ _ _ factZT76SPHMJUMF («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTY7CQMLHSO22 : ¬(∃ o : LinearOrder (sp3PU6VDR5RT57), @OrderTopology (sp3PU6VDR5RT57) _ o.toPreorder) := by
  have h1841 : (SecondCountableTopology (sp3PU6VDR5RT57)) → (∃ o : LinearOrder (sp3PU6VDR5RT57), @OrderTopology (sp3PU6VDR5RT57) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3PU6VDR5RT57)) := by
    clear * -
    let X : Type _ := sp3PU6VDR5RT57
    intro h1 h2
    let : SecondCountableTopology (sp3PU6VDR5RT57) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3PU6VDR5RT57))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3PU6VDR5RT57))
  have h1834 : ¬(∃ o : LinearOrder (sp3PU6VDR5RT57), @OrderTopology (sp3PU6VDR5RT57) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (sp3PU6VDR5RT57)) (∃ o : LinearOrder (sp3PU6VDR5RT57), @OrderTopology (sp3PU6VDR5RT57) _ o.toPreorder) (SecondCountableTopology (sp3PU6VDR5RT57)) factHHNLR2V7XVAG factC3TKRVNZ7SS5 h1841
  exact h1834
private theorem factNFGPVVSJTAYN : ¬(TopologyByExample.DimAtMostOneSpace (sp3PU6VDR5RT57)) :=
  propLogicEORSNBC7IGRK _ _ _ factYTF5ADXPH3XP («conditional_rule.sum-dim-at-most-one» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factQZUHX5I3QLPX : TopologyByExample.FiniteDimensionalSpace (TopologyByExample.FiniteRSW.Cut 2) := TopologyByExample.FiniteRSW.cut_two_finiteDimensional
private theorem factEK3BDCCVQGRF : TopologyByExample.FiniteDimensionalSpace (sp3PU6VDR5RT57) :=
  propLogicWZFWVUAVDWQS _ _ _ factQXAQI7GBWCND factQZUHX5I3QLPX («conditional_rule.sum-finite-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem fact7OYZYAN4FTFV : TopologyByExample.CountableDimensionalSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factQZUHX5I3QLPX factRNFPBU6KAIKD factYAAR6RDVVW34 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factDSL4HKPVHT3V : TopologyByExample.CountableDimensionalSpace (sp3PU6VDR5RT57) :=
  propLogicWZFWVUAVDWQS _ _ _ factQPSU7SUMK5LZ fact7OYZYAN4FTFV («conditional_rule.sum-countable-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factRYXAYSMEPE2S : ParacompactSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogic2ONNXVYZFURY _ _ factZU42OE53BO7L (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factMAIM5FADAMMW : NormalSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogicNA4FZDH3CX7X _ _ _ factRYXAYSMEPE2S factZYQPUTEIO5SU (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factVBWPPKOB7Y6U : TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.FiniteRSW.Cut 2) :=
  propLogicIRMZMUXRMMDI _ _ _ factMAIM5FADAMMW factQZUHX5I3QLPX (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factZXL5A7NKP7TD : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3PU6VDR5RT57) :=
  propLogicWZFWVUAVDWQS _ _ _ factN77ET5ENW62D factVBWPPKOB7Y6U («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factT3IMNQAQHHHE : TopologicalSpace.IsCompletelyMetrizableSpace (sp3PU6VDR5RT57) :=
  propLogicWZFWVUAVDWQS _ _ _ factAZSG2AKP6HRF factQHCRYTWKVMYZ («conditional_rule.sum-completely-metrizable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
private theorem factU4CFI3DWOTTC : TopologicalSpace.SeparableSpace (sp3PU6VDR5RT57) :=
  propLogicWZFWVUAVDWQS _ _ _ fact7UGBBLVBYPAB factNRQANONKBBRB («conditional_rule.sum-separable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FiniteRSW.Cut 2)))
-- 0000010000000000000000000000000: sum(product(complete-erdos-dispersion-space, product(baire-space, rsw-space)), sum(cantor-set, pseudo-arc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(PreconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyConnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(DiscreteTopology (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ContractibleSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(CompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))), @OrderTopology (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))) := ⟨factE6MM4YU7P334, factS6XNSYGFK2UA, factJRQKPHSHRZ2X, factGZLHVS7FOTVM, factVVHPRDJX5YBG, fact7NZCU6K4X7ZD, factKESNUNDESSI3, factDUOHOQUY5IOC, factQ6ONGP32UYHU, factTCVJQLMPGPPB, factWNNDPBS22457, factXVVQNXBHTVCD, factYL5XKYWKEEQ4, factZ4EII7CDHRX2, factADK75CHWO7GG, factFT3XYP2Y7BCJ, factRUJXIJ2OZYVI, factXE7WYSAIOOKN, fact7P7OJEXZLJH4, factF3YLVXDGUDFW, factB5YT2PA7JAPK, factTQRDKMABGLNX, fact42JPKT6D324E, factNVT2LASGNHU5, factWPRREGFLSYFA, factBRMTRYBUM5UR, factC5FYL7YMLFLV, factUOB6HGPMUF3U, factNDGKGC7WYQIA, factHMYDBJ5D6I2M, fact3MPZRXB52ONB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) = (fun i ↦ (32 : Nat).testBit i.val) :=
  Core.mk_realises 32 (dec_false factE6MM4YU7P334) (dec_false factS6XNSYGFK2UA) (dec_false factJRQKPHSHRZ2X) (dec_false factGZLHVS7FOTVM) (dec_false factVVHPRDJX5YBG) (dec_true fact7NZCU6K4X7ZD) (dec_false factKESNUNDESSI3) (dec_false factDUOHOQUY5IOC) (dec_false factQ6ONGP32UYHU) (dec_false factTCVJQLMPGPPB) (dec_false factWNNDPBS22457) (dec_false factXVVQNXBHTVCD) (dec_false factYL5XKYWKEEQ4) (dec_false factZ4EII7CDHRX2) (dec_false factADK75CHWO7GG) (dec_false factFT3XYP2Y7BCJ) (dec_false factRUJXIJ2OZYVI) (dec_false factXE7WYSAIOOKN) (dec_false fact7P7OJEXZLJH4) (dec_false factF3YLVXDGUDFW) (dec_false factB5YT2PA7JAPK) (dec_false factTQRDKMABGLNX) (dec_false fact42JPKT6D324E) (dec_false factNVT2LASGNHU5) (dec_false factWPRREGFLSYFA) (dec_false factBRMTRYBUM5UR) (dec_false factC5FYL7YMLFLV) (dec_false factUOB6HGPMUF3U) (dec_false factNDGKGC7WYQIA) (dec_false factHMYDBJ5D6I2M) (dec_false fact3MPZRXB52ONB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) ⊕ ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))), inferInstance, ⟨factUJNZ3EIGYXFO, factUU5RJFAJJEUS⟩, realises5⟩
-- 0000000000000000001000000000000: product(baire-space, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨factBSYRWALDLUTM, factRPD3DVMB7T3U, fact2RW4WLSQ42X2, factBXYA5DHEZPJB, factSOWISM6RYZ5P, factGEDPL37K2YFK, factXY7EEFVB2OVS, factM4EXRIAEO6A5, factW4ARPJCQ7RAS, factLEL2HYBV5KR2, factSZF3GGFCRIKU, factKHKSVQP6EGLU, factPJDFFQCFCWDS, factKFPAWDFAWBND, factWFVGOANUL77G, factSH7QA6YBBSTM, factNHW2KXBKB3YD, factG7TSWW5W2LZJ, fact4RUALINDNWPJ, factB76ZSVPUK5NG, factLT5RZFXMISDD, fact3G32PRXSFYVC, fact4JDLK2JI5THY, factRZTM6KWW6IGI, fact44I2NDERUSPJ, factBEHYI47LDIBX, factJMXRHTU6NSRM, factCDU3FIVQO7F3, factN5B7CJQQ6HC2, factDV7FMGJL6CPV, factQ47I2RVLYEJD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (262144 : Nat).testBit i.val) :=
  Core.mk_realises 262144 (dec_false factBSYRWALDLUTM) (dec_false factRPD3DVMB7T3U) (dec_false fact2RW4WLSQ42X2) (dec_false factBXYA5DHEZPJB) (dec_false factSOWISM6RYZ5P) (dec_false factGEDPL37K2YFK) (dec_false factXY7EEFVB2OVS) (dec_false factM4EXRIAEO6A5) (dec_false factW4ARPJCQ7RAS) (dec_false factLEL2HYBV5KR2) (dec_false factSZF3GGFCRIKU) (dec_false factKHKSVQP6EGLU) (dec_false factPJDFFQCFCWDS) (dec_false factKFPAWDFAWBND) (dec_false factWFVGOANUL77G) (dec_false factSH7QA6YBBSTM) (dec_false factNHW2KXBKB3YD) (dec_false factG7TSWW5W2LZJ) (dec_true fact4RUALINDNWPJ) (dec_false factB76ZSVPUK5NG) (dec_false factLT5RZFXMISDD) (dec_false fact3G32PRXSFYVC) (dec_false fact4JDLK2JI5THY) (dec_false factRZTM6KWW6IGI) (dec_false fact44I2NDERUSPJ) (dec_false factBEHYI47LDIBX) (dec_false factJMXRHTU6NSRM) (dec_false factCDU3FIVQO7F3) (dec_false factN5B7CJQQ6HC2) (dec_false factDV7FMGJL6CPV) (dec_false factQ47I2RVLYEJD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (262144 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨factQ5ATL256ZY6S, factXDYABY5XLCTC⟩, realises21⟩
-- 0000010000010000001000000000000: product(complete-erdos-dispersion-space, product(baire-space, rsw-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(PreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))), @OrderTopology ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) := ⟨factZV3YCO6YGPHZ, factICRHBLX535OE, Shared00.factI6OTUWEBZ3RD, factCQ4D5VG2HOMM, factAAIBTUA4U46D, Shared00.factFSY2CLDEER5N, Shared00.factOOSHSOGAQGEG, Shared00.fact3A4H3KY5W7ZM, Shared00.factKCWPL3PBPG5M, Shared00.factRAFOLB6VH4WH, Shared00.factV4WLIT4Y7SST, Shared00.factALSBLRHXJBDS, Shared00.factEDDTSW3ZLKEU, factKGFZKFI3YHFB, factURH2LQDWMMR6, Shared00.factAAXOKE3GGIHM, Shared00.factE7QHGLQ6EYLI, Shared00.factGPTJ53GEFDM7, Shared00.factZNGKZPI3BCHQ, Shared00.factOJQPSDCIGBVK, fact7QN3QXCANBXZ, factTNKW22DGNN7Q, Shared00.factLRLFGTJ7NSVU, fact4RY36ECZGEUV, Shared00.factTME6XXAKF3WC, factAPUD6N7EUVIK, Shared00.factIYVGGTTHT34O, Shared00.fact2WVLIMP3LBLO, Shared00.factC2RMEA63NLCB, Shared00.factI4C2XO7I2YG3, Shared00.fact27OHZLBMM5D6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) = (fun i ↦ (264224 : Nat).testBit i.val) :=
  Core.mk_realises 264224 (dec_false factZV3YCO6YGPHZ) (dec_false factICRHBLX535OE) (dec_false Shared00.factI6OTUWEBZ3RD) (dec_false factCQ4D5VG2HOMM) (dec_false factAAIBTUA4U46D) (dec_true Shared00.factFSY2CLDEER5N) (dec_false Shared00.factOOSHSOGAQGEG) (dec_false Shared00.fact3A4H3KY5W7ZM) (dec_false Shared00.factKCWPL3PBPG5M) (dec_false Shared00.factRAFOLB6VH4WH) (dec_false Shared00.factV4WLIT4Y7SST) (dec_true Shared00.factALSBLRHXJBDS) (dec_false Shared00.factEDDTSW3ZLKEU) (dec_false factKGFZKFI3YHFB) (dec_false factURH2LQDWMMR6) (dec_false Shared00.factAAXOKE3GGIHM) (dec_false Shared00.factE7QHGLQ6EYLI) (dec_false Shared00.factGPTJ53GEFDM7) (dec_true Shared00.factZNGKZPI3BCHQ) (dec_false Shared00.factOJQPSDCIGBVK) (dec_false fact7QN3QXCANBXZ) (dec_false factTNKW22DGNN7Q) (dec_false Shared00.factLRLFGTJ7NSVU) (dec_false fact4RY36ECZGEUV) (dec_false Shared00.factTME6XXAKF3WC) (dec_false factAPUD6N7EUVIK) (dec_false Shared00.factIYVGGTTHT34O) (dec_false Shared00.fact2WVLIMP3LBLO) (dec_false Shared00.factC2RMEA63NLCB) (dec_false Shared00.factI4C2XO7I2YG3) (dec_false Shared00.fact27OHZLBMM5D6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (264224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))), inferInstance, ⟨Shared00.factHAUJ7GCNMU5Q, Shared00.fact2D4FSQLXO667⟩, realises22⟩
-- 0000010000000000000100000000000: sum(pseudo-arc, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(PreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ContractibleSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨factPUINURCVRAK6, factA7QDRAHQI2NU, factE5PFZ4N7RWLN, factG4KKNE7QH25S, factTT3R7BCP343H, factSFJHL4H3UAGZ, factDFALOE67L4EX, factW76PRNJOWXZY, factRPHAGWOWAA7Y, fact5CEVW43TJ7LU, factW4XYPD4HQ6VS, factYHPWZOOT7DCQ, factMJZ6UUPPNFHW, factA3R5E7BOFOCI, factRUWO55ZX2UAN, factFOQXHUW4VLC3, factDY5SDAQWROBS, factXSFT44UUKFVT, factITWIBPO7XNPI, factNPKSYLM4SE3J, factATJF4HGG226L, factO2YKOHM7IBSK, factZVIPEDWC57ZL, fact2PXYBMAOVLI7, factNKW6T64NKOKY, factL4KYP37T7TEJ, factSPY4PTY6ZH5H, factFZT5L7HOS5AN, factLLHZLZIIZ5GT, factJW4W4Z5DM2EF, fact7Y72NZL72IRN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (524320 : Nat).testBit i.val) :=
  Core.mk_realises 524320 (dec_false factPUINURCVRAK6) (dec_false factA7QDRAHQI2NU) (dec_false factE5PFZ4N7RWLN) (dec_false factG4KKNE7QH25S) (dec_false factTT3R7BCP343H) (dec_true factSFJHL4H3UAGZ) (dec_false factDFALOE67L4EX) (dec_false factW76PRNJOWXZY) (dec_false factRPHAGWOWAA7Y) (dec_false fact5CEVW43TJ7LU) (dec_false factW4XYPD4HQ6VS) (dec_false factYHPWZOOT7DCQ) (dec_false factMJZ6UUPPNFHW) (dec_false factA3R5E7BOFOCI) (dec_false factRUWO55ZX2UAN) (dec_false factFOQXHUW4VLC3) (dec_false factDY5SDAQWROBS) (dec_false factXSFT44UUKFVT) (dec_false factITWIBPO7XNPI) (dec_true factNPKSYLM4SE3J) (dec_false factATJF4HGG226L) (dec_false factO2YKOHM7IBSK) (dec_false factZVIPEDWC57ZL) (dec_false fact2PXYBMAOVLI7) (dec_false factNKW6T64NKOKY) (dec_false factL4KYP37T7TEJ) (dec_false factSPY4PTY6ZH5H) (dec_false factFZT5L7HOS5AN) (dec_false factLLHZLZIIZ5GT) (dec_false factJW4W4Z5DM2EF) (dec_false fact7Y72NZL72IRN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨factTKNXT3GZ6QPT, factLLIQ5ZELNATE⟩, realises25⟩
-- 0000000000000000000100100000000: sum(sum(cantor-set, real-power), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) := ⟨factI2ZCSFWQ3RNI, fact25SGXYJQDWX3, factLNK4CNMVSCLA, fact4SBE7JD7HD7T, factBPMY3RN66UOP, factC47WEUPIS5KS, fact4JE3MDBZXM7M, fact74XVIGMKL63F, factFSTSC3D5AJZQ, factKNTYCHJHEPDU, factLWPNAMAAAULJ, factG6LD3T2TTV4G, fact6J5TYCRILD5E, factYG3EGXGOQHSP, factTXC4UZ6HAZOE, fact4TAJEJBBPYOV, fact2QCPAZVMJIID, factX4ZS5UNGESVD, factF5YIRY3B2GVV, factGELZBK26TI2M, factYNDXPGG7IFTM, factKXO324U7H3GM, factXI2DRB5MXMA7, factQS5SQJ7DA4A6, factJTV4GT37XQM7, factT7WFH6DWEM5Y, factYBDWKRUPNWJ5, factURL5FCKKQOH2, fact53EUT23YVUFJ, factOOK6AFQS7JE5, factTZAK4AQVO3FP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  Core.mk_realises 4718592 (dec_false factI2ZCSFWQ3RNI) (dec_false fact25SGXYJQDWX3) (dec_false factLNK4CNMVSCLA) (dec_false fact4SBE7JD7HD7T) (dec_false factBPMY3RN66UOP) (dec_false factC47WEUPIS5KS) (dec_false fact4JE3MDBZXM7M) (dec_false fact74XVIGMKL63F) (dec_false factFSTSC3D5AJZQ) (dec_false factKNTYCHJHEPDU) (dec_false factLWPNAMAAAULJ) (dec_false factG6LD3T2TTV4G) (dec_false fact6J5TYCRILD5E) (dec_false factYG3EGXGOQHSP) (dec_false factTXC4UZ6HAZOE) (dec_false fact4TAJEJBBPYOV) (dec_false fact2QCPAZVMJIID) (dec_false factX4ZS5UNGESVD) (dec_false factF5YIRY3B2GVV) (dec_true factGELZBK26TI2M) (dec_false factYNDXPGG7IFTM) (dec_false factKXO324U7H3GM) (dec_true factXI2DRB5MXMA7) (dec_false factQS5SQJ7DA4A6) (dec_false factJTV4GT37XQM7) (dec_false factT7WFH6DWEM5Y) (dec_false factYBDWKRUPNWJ5) (dec_false factURL5FCKKQOH2) (dec_false fact53EUT23YVUFJ) (dec_false factOOK6AFQS7JE5) (dec_false factTZAK4AQVO3FP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), inferInstance, ⟨factOB4H6BIDUF3Y, fact4KFT5JYMPJRE⟩, realises40⟩
-- 0000000000000000000100000000011: sum(sum(baire-space, compact-cubes), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(PreconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)), @OrderTopology (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) := ⟨fact37SASUNFNZWW, factB7XY445Z2GKF, factK3KCWY6IIONJ, factT4YK5OB6OD55, factY22MDORVHMZ5, factPM34HPZEUDFW, fact5UBNSRHDN4I2, fact74TDZ2F4ID5M, factUYMRQ3NGTU5Y, fact4Y7T2ODH4Q4A, factGDU26CSWNFYV, factGUCTP24WYDRS, factWAR36YHNMYAV, factYIB4X54BB7IX, factZNVFMAAS5TUA, fact57WVQHTK24DV, fact2KPUHYPJBXN7, factF3TEV2KBSNZJ, factN42NTGWCG5JT, factL3ZTTRBBJFJV, factOGMQ3EPEOK4R, factTESGFDZI4MA2, factKOH7K6UPPBK5, factAYW2IGYHU2LQ, factB2UUICJWW3JT, factF3LRJXBTGIJ7, factU745UXIPWOO5, factNBIBU2WVJSQP, fact3CSUC56JQSJE, fact5DLJU7OL2I4R, factCXK44O5Y5AAH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)) = (fun i ↦ (1611137024 : Nat).testBit i.val) :=
  Core.mk_realises 1611137024 (dec_false fact37SASUNFNZWW) (dec_false factB7XY445Z2GKF) (dec_false factK3KCWY6IIONJ) (dec_false factT4YK5OB6OD55) (dec_false factY22MDORVHMZ5) (dec_false factPM34HPZEUDFW) (dec_false fact5UBNSRHDN4I2) (dec_false fact74TDZ2F4ID5M) (dec_false factUYMRQ3NGTU5Y) (dec_false fact4Y7T2ODH4Q4A) (dec_false factGDU26CSWNFYV) (dec_false factGUCTP24WYDRS) (dec_false factWAR36YHNMYAV) (dec_false factYIB4X54BB7IX) (dec_false factZNVFMAAS5TUA) (dec_false fact57WVQHTK24DV) (dec_false fact2KPUHYPJBXN7) (dec_false factF3TEV2KBSNZJ) (dec_false factN42NTGWCG5JT) (dec_true factL3ZTTRBBJFJV) (dec_false factOGMQ3EPEOK4R) (dec_false factTESGFDZI4MA2) (dec_false factKOH7K6UPPBK5) (dec_false factAYW2IGYHU2LQ) (dec_false factB2UUICJWW3JT) (dec_false factF3LRJXBTGIJ7) (dec_false factU745UXIPWOO5) (dec_false factNBIBU2WVJSQP) (dec_false fact3CSUC56JQSJE) (dec_true fact5DLJU7OL2I4R) (dec_true factCXK44O5Y5AAH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137024 : Nat).testBit i.val) :=
  ⟨(((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)), inferInstance, ⟨factEYWMSK6DYLJZ, factHO67IRSMF66W⟩, realises63⟩
-- 0000000000000001110100000000011: sum(compact-cubes, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) := ⟨fact73E24UHPQQJS, fact3M7TXCFFFH57, factJI6GVUEUE4YK, factRRCPKIUGFSHR, factOSF6GTJEF6R2, factI62U4KAADZFI, factBYL4DSEF5VGI, factUQDYWDU3JQJK, factJ5XVHUJJEWAP, factXQIR3Z2WRPZ4, factAC6J6BUGQR6U, factNJTG6Z7H5GTZ, factDWGC3VNT7TVH, factIMILGU7OLGR7, factDDOFN7CLKIHF, factIQYKXFZZFTW6, factL5TADUJRAEYV, factIGZVQ62OPR2X, factCWWSI5664BF6, factNVGZY6Q2S7W3, fact6TU6NUUAGNA6, fact3DVR5A5WMS4D, factEQO7UFL2Y4LO, factLO2FBOHMIG7G, factGBXQ6WF3WSZ6, factJXRJHMCQACWW, factCA3IGAXBQPLD, factFP7PGFEZG26U, fact2BJQIFIRAKIJ, factFABS6BDJHJUS, factEHO3HOF2UIJI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (Bool)) = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  Core.mk_realises 1611366400 (dec_false fact73E24UHPQQJS) (dec_false fact3M7TXCFFFH57) (dec_false factJI6GVUEUE4YK) (dec_false factRRCPKIUGFSHR) (dec_false factOSF6GTJEF6R2) (dec_false factI62U4KAADZFI) (dec_false factBYL4DSEF5VGI) (dec_false factUQDYWDU3JQJK) (dec_false factJ5XVHUJJEWAP) (dec_false factXQIR3Z2WRPZ4) (dec_false factAC6J6BUGQR6U) (dec_false factNJTG6Z7H5GTZ) (dec_false factDWGC3VNT7TVH) (dec_false factIMILGU7OLGR7) (dec_false factDDOFN7CLKIHF) (dec_true factIQYKXFZZFTW6) (dec_true factL5TADUJRAEYV) (dec_true factIGZVQ62OPR2X) (dec_false factCWWSI5664BF6) (dec_true factNVGZY6Q2S7W3) (dec_false fact6TU6NUUAGNA6) (dec_false fact3DVR5A5WMS4D) (dec_false factEQO7UFL2Y4LO) (dec_false factLO2FBOHMIG7G) (dec_false factGBXQ6WF3WSZ6) (dec_false factJXRJHMCQACWW) (dec_false factCA3IGAXBQPLD) (dec_false factFP7PGFEZG26U) (dec_false fact2BJQIFIRAKIJ) (dec_true factFABS6BDJHJUS) (dec_true factEHO3HOF2UIJI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (Bool)), inferInstance, ⟨fact4H4CT4BHEUHY, factFEIRO6NGNTBT⟩, realises69⟩
-- 0000000000000000000100100000111: sum(sum(plane, baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(PreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨factITCGX4BSXUFQ, fact2MOOEPH3QYWX, factYPPUZM4KPUP5, factKUH233KZ4B26, fact3SXVXZW4GQ7A, fact3BWPPFUNMDBO, factJBPYYTQ3ID3V, factQBRB6HJYBWLK, factWVMIZLBQQCKS, factQHPIOIRXJ3JJ, factPG2BGFV7MI7Q, factNYYYZS7NXFQC, fact2VBLYTMMOL6Y, fact3TP4DHL57RGV, factENXLPZUEQYES, factVESSIBQEXPYU, fact7CYE56XNMQIX, factULGXMCWQVF37, factEVMGFQEM7QFT, fact3LKAG446D3SB, factFFO32ES6I7NF, factUG22AOZHK2LN, factGEYFRGVW4NFZ, factFELOV22SIU7F, fact26FO453OKD4C, fact67TAMSZ4WLZ4, factWI22JWF5ZDKI, fact4ALZONFNHK3P, factURFJM2RGTE3Y, factSUTHKDIEBYW7, factJSNJNYA32UNQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  Core.mk_realises 1883766784 (dec_false factITCGX4BSXUFQ) (dec_false fact2MOOEPH3QYWX) (dec_false factYPPUZM4KPUP5) (dec_false factKUH233KZ4B26) (dec_false fact3SXVXZW4GQ7A) (dec_false fact3BWPPFUNMDBO) (dec_false factJBPYYTQ3ID3V) (dec_false factQBRB6HJYBWLK) (dec_false factWVMIZLBQQCKS) (dec_false factQHPIOIRXJ3JJ) (dec_false factPG2BGFV7MI7Q) (dec_false factNYYYZS7NXFQC) (dec_false fact2VBLYTMMOL6Y) (dec_false fact3TP4DHL57RGV) (dec_false factENXLPZUEQYES) (dec_false factVESSIBQEXPYU) (dec_false fact7CYE56XNMQIX) (dec_false factULGXMCWQVF37) (dec_false factEVMGFQEM7QFT) (dec_true fact3LKAG446D3SB) (dec_false factFFO32ES6I7NF) (dec_false factUG22AOZHK2LN) (dec_true factGEYFRGVW4NFZ) (dec_false factFELOV22SIU7F) (dec_false fact26FO453OKD4C) (dec_false fact67TAMSZ4WLZ4) (dec_false factWI22JWF5ZDKI) (dec_false fact4ALZONFNHK3P) (dec_true factURFJM2RGTE3Y) (dec_true factSUTHKDIEBYW7) (dec_true factJSNJNYA32UNQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883766784 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨factQIOQYKLHYLNY, factJCJBBL3SV7WX⟩, realises89⟩
-- 0000010000000000000000000001111: sum(baire-space, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact63CJPHBHRVJL, factM4SMJ5H6WTMY, factCRMGTH6JDVIB, factQPKLZT3QEDNX, factDPZR7HM4QC6R, factP2XIXZOPN6JY, fact5SDPF6VUP3BX, factMDA4TCG2B3YG, factEMCDNRIN74SR, factZQ2CAW5GWAGU, factVGHDI3RTLUQB, factLFJD7RWZ2W3O, factI5YKRZNF57P5, factEY4AVSCO5RMI, factIS2FCHZK6L64, factCA5N2TL5RENN, factOM4PM27WUQBP, factRQDQOPEIPBOC, fact5PV5L4TPAGLM, factT7OXAF4EHP2Y, factOSOOBTLG5Z4C, factO7FTZ5W6UR36, factRA7HWWQ4AI6A, factGKLEH5IW2CYF, fact4PXTBFSNPKK3, factWQ3GVDAQ5YJ6, factHXESHWJX2QY3, factNVASHWJFX3AW, factKYBJRSTJSF4W, factN2XPJGWWTPSV, factGGG2NUWQIMJ3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013265952 : Nat).testBit i.val) :=
  Core.mk_realises 2013265952 (dec_false fact63CJPHBHRVJL) (dec_false factM4SMJ5H6WTMY) (dec_false factCRMGTH6JDVIB) (dec_false factQPKLZT3QEDNX) (dec_false factDPZR7HM4QC6R) (dec_true factP2XIXZOPN6JY) (dec_false fact5SDPF6VUP3BX) (dec_false factMDA4TCG2B3YG) (dec_false factEMCDNRIN74SR) (dec_false factZQ2CAW5GWAGU) (dec_false factVGHDI3RTLUQB) (dec_false factLFJD7RWZ2W3O) (dec_false factI5YKRZNF57P5) (dec_false factEY4AVSCO5RMI) (dec_false factIS2FCHZK6L64) (dec_false factCA5N2TL5RENN) (dec_false factOM4PM27WUQBP) (dec_false factRQDQOPEIPBOC) (dec_false fact5PV5L4TPAGLM) (dec_false factT7OXAF4EHP2Y) (dec_false factOSOOBTLG5Z4C) (dec_false factO7FTZ5W6UR36) (dec_false factRA7HWWQ4AI6A) (dec_false factGKLEH5IW2CYF) (dec_false fact4PXTBFSNPKK3) (dec_false factWQ3GVDAQ5YJ6) (dec_false factHXESHWJX2QY3) (dec_true factNVASHWJFX3AW) (dec_true factKYBJRSTJSF4W) (dec_true factN2XPJGWWTPSV) (dec_true factGGG2NUWQIMJ3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013265952 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨factAJLZAYP2M4OX, factXE5WGVI2FJ3E⟩, realises103⟩
-- 0000000000001001110100100001111: sum(sum(circle, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨factPQ3MXRLM3BRM, factX4HIKXCPJ6FR, factM327MG7P5GYD, factXZ33EKJBRCFR, factXROMLLC6BXIS, factK7B7WZOOZKDI, factWRB7HBZBLNCC, factVOF3CXY3KBRJ, fact2KD6FAMYUPYV, factGAGOE2LJOLEN, factEBQFJB4IQTJM, fact6V2H3IBBBHN6, factVQNTB6UOOYBJ, fact7IPF7S2NLHEE, fact45BGALJ77WK4, factBPFTQ3XDDLZP, fact6EWOXJBKRY7S, factHPRBA5TTGY3C, fact4UOPJMANIBPM, factIC5SM3YVFBL2, factF3EGJOLS7HQG, factZ6YE3OBX6VOP, fact4CAGYR32QEM5, factUGFVDCMLQA4V, factLHSP4MAZFZQP, factTZYDJPEO5BTI, factGQ32JVWITMV5, factLKLDJXN56WDM, fact2PCF6WMKBLRJ, fact2RGLRCX3DHTL, fact35YRTABL4HRN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  Core.mk_realises 2018217984 (dec_false factPQ3MXRLM3BRM) (dec_false factX4HIKXCPJ6FR) (dec_false factM327MG7P5GYD) (dec_false factXZ33EKJBRCFR) (dec_false factXROMLLC6BXIS) (dec_false factK7B7WZOOZKDI) (dec_false factWRB7HBZBLNCC) (dec_false factVOF3CXY3KBRJ) (dec_false fact2KD6FAMYUPYV) (dec_false factGAGOE2LJOLEN) (dec_false factEBQFJB4IQTJM) (dec_false fact6V2H3IBBBHN6) (dec_true factVQNTB6UOOYBJ) (dec_false fact7IPF7S2NLHEE) (dec_false fact45BGALJ77WK4) (dec_true factBPFTQ3XDDLZP) (dec_true fact6EWOXJBKRY7S) (dec_true factHPRBA5TTGY3C) (dec_false fact4UOPJMANIBPM) (dec_true factIC5SM3YVFBL2) (dec_false factF3EGJOLS7HQG) (dec_false factZ6YE3OBX6VOP) (dec_true fact4CAGYR32QEM5) (dec_false factUGFVDCMLQA4V) (dec_false factLHSP4MAZFZQP) (dec_false factTZYDJPEO5BTI) (dec_false factGQ32JVWITMV5) (dec_true factLKLDJXN56WDM) (dec_true fact2PCF6WMKBLRJ) (dec_true fact2RGLRCX3DHTL) (dec_true fact35YRTABL4HRN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217984 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact5Q7BX55526Y4, factFYUORQCSY2FZ⟩, realises148⟩
-- 0010000000001000110011110001111: product(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(PreconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (ℕ))) ∧ (¬(ContractibleSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (ℕ)))) ∧ (¬(CompactSpace ((Circle) × (ℕ)))) ∧ (LocallyCompactSpace ((Circle) × (ℕ))) ∧ (SigmaCompactSpace ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (ℕ)), @OrderTopology ((Circle) × (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (ℕ))) := ⟨factKT6WS5JDNV32, factO5EQI4IOWMJS, fact3FBCJGHO76VR, factWJBQWV7TRFBY, factUDAHIP5PIDV4, factASBD66YWF7HU, factWX7BLYPN6JFJ, fact7K3AY7XKUGYJ, fact2NDWCT2EKYLX, factULGFNL2ZRYT4, factNWHPXPKB7KGL, factROW6IZIK6U3A, factM2Y62M4NB5AR, fact65TYQT2T73LS, fact4X27CNKZXGOJ, fact72L2FNRJHNBK, factSZHUU5NDDCQV, factI52RTYYPCGUR, factLOJM57XGAH72, factUGHL3MBB37BZ, fact6SRWBBCXR5QR, factIX7ABBL3TXDU, fact2TTO5JSMXZKJ, factGCCHTUARAVHR, factRZSM6BOTE3AY, factMJQWRKU64MQ6, fact6E4JEFB22BIP, fact77QZC7NLQIMD, factC7QZBZO7IPOY, factNLX5W4OSK5Z5, factOETCYDTG5L7K⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((Circle) × (ℕ)) = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  Core.mk_realises 2029195268 (dec_false factKT6WS5JDNV32) (dec_false factO5EQI4IOWMJS) (dec_true fact3FBCJGHO76VR) (dec_false factWJBQWV7TRFBY) (dec_false factUDAHIP5PIDV4) (dec_false factASBD66YWF7HU) (dec_false factWX7BLYPN6JFJ) (dec_false fact7K3AY7XKUGYJ) (dec_false fact2NDWCT2EKYLX) (dec_false factULGFNL2ZRYT4) (dec_false factNWHPXPKB7KGL) (dec_false factROW6IZIK6U3A) (dec_true factM2Y62M4NB5AR) (dec_false fact65TYQT2T73LS) (dec_false fact4X27CNKZXGOJ) (dec_false fact72L2FNRJHNBK) (dec_true factSZHUU5NDDCQV) (dec_true factI52RTYYPCGUR) (dec_false factLOJM57XGAH72) (dec_false factUGHL3MBB37BZ) (dec_true fact6SRWBBCXR5QR) (dec_true factIX7ABBL3TXDU) (dec_true fact2TTO5JSMXZKJ) (dec_true factGCCHTUARAVHR) (dec_false factRZSM6BOTE3AY) (dec_false factMJQWRKU64MQ6) (dec_false fact6E4JEFB22BIP) (dec_true fact77QZC7NLQIMD) (dec_true factC7QZBZO7IPOY) (dec_true factNLX5W4OSK5Z5) (dec_true factOETCYDTG5L7K)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029195268 : Nat).testBit i.val) :=
  ⟨((Circle) × (ℕ)), inferInstance, ⟨factPWBJGYBLFNJW, factPH2ZG4TZFWOY⟩, realises151⟩
-- 0000011110011000000100100111111: sum(baire-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TotallySeparatedSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (Bool)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (Bool)), @OrderTopology ((ℕ → ℕ) ⊕ (Bool)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (Bool))) := ⟨fact62DXRQJVNWLR, factBRKCCUCUPDFM, factHLSBVPK5UVSL, factH4KS6F5EAQMA, factF77IGQPUS6E7, factQF3J7PGCSNTE, factNUOJNBCKBHKN, fact4PY3QQ2OX5B6, factNUSKE26A6UQB, factKKERPVQXSKTB, fact27UG7EEPEIYR, factOA243YOBW5FG, factSTUOC5EHFYY3, fact7FIND2THAVNG, factSVFTGJQUJRUM, factDOHKXY5N624Q, fact74DUKL23YR3Z, factQP7KOJUDHY2M, factGDVZJFHLZIJ3, factQFQJDAZWDCBI, factXA4BM4FOMYPZ, factYTTVWHVMVOAO, factLC6EXIOKUTSK, factANVF6HBGERHD, factBX3PMUJODD7Q, factHJW65EAER72D, fact3RWMLMEMHZFK, factZIOSTQZKYCKI, factKJKCR7BZYROF, factB3RR3CLXES3C, fact2JX6PRMABPG4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((ℕ → ℕ) ⊕ (Bool)) = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  Core.mk_realises 2118654432 (dec_false fact62DXRQJVNWLR) (dec_false factBRKCCUCUPDFM) (dec_false factHLSBVPK5UVSL) (dec_false factH4KS6F5EAQMA) (dec_false factF77IGQPUS6E7) (dec_true factQF3J7PGCSNTE) (dec_true factNUOJNBCKBHKN) (dec_true fact4PY3QQ2OX5B6) (dec_true factNUSKE26A6UQB) (dec_false factKKERPVQXSKTB) (dec_false fact27UG7EEPEIYR) (dec_true factOA243YOBW5FG) (dec_true factSTUOC5EHFYY3) (dec_false fact7FIND2THAVNG) (dec_false factSVFTGJQUJRUM) (dec_false factDOHKXY5N624Q) (dec_false fact74DUKL23YR3Z) (dec_false factQP7KOJUDHY2M) (dec_false factGDVZJFHLZIJ3) (dec_true factQFQJDAZWDCBI) (dec_false factXA4BM4FOMYPZ) (dec_false factYTTVWHVMVOAO) (dec_true factLC6EXIOKUTSK) (dec_false factANVF6HBGERHD) (dec_false factBX3PMUJODD7Q) (dec_true factHJW65EAER72D) (dec_true fact3RWMLMEMHZFK) (dec_true factZIOSTQZKYCKI) (dec_true factKJKCR7BZYROF) (dec_true factB3RR3CLXES3C) (dec_true fact2JX6PRMABPG4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118654432 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (Bool)), inferInstance, ⟨factZQDBRRCKF7XB, factUT7N4N3IK6GH⟩, realises179⟩
-- 0010000000000000001011110000000: product(discrete-naturals, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness210 : (¬(PreconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (LocallyConnectedSpace ((ℕ) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℕ) × (ℕ → ℝ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (ℕ → ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ) × (ℕ → ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ) × (ℕ → ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (ℕ → ℝ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (ℕ → ℝ)), @OrderTopology ((ℕ) × (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (ℕ → ℝ)))) := ⟨fact3XO4YPV5PBHR, factDW5PAQ56AGFQ, factZ5RO3SXZQGPL, factN7WLAL6FUX3S, factBG5CVHLG4R7T, factQ6DM4L2ONFPK, factX6XAQUAGL2J7, factQDJPTK2YFUZE, factOECV4IBLWCUC, factEZ2CEDYUEU3L, factUKJDBQ576OBI, fact4YOOJIVEY4Y7, factJK7XWBTDWD33, factZQUYXT6LRLES, factBVDBLJASOLFT, factYU2JFHNMVDIV, factUDFNAYI62JDV, factIPU6YRUAWTZQ, factFMETBTUQSCIG, factSKJVHJSRIQU4, factO6QHRVHXZNXA, fact4MJENP62OWCJ, factJPILINBOP36C, factVUHAC5REE4JB, fact454GRV7NZVLB, fact3JEF2UBKUV3Q, factEGLJKSN6HTY6, factCGVPOBEPJA2V, fact32BCSRB62FZN, factPF5LUZI6VMWD, factHNAZIKSIMQGU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow ((ℕ) × (ℕ → ℝ)) = (fun i ↦ (15990788 : Nat).testBit i.val) :=
  Core.mk_realises 15990788 (dec_false fact3XO4YPV5PBHR) (dec_false factDW5PAQ56AGFQ) (dec_true factZ5RO3SXZQGPL) (dec_false factN7WLAL6FUX3S) (dec_false factBG5CVHLG4R7T) (dec_false factQ6DM4L2ONFPK) (dec_false factX6XAQUAGL2J7) (dec_false factQDJPTK2YFUZE) (dec_false factOECV4IBLWCUC) (dec_false factEZ2CEDYUEU3L) (dec_false factUKJDBQ576OBI) (dec_false fact4YOOJIVEY4Y7) (dec_false factJK7XWBTDWD33) (dec_false factZQUYXT6LRLES) (dec_false factBVDBLJASOLFT) (dec_false factYU2JFHNMVDIV) (dec_false factUDFNAYI62JDV) (dec_false factIPU6YRUAWTZQ) (dec_true factFMETBTUQSCIG) (dec_false factSKJVHJSRIQU4) (dec_true factO6QHRVHXZNXA) (dec_true fact4MJENP62OWCJ) (dec_true factJPILINBOP36C) (dec_true factVUHAC5REE4JB) (dec_false fact454GRV7NZVLB) (dec_false fact3JEF2UBKUV3Q) (dec_false factEGLJKSN6HTY6) (dec_false factCGVPOBEPJA2V) (dec_false fact32BCSRB62FZN) (dec_false factPF5LUZI6VMWD) (dec_false factHNAZIKSIMQGU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15990788 : Nat).testBit i.val) :=
  ⟨((ℕ) × (ℕ → ℝ)), inferInstance, ⟨factM5FJO74SCBS7, factK2GBGIHGEBLQ⟩, realises210⟩
-- 0000000000001000000000000000000: sum(circle, high-dim-dispersion-polish-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), @OrderTopology ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) := ⟨factUDUPY4RUDSR3, factEUL2RD7B7BWZ, factVKBHLID3Q6KK, factFBRNEML6ADID, factCS75IVOKW343, fact2F2WBE6VDOWN, factJHKGJAGK6KJZ, factAG3FMT6FKJYM, factODA55OK34ITW, factIIEPDRQ4BOE4, factBCEQZFQ5VVWQ, factMHGMVDFQ2V77, factJXB5BVWSM2VM, fact2GZU6GMTGTW2, fact5CAGYHXCHV62, factGPFN5PUFDFED, factYOJNGYXRZHUD, factMF5QP2RADTCO, factQANTBPUHXL5X, factZ6XZVH5NVPO5, fact4LWF375UERHS, fact7FDQFWMI35QY, factDBTSOYLCO6XN, factFASG42IAOSAW, factEWVUGSSHCEAL, factU5H535UNJI7K, factWO35G373KV4T, factKIF37Q7G2SZ4, factWVCERRW5EK6T, fact7L5Y723ZDLYU, factE6SXS36JGJYY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) = (fun i ↦ (4096 : Nat).testBit i.val) :=
  Core.mk_realises 4096 (dec_false factUDUPY4RUDSR3) (dec_false factEUL2RD7B7BWZ) (dec_false factVKBHLID3Q6KK) (dec_false factFBRNEML6ADID) (dec_false factCS75IVOKW343) (dec_false fact2F2WBE6VDOWN) (dec_false factJHKGJAGK6KJZ) (dec_false factAG3FMT6FKJYM) (dec_false factODA55OK34ITW) (dec_false factIIEPDRQ4BOE4) (dec_false factBCEQZFQ5VVWQ) (dec_false factMHGMVDFQ2V77) (dec_true factJXB5BVWSM2VM) (dec_false fact2GZU6GMTGTW2) (dec_false fact5CAGYHXCHV62) (dec_false factGPFN5PUFDFED) (dec_false factYOJNGYXRZHUD) (dec_false factMF5QP2RADTCO) (dec_false factQANTBPUHXL5X) (dec_false factZ6XZVH5NVPO5) (dec_false fact4LWF375UERHS) (dec_false fact7FDQFWMI35QY) (dec_false factDBTSOYLCO6XN) (dec_false factFASG42IAOSAW) (dec_false factEWVUGSSHCEAL) (dec_false factU5H535UNJI7K) (dec_false factWO35G373KV4T) (dec_false factKIF37Q7G2SZ4) (dec_false factWVCERRW5EK6T) (dec_false fact7L5Y723ZDLYU) (dec_false factE6SXS36JGJYY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4096 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), inferInstance, ⟨factRM6FLKN2ES6N, factQMJKFC3RN7QG⟩, realises230⟩
-- 0000010000011000000000000000000: sum(cantor-set, high-dim-dispersion-polish-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) := ⟨fact35KPN5J7V22H, factZVWYEGJ642MB, factI4235PVDBNUR, fact5YXJL3A5YVIU, fact425MSCMC2POG, fact34V373TTP56Z, fact4AAVS2G7S7U7, factYT5K7NFXQGJK, fact2OMM7YJPV4LC, factTX6EJI5Q35F3, factXRWS66SWNMQN, factHJK7ST3XEYVY, factFYEYUX2XWHLW, factLOIPPHL7Q4HF, fact5QV5FXUVWZ3Q, fact6LK7FODDIPVU, factUNRBKMVNGVF7, fact5VH3THWAETO3, factKABT4S7BUX3M, factPVMALTHBFRK4, factHBCLQ3EBNZJH, fact7YLVJAVF6JO5, factGKUWIXPLOYAJ, fact7SDNG66MSXQB, factL6IFVNDDWFRX, fact6JHENE63Y77Y, factPXMLV4OTOC5A, factLDKL3OTBYI56, fact4EIW5SJPCINX, factELMDTNX7VNLN, factQC4QR4BHOZOR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) = (fun i ↦ (6176 : Nat).testBit i.val) :=
  Core.mk_realises 6176 (dec_false fact35KPN5J7V22H) (dec_false factZVWYEGJ642MB) (dec_false factI4235PVDBNUR) (dec_false fact5YXJL3A5YVIU) (dec_false fact425MSCMC2POG) (dec_true fact34V373TTP56Z) (dec_false fact4AAVS2G7S7U7) (dec_false factYT5K7NFXQGJK) (dec_false fact2OMM7YJPV4LC) (dec_false factTX6EJI5Q35F3) (dec_false factXRWS66SWNMQN) (dec_true factHJK7ST3XEYVY) (dec_true factFYEYUX2XWHLW) (dec_false factLOIPPHL7Q4HF) (dec_false fact5QV5FXUVWZ3Q) (dec_false fact6LK7FODDIPVU) (dec_false factUNRBKMVNGVF7) (dec_false fact5VH3THWAETO3) (dec_false factKABT4S7BUX3M) (dec_false factPVMALTHBFRK4) (dec_false factHBCLQ3EBNZJH) (dec_false fact7YLVJAVF6JO5) (dec_false factGKUWIXPLOYAJ) (dec_false fact7SDNG66MSXQB) (dec_false factL6IFVNDDWFRX) (dec_false fact6JHENE63Y77Y) (dec_false factPXMLV4OTOC5A) (dec_false factLDKL3OTBYI56) (dec_false fact4EIW5SJPCINX) (dec_false factELMDTNX7VNLN) (dec_false factQC4QR4BHOZOR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6176 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), inferInstance, ⟨factQ2UPBRZYUUB2, factNWAPHZ66AY6B⟩, realises231⟩
-- 0000010000011000001000000000000: product(discrete-naturals-times-opc-discrete-naturals, high-dim-dispersion-polish-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness232 : (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(ContractibleSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), @OrderTopology ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)))) := ⟨factBVCUBHYNTRYY, factUSFH3XRYOVS5, factAAX77I4D7F5P, factCD77Q3XK6DX3, factFHX2PHI3YPWQ, factRETSNX2DTV3N, factUPCFYPBDGDTS, fact4V6JIFEQSHRL, fact2UL26JBVZIGV, factB7EOM5SM5J7W, factITSV5A45ALWJ, fact6URROOJJN25T, factXXG2XISWXF3U, factOEBYPLZU6V27, fact3Z5UOJX2NZH3, factLJ77QLUR2J2X, factF2DZGN27R3CB, fact63FJZ3SP4YCU, factUHKJ73DWR7AL, factDTZS6AMAFH4T, factIXRV7GE75SQP, factPRMLUATP2SZ6, factLKQFFCBKVDEJ, factLHIZG6P57DY4, factC5FV5XDNJTF5, factX5G7DC72WEFQ, fact7OCOKCDEC3JM, factFL37MWCFTA7K, fact6JRAXYEXBQCJ, factPE2MNI3RX3F5, factPZXZFVB63LRW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises232 : Core.studyRow ((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)) = (fun i ↦ (268320 : Nat).testBit i.val) :=
  Core.mk_realises 268320 (dec_false factBVCUBHYNTRYY) (dec_false factUSFH3XRYOVS5) (dec_false factAAX77I4D7F5P) (dec_false factCD77Q3XK6DX3) (dec_false factFHX2PHI3YPWQ) (dec_true factRETSNX2DTV3N) (dec_false factUPCFYPBDGDTS) (dec_false fact4V6JIFEQSHRL) (dec_false fact2UL26JBVZIGV) (dec_false factB7EOM5SM5J7W) (dec_false factITSV5A45ALWJ) (dec_true fact6URROOJJN25T) (dec_true factXXG2XISWXF3U) (dec_false factOEBYPLZU6V27) (dec_false fact3Z5UOJX2NZH3) (dec_false factLJ77QLUR2J2X) (dec_false factF2DZGN27R3CB) (dec_false fact63FJZ3SP4YCU) (dec_true factUHKJ73DWR7AL) (dec_false factDTZS6AMAFH4T) (dec_false factIXRV7GE75SQP) (dec_false factPRMLUATP2SZ6) (dec_false factLKQFFCBKVDEJ) (dec_false factLHIZG6P57DY4) (dec_false factC5FV5XDNJTF5) (dec_false factX5G7DC72WEFQ) (dec_false fact7OCOKCDEC3JM) (dec_false factFL37MWCFTA7K) (dec_false fact6JRAXYEXBQCJ) (dec_false factPE2MNI3RX3F5) (dec_false factPZXZFVB63LRW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (268320 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) × (TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space)), inferInstance, ⟨factPWYZKORLZSGT, factOKXRBTTK7BSP⟩, realises232⟩
-- 0000011100011000000100000000011: sum(discrete-naturals-times-opc-discrete-naturals, rsw-section-sum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness259 : (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(LocallyConnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (TotallyDisconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (TotallySeparatedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (¬(ZeroDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (¬(ContractibleSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(LocallyCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(SigmaCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(∃ o : LinearOrder ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)), @OrderTopology ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace))) := ⟨factXQ2XREXBGRPO, factVHWGNEZBYOV7, factRGM5GGXP6AQY, factWONDKMGPWYGT, factA4LVEBXEWMVL, factXTOLE6LAYIWP, factLXVY7RTUUVJ7, factIQ65O7BIBEUL, factVEPL2FS377IO, factULVPFJ6MTG2W, factR3HIQ2NRL2PI, factYEIQ2H7L2E7E, factH4KTBJY57QHH, factFHJTSE5NT6MT, factC27RBM3NJ3QD, factFWKMW2FSFLK2, factOFPBDOIIAOQP, factYG3SZ4NXHX24, factBBZKVYQCWKAS, factEYHU3W34543M, fact6BGNOM4YGONI, factY22I2JXKWXX4, factT6FIUJX2SOKK, factH2JL4GGVZWWG, fact2J57OGQCMYAB, factUBJEHREY4QDX, factJZ2AIT64SWHC, factPQSWSAHK2UIU, factJCT5UM3UYHVD, factOK2A3J6KPS5L, factVDINITHQHK2L⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises259 : Core.studyRow ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)) = (fun i ↦ (1611143392 : Nat).testBit i.val) :=
  Core.mk_realises 1611143392 (dec_false factXQ2XREXBGRPO) (dec_false factVHWGNEZBYOV7) (dec_false factRGM5GGXP6AQY) (dec_false factWONDKMGPWYGT) (dec_false factA4LVEBXEWMVL) (dec_true factXTOLE6LAYIWP) (dec_true factLXVY7RTUUVJ7) (dec_true factIQ65O7BIBEUL) (dec_false factVEPL2FS377IO) (dec_false factULVPFJ6MTG2W) (dec_false factR3HIQ2NRL2PI) (dec_true factYEIQ2H7L2E7E) (dec_true factH4KTBJY57QHH) (dec_false factFHJTSE5NT6MT) (dec_false factC27RBM3NJ3QD) (dec_false factFWKMW2FSFLK2) (dec_false factOFPBDOIIAOQP) (dec_false factYG3SZ4NXHX24) (dec_false factBBZKVYQCWKAS) (dec_true factEYHU3W34543M) (dec_false fact6BGNOM4YGONI) (dec_false factY22I2JXKWXX4) (dec_false factT6FIUJX2SOKK) (dec_false factH2JL4GGVZWWG) (dec_false fact2J57OGQCMYAB) (dec_false factUBJEHREY4QDX) (dec_false factJZ2AIT64SWHC) (dec_false factPQSWSAHK2UIU) (dec_false factJCT5UM3UYHVD) (dec_true factOK2A3J6KPS5L) (dec_true factVDINITHQHK2L)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow259 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611143392 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.SumSpace)), inferInstance, ⟨factAAZZZUFGLW4E, factXCEORESGV53D⟩, realises259⟩
-- 0000011100011000000100000000111: sum(discrete-naturals-times-opc-discrete-naturals, rsw-two-coordinate-section)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness260 : (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(LocallyConnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (TotallyDisconnectedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (TotallySeparatedSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (¬(ZeroDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (¬(ContractibleSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(LocallyCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(SigmaCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(∃ o : LinearOrder ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)), @OrderTopology ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2))) := ⟨fact4OKQNYXUJRMI, fact2DYPSVSVHPXP, factRYJFILVPGKHW, factYRRBZJQNKV5H, factTR6TYYASAL4X, factS4FTR7VXU5H2, factFWHXEV2C5ACX, factCLICJZ7NLGXB, factLZCPGPDJFU3Y, factUUCXTSLHL765, factWUTQIGVBI2LN, factJFSAUWHTBLYZ, fact527F42MHRMTT, factUDSKABVHBKIO, factSLOAUYCSAILT, factJUEPNHKEERIC, factHONM5PSTWZZ3, fact4ZCGFMZXSKPL, fact4N6NGK2XV6H7, factI57BXBIDZOV4, factIO365MVURAR3, factHZMVWCVIFRVL, factQYXZ37V7I4BS, factY2YIMAT44GME, fact2KKDCD57NHV7, factTY7CQMLHSO22, factC3TKRVNZ7SS5, factNFGPVVSJTAYN, factEK3BDCCVQGRF, factDSL4HKPVHT3V, factZXL5A7NKP7TD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises260 : Core.studyRow ((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)) = (fun i ↦ (1879578848 : Nat).testBit i.val) :=
  Core.mk_realises 1879578848 (dec_false fact4OKQNYXUJRMI) (dec_false fact2DYPSVSVHPXP) (dec_false factRYJFILVPGKHW) (dec_false factYRRBZJQNKV5H) (dec_false factTR6TYYASAL4X) (dec_true factS4FTR7VXU5H2) (dec_true factFWHXEV2C5ACX) (dec_true factCLICJZ7NLGXB) (dec_false factLZCPGPDJFU3Y) (dec_false factUUCXTSLHL765) (dec_false factWUTQIGVBI2LN) (dec_true factJFSAUWHTBLYZ) (dec_true fact527F42MHRMTT) (dec_false factUDSKABVHBKIO) (dec_false factSLOAUYCSAILT) (dec_false factJUEPNHKEERIC) (dec_false factHONM5PSTWZZ3) (dec_false fact4ZCGFMZXSKPL) (dec_false fact4N6NGK2XV6H7) (dec_true factI57BXBIDZOV4) (dec_false factIO365MVURAR3) (dec_false factHZMVWCVIFRVL) (dec_false factQYXZ37V7I4BS) (dec_false factY2YIMAT44GME) (dec_false fact2KKDCD57NHV7) (dec_false factTY7CQMLHSO22) (dec_false factC3TKRVNZ7SS5) (dec_false factNFGPVVSJTAYN) (dec_true factEK3BDCCVQGRF) (dec_true factDSL4HKPVHT3V) (dec_true factZXL5A7NKP7TD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow260 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879578848 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) ⊕ (TopologyByExample.FiniteRSW.Cut 2)), inferInstance, ⟨factT3IMNQAQHHHE, factU4CFI3DWOTTC⟩, realises260⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
