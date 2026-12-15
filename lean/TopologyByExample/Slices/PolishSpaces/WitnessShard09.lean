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
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedExamples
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
import TopologyByExample.Theorems.FixedPlanes
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev spNSKPYBFQ5GEF := ((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev spR6SIHENCJKEH := (ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)
private noncomputable abbrev spB7DMHR6CRSDI := (ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp4UNLPG3HUDAP := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev spWDJ7L4KO7DCK := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev spOXP3OCDLEBYU := (TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)
private noncomputable abbrev spN7TTTTINLACA := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)
private noncomputable abbrev sp45WMJAAHYLK4 := (ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)
private noncomputable abbrev sp6B7YMGHM6N6Z := (TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)
private noncomputable abbrev spWUWHYI2UAGK5 := (ℕ → Bool) × (TopologyByExample.MetricFan)
private noncomputable abbrev spEKPG76WLE5DP := (ℕ → Bool) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev spR4YMBFZVOSLB := (ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp34OU77ILXAQO := ((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAMBQH76BDV23 : Nonempty (ℕ → unitInterval) := by
  have h2 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTP42SYIYD7WB : Nonempty TopologyByExample.InfiniteCage := by
  have h4 : Nonempty TopologyByExample.InfiniteCage := inferInstance
  exact h4
private theorem fact75DI25RESVHW : ¬(PreconnectedSpace (sp45WMJAAHYLK4)) :=
  have _h3 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h5 : Nonempty TopologyByExample.InfiniteCage := conditionTP42SYIYD7WB
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factSRZFMFJUEHJS : ¬(TopologyByExample.PathPreconnectedSpace (sp45WMJAAHYLK4)) :=
  have _h8 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h9 : Nonempty TopologyByExample.InfiniteCage := conditionTP42SYIYD7WB
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factTUU5ROIYJITM : ¬(LocallyConnectedSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_locallyConnectedSpace
private theorem factNX4FZUNLNINP : ¬(LocallyConnectedSpace (sp45WMJAAHYLK4)) :=
  propLogicEORSNBC7IGRK _ _ _ factTUU5ROIYJITM («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factNKMRUIWVVMFN : ¬(TopologyByExample.BiconnectedSpace (sp45WMJAAHYLK4)) :=
  propLogicHSOW4744KAQM _ _ fact75DI25RESVHW (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp45WMJAAHYLK4)))
private theorem factWVRJIV4XJWXS : ¬(TopologyByExample.HasCountableDispersionSet (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTJBMSXPZJS33 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factOGK2BEARZRT3 : ¬(TopologyByExample.HasDispersionPoint (sp45WMJAAHYLK4)) :=
  propLogicBTI3WTX5LYSO _ _ factWVRJIV4XJWXS (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp45WMJAAHYLK4)))
private theorem fact3H5WAK7BNVU6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factF3RVZ2P4MIDJ («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factCQMCACSMSUWK : ¬(TotallyDisconnectedSpace (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2KPDKFJQFP3S («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factRXLODK24RKZC : ¬(TotallySeparatedSpace (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQI3NFMB45YZB («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factPYRRJKPHX2JZ : ¬(ZeroDimensionalSpace (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKA4WW5HVOKBN («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact5JU5WJKEPDIM : ¬(TopologyByExample.ScatteredSpace (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJ36ZVPYVQGZI («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factBFFNO74K7WYN : ¬(DiscreteTopology (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYWXVSCYXAMHD («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factV3U3X4SN67UL : ¬(TopologyByExample.PunctiformSpace (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factF7PKZBPFNEF5 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factOOJQWTPJXTAQ : ¬(ContractibleSpace (sp45WMJAAHYLK4)) :=
  propLogicHSOW4744KAQM _ _ factSRZFMFJUEHJS (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp45WMJAAHYLK4)))
private theorem factE72R2FKZYU42 : ¬(TopologyByExample.FixedPointProperty (sp45WMJAAHYLK4)) :=
  propLogicBTI3WTX5LYSO _ _ fact75DI25RESVHW (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp45WMJAAHYLK4)))
private theorem factVLQ5L6PTRPKC : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_weaklyLocallyCompactSpace
private theorem factDLNWC6OMKIBP : ¬(CompactSpace TopologyByExample.InfiniteCage) :=
  propLogicHSOW4744KAQM _ _ factVLQ5L6PTRPKC (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact2CTRQXBSUNFP : ¬(CompactSpace (sp45WMJAAHYLK4)) :=
  propLogicEORSNBC7IGRK _ _ _ factDLNWC6OMKIBP («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factEXTHJ2OIYQSR : ¬(LocallyCompactSpace TopologyByExample.InfiniteCage) :=
  propLogicHSOW4744KAQM _ _ factVLQ5L6PTRPKC (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem factEA5KOBXKHVXY : ¬(LocallyCompactSpace (sp45WMJAAHYLK4)) :=
  propLogicEORSNBC7IGRK _ _ _ factEXTHJ2OIYQSR («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factBF5QE6I6YUDI : SigmaCompactSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.sigmaCompactSpace
private theorem factPQEMSTN2U6XH : SigmaCompactSpace (sp45WMJAAHYLK4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYRAJRO6SDM3F factBF5QE6I6YUDI («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factCAUW4L77NP6F : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQ5ECNQGK56BM («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factUMZ6BN2YAUEF : PreconnectedSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.preconnectedSpace
private theorem factLWT5JEBZT2UC : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.isCompletelyMetrizableSpace
private theorem factR5VQLBDU2AQ3 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteCage :=
  propLogic2ONNXVYZFURY _ _ factLWT5JEBZT2UC (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteCage)))
private theorem factLZUQFJTU7EV6 : T2Space TopologyByExample.InfiniteCage :=
  propLogic2ONNXVYZFURY _ _ factR5VQLBDU2AQ3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteCage)))
private theorem fact2YBQ7PIMIDHO : T1Space TopologyByExample.InfiniteCage :=
  propLogicOVQ5B3QYRHE2 _ _ factLZUQFJTU7EV6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteCage)))
private theorem fact7PECR5IPABSH : ¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_fixedPointProperty
private theorem factHWRZVKZBIUVK : ¬(Subsingleton TopologyByExample.InfiniteCage) :=
  have _h58 : Nonempty TopologyByExample.InfiniteCage := conditionTP42SYIYD7WB
  propLogicBTI3WTX5LYSO _ _ fact7PECR5IPABSH (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.InfiniteCage)))
private theorem factO5XLEHKHXIKK : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteCage) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factUMZ6BN2YAUEF fact2YBQ7PIMIDHO factHWRZVKZBIUVK (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteCage)))
private theorem factRY2KM7KLNY53 : ¬(TopologyByExample.HasIsolatedPoint (sp45WMJAAHYLK4)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factP3LUBKOVAP6F factO5XLEHKHXIKK («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact64UHLFAGXNXX : ¬(TopologyByExample.HomogeneousSpace (sp45WMJAAHYLK4)) :=
  have _h63 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  have _h64 : Nonempty TopologyByExample.InfiniteCage := conditionTP42SYIYD7WB
  propLogic3ER27UTIWHRY _ _ _ Shared01.factNQDZCFWX5QJK factTUU5ROIYJITM («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factN7GJHPUR3N2I : ¬(TopologyByExample.BihomogeneousSpace (sp45WMJAAHYLK4)) :=
  propLogicHSOW4744KAQM _ _ fact64UHLFAGXNXX (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp45WMJAAHYLK4)))
private theorem factPUWPYIVZZDEE : TopologyByExample.EuclideanEmbeddable TopologyByExample.InfiniteCage := TopologyByExample.EuclideanEmbeddable.spatial
private theorem factLDT2Q6AW3KFK : SecondCountableTopology TopologyByExample.InfiniteCage :=
  propLogic2ONNXVYZFURY _ _ factPUWPYIVZZDEE (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.InfiniteCage)))
private theorem factCZ6EF3AU6QJP : SecondCountableTopology (sp45WMJAAHYLK4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factS5GX4FV7JWLI factLDT2Q6AW3KFK («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factO7LQI4GJGLIK : T2Space (sp45WMJAAHYLK4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUXJ7D6G5HHIW factLZUQFJTU7EV6 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factNUZZIBBVZRUF : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp45WMJAAHYLK4)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factPQEMSTN2U6XH factCZ6EF3AU6QJP factO7LQI4GJGLIK factEA5KOBXKHVXY (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp45WMJAAHYLK4)))
private theorem fact6TXBDBEZHIGE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp45WMJAAHYLK4)) :=
  propLogicHSOW4744KAQM _ _ factN7GJHPUR3N2I (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp45WMJAAHYLK4)))
private theorem factJ7K2PNOBRBLI : ¬(TopologyByExample.RigidSpace (sp45WMJAAHYLK4)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.fact72APRJYHN4C3 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factXIRK64XTCIRQ : ¬(TopologyByExample.LocallyOrderableSpace (sp45WMJAAHYLK4)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factZUWJIQY3SYHL («conditional_rule.sum-locally-orderable-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6VX5AC2FIGUB : ¬(∃ o : LinearOrder (sp45WMJAAHYLK4), @OrderTopology (sp45WMJAAHYLK4) _ o.toPreorder) := by
  have h83 : (∃ o : LinearOrder (sp45WMJAAHYLK4), @OrderTopology (sp45WMJAAHYLK4) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (sp45WMJAAHYLK4)) := by
    clear * -
    let X : Type _ := sp45WMJAAHYLK4
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (sp45WMJAAHYLK4))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (sp45WMJAAHYLK4))
  have h80 : ¬(∃ o : LinearOrder (sp45WMJAAHYLK4), @OrderTopology (sp45WMJAAHYLK4) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (sp45WMJAAHYLK4), @OrderTopology (sp45WMJAAHYLK4) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (sp45WMJAAHYLK4)) factXIRK64XTCIRQ h83
  exact h80
private theorem factITU7DUAYNZDB : ¬(TopologyByExample.EmbeddableInRealLine (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5RKWKV5355FK («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factWVWTH7G2IC4E : ¬(TopologyByExample.DimAtMostOneSpace (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIYGJA6MDKTFW («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factTWD37IRA3P3B : ¬(TopologyByExample.FiniteDimensionalSpace (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factF3W4W6S3WKGI («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factHS3BRJETEYUV : ¬(TopologyByExample.CountableDimensionalSpace (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factO2N2KQGDDZQF («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factOUQOM5IRTYO3 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp45WMJAAHYLK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJLYLL7HX5NB5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factEFNJXSYV5EZL : TopologicalSpace.IsCompletelyMetrizableSpace (sp45WMJAAHYLK4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOZOYN7CDL3EK factLWT5JEBZT2UC («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem factFNVDYV6D25J7 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteCage :=
  propLogic2ONNXVYZFURY _ _ factLDT2Q6AW3KFK (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact7LCZVBTABPXQ : TopologicalSpace.SeparableSpace (sp45WMJAAHYLK4) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJXJGZP5NLAMX factFNVDYV6D25J7 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLTEHJQAX7S7X : Nonempty TopologyByExample.MetricFan := by
  have h101 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h101
private theorem factXALQGHHXCTTI : ¬(PreconnectedSpace (sp6B7YMGHM6N6Z)) :=
  have _h102 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h103 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact2FXCZCOBBI43 : ¬(TopologyByExample.PathPreconnectedSpace (sp6B7YMGHM6N6Z)) :=
  have _h106 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h107 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact3VFYBVM7UFV2 : ¬(LocallyConnectedSpace TopologyByExample.MetricFan) :=
  propLogicIKPKEEQQCJIO _ _ _ _ Shared01.factXPC5LIWDRTCY Shared01.factMT3BYO5IL56M Shared01.fact7WSWFO65MDNI (fun _ _ _ ↦ «conditional_rule.locally-connected-completely-metrizable-totally-path-disconnected-implies-discrete» (X := (TopologyByExample.MetricFan)))
private theorem factJLVID5V6WCU4 : ¬(LocallyConnectedSpace (sp6B7YMGHM6N6Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3VFYBVM7UFV2 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factTOML2TVU4RGD : ¬(TopologyByExample.BiconnectedSpace (sp6B7YMGHM6N6Z)) :=
  propLogicHSOW4744KAQM _ _ factXALQGHHXCTTI (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6B7YMGHM6N6Z)))
private theorem factBNUZTB2G2HWM : ¬(TopologyByExample.HasCountableDispersionSet (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTJBMSXPZJS33 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factVNWESD2KZ3EV : ¬(TopologyByExample.HasDispersionPoint (sp6B7YMGHM6N6Z)) :=
  propLogicBTI3WTX5LYSO _ _ factBNUZTB2G2HWM (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6B7YMGHM6N6Z)))
private theorem factEK5EEDZ74NG3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF3RVZ2P4MIDJ («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factM7NGDGJLHP3F : ¬(TotallyDisconnectedSpace (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2KPDKFJQFP3S («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factETDIWAGLOGZI : ¬(TotallySeparatedSpace (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQI3NFMB45YZB («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factLKQX72AFEGFU : ¬(ZeroDimensionalSpace (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKA4WW5HVOKBN («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factVEPOD26SEVBP : ¬(TopologyByExample.ScatteredSpace (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJ36ZVPYVQGZI («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factK7HQFXDWQ6NN : ¬(DiscreteTopology (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factYWXVSCYXAMHD («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factDEEAXISVB7JN : ¬(TopologyByExample.PunctiformSpace (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF7PKZBPFNEF5 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factRAFZQNTRRKDK : ¬(ContractibleSpace (sp6B7YMGHM6N6Z)) :=
  propLogicHSOW4744KAQM _ _ fact2FXCZCOBBI43 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6B7YMGHM6N6Z)))
private theorem factBEXHZUWUSQ5E : ¬(TopologyByExample.FixedPointProperty (sp6B7YMGHM6N6Z)) :=
  propLogicBTI3WTX5LYSO _ _ factXALQGHHXCTTI (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6B7YMGHM6N6Z)))
private theorem factORB426TDSGG5 : ¬(CompactSpace (sp6B7YMGHM6N6Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDAFX44QMVXGW («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact3TETDIQMLMJR : ¬(LocallyCompactSpace (sp6B7YMGHM6N6Z)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTVLOJC6BEBBY («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factKEBATVDDUNLA : SigmaCompactSpace (sp6B7YMGHM6N6Z) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7WPSLWB3CGTB Shared01.factYRAJRO6SDM3F («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factUVPUBRQISYCQ : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQ5ECNQGK56BM («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factMW53CZSHTLSO : TopologyByExample.HasIsolatedPoint (sp6B7YMGHM6N6Z) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factJWS25PER4B6G («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factRWII3BZGJGMT : ¬(TopologyByExample.HomogeneousSpace (sp6B7YMGHM6N6Z)) :=
  have _h148 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h149 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  propLogicTFPEMK7M3Q2Y _ _ _ fact3VFYBVM7UFV2 Shared01.factNQDZCFWX5QJK («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factV5T363L6HKKM : ¬(TopologyByExample.BihomogeneousSpace (sp6B7YMGHM6N6Z)) :=
  propLogicHSOW4744KAQM _ _ factRWII3BZGJGMT (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6B7YMGHM6N6Z)))
private theorem factFIX5UJV6DWRZ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6B7YMGHM6N6Z)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared01.factA3NIYJQFF5WV Shared01.factS5GX4FV7JWLI Shared01.factOZFMTKGZF4FC Shared01.fact7WSWFO65MDNI («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factE25D4GRARRLO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6B7YMGHM6N6Z)) :=
  propLogicHSOW4744KAQM _ _ factV5T363L6HKKM (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6B7YMGHM6N6Z)))
private theorem factWFBYTPX2LRNS : ¬(TopologyByExample.RigidSpace (sp6B7YMGHM6N6Z)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact72APRJYHN4C3 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factB2WL5CH2KU3I : ¬(TopologyByExample.LocallyOrderableSpace (sp6B7YMGHM6N6Z)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factZUWJIQY3SYHL («conditional_rule.sum-locally-orderable-reflects» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZM7V5MVK7TGR : ¬(∃ o : LinearOrder (sp6B7YMGHM6N6Z), @OrderTopology (sp6B7YMGHM6N6Z) _ o.toPreorder) := by
  have h162 : (∃ o : LinearOrder (sp6B7YMGHM6N6Z), @OrderTopology (sp6B7YMGHM6N6Z) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (sp6B7YMGHM6N6Z)) := by
    clear * -
    let X : Type _ := sp6B7YMGHM6N6Z
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (sp6B7YMGHM6N6Z))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (sp6B7YMGHM6N6Z))
  have h159 : ¬(∃ o : LinearOrder (sp6B7YMGHM6N6Z), @OrderTopology (sp6B7YMGHM6N6Z) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (sp6B7YMGHM6N6Z), @OrderTopology (sp6B7YMGHM6N6Z) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (sp6B7YMGHM6N6Z)) factB2WL5CH2KU3I h162
  exact h159
private theorem factVT4MSWZTWGPN : ¬(TopologyByExample.EmbeddableInRealLine (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5RKWKV5355FK («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factNLFY4RBUI6AX : ¬(TopologyByExample.DimAtMostOneSpace (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIYGJA6MDKTFW («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factTUAHDW5UUPXV : ¬(TopologyByExample.FiniteDimensionalSpace (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF3W4W6S3WKGI («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factXVQBXACGQE3U : ¬(TopologyByExample.CountableDimensionalSpace (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factO2N2KQGDDZQF («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact3NXFB6LRG5W5 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6B7YMGHM6N6Z)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJLYLL7HX5NB5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factCESCVCTY54IS : TopologicalSpace.IsCompletelyMetrizableSpace (sp6B7YMGHM6N6Z) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXPC5LIWDRTCY Shared01.factOZOYN7CDL3EK («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factVC4M4UNOWSZ6 : TopologicalSpace.SeparableSpace (sp6B7YMGHM6N6Z) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factEOYQG2JCZF6E Shared01.factJXJGZP5NLAMX («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem factD3J7H33VOY2F : ¬(PreconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTU6VUFOSIE7D : Nonempty TopologyByExample.CompactCubes := by
  have h179 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h179
private theorem factO3PSOZ3BDVBA : ¬(PreconnectedSpace (spOXP3OCDLEBYU)) :=
  have _h178 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h180 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicEORSNBC7IGRK _ _ _ factD3J7H33VOY2F («conditional_rule.product-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factHRPPQ6XCQUAJ : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes) :=
  propLogicBTI3WTX5LYSO _ _ factD3J7H33VOY2F (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem factW5NEBKVK6IUV : ¬(TopologyByExample.PathPreconnectedSpace (spOXP3OCDLEBYU)) :=
  have _h185 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h186 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicEORSNBC7IGRK _ _ _ factHRPPQ6XCQUAJ («conditional_rule.product-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factMCJUWNZ2SPXL : ¬(LocallyConnectedSpace (spOXP3OCDLEBYU)) :=
  have _h189 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h190 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact65CYMTC5HQS6 («conditional_rule.product-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factYTVZRCG53ZAP : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes) :=
  propLogicHSOW4744KAQM _ _ factD3J7H33VOY2F (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem factMFEUXVXTBEEH : ¬(TopologyByExample.BiconnectedSpace (spOXP3OCDLEBYU)) :=
  have _h195 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h196 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicYVBQRYXDBRBZ _ _ _ factYTVZRCG53ZAP («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factKTC6EO2WOQYI : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factEUD64BZTMS5R (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)))
private theorem factACEK3664IIHR : ¬(TopologyByExample.HasDispersionPoint (spOXP3OCDLEBYU)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factKTC6EO2WOQYI («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factQ4SK7CNMVSKK : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spOXP3OCDLEBYU)) :=
  have _h203 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h204 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicEORSNBC7IGRK _ _ _ Shared01.factN346WXLYRYZG («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factJGLHUFWOFVPT : ¬(TotallyDisconnectedSpace (spOXP3OCDLEBYU)) :=
  have _h207 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h208 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUVBDUXRH3ZXR («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factQTRL77UWNYPZ : ¬(TotallySeparatedSpace (spOXP3OCDLEBYU)) :=
  have _h211 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h212 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBJVEXTMOLXU3 («conditional_rule.product-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factBJRJ2IITP3EZ : ¬(ZeroDimensionalSpace (spOXP3OCDLEBYU)) :=
  have _h215 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h216 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEIUP33AT2JFL («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factPAHZFMQVMEH2 : ¬(TopologyByExample.ScatteredSpace (spOXP3OCDLEBYU)) :=
  have _h219 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h220 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBZI4FXRW4LW6 («conditional_rule.product-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factPO65QDB52SCA : ¬(DiscreteTopology (spOXP3OCDLEBYU)) :=
  have _h223 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicFMFBO3QBI4TO _ _ Shared01.fact7WSWFO65MDNI («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factJCCESCZHQDFK : ¬(TopologyByExample.PunctiformSpace (spOXP3OCDLEBYU)) :=
  have _h226 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h227 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact4LHF5CT2445M («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factGZMOALZT3LYZ : ¬(TopologyByExample.HasCountableDispersionSet (spOXP3OCDLEBYU)) :=
  have _h230 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h231 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factEUD64BZTMS5R («conditional_rule.product-has-countable-dispersion-set-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factZRAVH5REPDE2 : ¬(ContractibleSpace TopologyByExample.CompactCubes) :=
  propLogicHSOW4744KAQM _ _ factHRPPQ6XCQUAJ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompactCubes)))
private theorem factTATQ5WZQOEFB : ¬(ContractibleSpace (spOXP3OCDLEBYU)) :=
  propLogicEORSNBC7IGRK _ _ _ factZRAVH5REPDE2 («conditional_rule.product-contractible» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factNWOK7AR5RJKI : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes) :=
  propLogicBTI3WTX5LYSO _ _ factD3J7H33VOY2F (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem factGKL6QQBCCEYZ : ¬(TopologyByExample.FixedPointProperty (spOXP3OCDLEBYU)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factNWOK7AR5RJKI («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factUBRL6OIBK5LW : ¬(CompactSpace (spOXP3OCDLEBYU)) :=
  have _h242 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h243 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDAFX44QMVXGW («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factEVZ7NDPXADPT : ¬(LocallyCompactSpace (spOXP3OCDLEBYU)) :=
  have _h246 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h247 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicAQEP42RROULG _ _ _ Shared01.factTVLOJC6BEBBY («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factWLI4UANUN4HU : SigmaCompactSpace (spOXP3OCDLEBYU) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact7WPSLWB3CGTB Shared01.fact5JU2GMBWFFNW (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factP7WDXHNPP3W6 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spOXP3OCDLEBYU)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factUCKLWCRCGM3D Shared01.fact734EQTAX3J3O («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factO5E4D3CPOPWW : ¬(TopologyByExample.HasIsolatedPoint (spOXP3OCDLEBYU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRZ7IEOGQSINB («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factTNOK4W3N7QZX : ¬(WeaklyLocallyCompactSpace (spOXP3OCDLEBYU)) :=
  have _h257 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h258 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact67LASIFB6W6A («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factOHT4UJHWGN5P : ¬(TopologyByExample.HomogeneousSpace (spOXP3OCDLEBYU)) :=
  propLogicNBUBIG26CRZ5 _ _ _ factTNOK4W3N7QZX factP7WDXHNPP3W6 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (spOXP3OCDLEBYU)) (h2 := h2))
private theorem factOZY4ZGHAOYXO : ¬(TopologyByExample.BihomogeneousSpace (spOXP3OCDLEBYU)) :=
  propLogicHSOW4744KAQM _ _ factOHT4UJHWGN5P (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spOXP3OCDLEBYU)))
private theorem factRRMITYNBSDKP : SecondCountableTopology (spOXP3OCDLEBYU) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factA3NIYJQFF5WV Shared01.factC4HFFYA3SET3 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factECOFZENSFHGZ : T2Space (spOXP3OCDLEBYU) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factRNFY5DU2ME4R Shared01.factEADCBPLLLNCW (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factPMJF3Y6J6EWZ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spOXP3OCDLEBYU)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factWLI4UANUN4HU factRRMITYNBSDKP factECOFZENSFHGZ factEVZ7NDPXADPT (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spOXP3OCDLEBYU)))
private theorem fact2MMIBVZPGDZC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spOXP3OCDLEBYU)) :=
  propLogicHSOW4744KAQM _ _ factOZY4ZGHAOYXO (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spOXP3OCDLEBYU)))
private theorem factLQ224TFXD2YL : ¬(TopologyByExample.RigidSpace (spOXP3OCDLEBYU)) :=
  have _h272 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h273 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factIRV2KEY44AOZ («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factW6RBYTVU5X7U : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := by
  have h277 : (SecondCountableTopology TopologyByExample.CompactCubes) → (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompactCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
  have h276 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) Shared01.factC4HFFYA3SET3 Shared01.factLIIWFY3TOXAQ h277
  exact h276
private theorem factB4EEOKUIQ7JM : ¬(∃ o : LinearOrder (spOXP3OCDLEBYU), @OrderTopology (spOXP3OCDLEBYU) _ o.toPreorder) :=
  have _h278 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h279 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicR6F25WCI4NXW _ _ _ _ _ Shared01.fact4MWDKTT6UQMA factW6RBYTVU5X7U («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factAQGFOOLYKA3S : ¬(TopologyByExample.EmbeddableInRealLine (spOXP3OCDLEBYU)) :=
  have _h282 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h283 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factLIIWFY3TOXAQ («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factQXBFFQD6BZIW : ¬(TopologyByExample.DimAtMostOneSpace (spOXP3OCDLEBYU)) :=
  have _h286 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h287 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factT5PGSBOO25PM («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factCJUMWIAANVTC : ¬(TopologyByExample.FiniteDimensionalSpace (spOXP3OCDLEBYU)) :=
  have _h290 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h291 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factLSXSSQPDTHM3 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factFBMYSUW4ULSZ : TopologyByExample.CountableDimensionalSpace (spOXP3OCDLEBYU) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factI7SISAFIDX6O Shared01.factGPTAKFMAMJB3 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factGFWQMKBS77SQ : TopologicalSpace.MetrizableSpace (spOXP3OCDLEBYU) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factKVG7BRSLOABO Shared01.factYPUGB2DEYQL6 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factLX7KY6PMCIW2 : PerfectlyNormalSpace (spOXP3OCDLEBYU) :=
  propLogic2ONNXVYZFURY _ _ factGFWQMKBS77SQ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (spOXP3OCDLEBYU)))
private theorem factAGKCVX7P7YQC : CompletelyNormalSpace (spOXP3OCDLEBYU) :=
  propLogicOVQ5B3QYRHE2 _ _ factLX7KY6PMCIW2 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (spOXP3OCDLEBYU)))
private theorem factZB2NKT22YUAY : TopologyByExample.WeaklyInfiniteDimensionalSpace (spOXP3OCDLEBYU) :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factRRMITYNBSDKP factAGKCVX7P7YQC factFBMYSUW4ULSZ (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (spOXP3OCDLEBYU)))
private theorem factDG3FEZXMRY3R : TopologicalSpace.IsCompletelyMetrizableSpace (spOXP3OCDLEBYU) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factXPC5LIWDRTCY Shared01.factNBQMXDLUH76T (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factWWM6QOKB5UIU : TopologicalSpace.SeparableSpace (spOXP3OCDLEBYU) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factEOYQG2JCZF6E Shared01.fact4ZYBHEO5WNRB (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factKY73VNH3RLTD : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_homogeneousSpace
private theorem fact6VJQTJLGS3IW : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes) :=
  propLogicHSOW4744KAQM _ _ factKY73VNH3RLTD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CompactCubes)))
private theorem factPFMDTOCGUNXE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes) :=
  propLogicHSOW4744KAQM _ _ fact6VJQTJLGS3IW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CompactCubes)))
private theorem factGRQFP7SUQ7IN : ¬(PreconnectedSpace (spN7TTTTINLACA)) :=
  have _h312 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h313 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factGVNITUS7L77Q : ¬(TopologyByExample.PathPreconnectedSpace (spN7TTTTINLACA)) :=
  have _h316 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h317 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact5PEHNLACZHUR : ¬(LocallyConnectedSpace (spN7TTTTINLACA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact65CYMTC5HQS6 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factF7WR3CCAJJFJ : ¬(TopologyByExample.BiconnectedSpace (spN7TTTTINLACA)) :=
  propLogicHSOW4744KAQM _ _ factGRQFP7SUQ7IN (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spN7TTTTINLACA)))
private theorem factUO4HWYQCUKOF : ¬(TopologyByExample.HasCountableDispersionSet (spN7TTTTINLACA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEUD64BZTMS5R («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factPYFULMU3S2E5 : ¬(TopologyByExample.HasDispersionPoint (spN7TTTTINLACA)) :=
  propLogicBTI3WTX5LYSO _ _ factUO4HWYQCUKOF (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spN7TTTTINLACA)))
private theorem factNAXWM625BUIQ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spN7TTTTINLACA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factN346WXLYRYZG («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factU3IMLO2COPLS : ¬(TotallyDisconnectedSpace (spN7TTTTINLACA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUVBDUXRH3ZXR («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factBDEZFTRC5LUX : ¬(TotallySeparatedSpace (spN7TTTTINLACA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBJVEXTMOLXU3 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factSJBYBRGJCZ3Z : ¬(ZeroDimensionalSpace (spN7TTTTINLACA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEIUP33AT2JFL («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factQPAU36KXZ4JR : ¬(TopologyByExample.ScatteredSpace (spN7TTTTINLACA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBZI4FXRW4LW6 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factZ4WR3MTXQDWE : ¬(DiscreteTopology (spN7TTTTINLACA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factA67Z4XPBTSIL («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factUNKORBZZB4KZ : ¬(TopologyByExample.PunctiformSpace (spN7TTTTINLACA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact4LHF5CT2445M («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factGJ5NX6DUHYQF : ¬(ContractibleSpace (spN7TTTTINLACA)) :=
  propLogicHSOW4744KAQM _ _ factGVNITUS7L77Q (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spN7TTTTINLACA)))
private theorem factGTVKNVHF7V7B : ¬(TopologyByExample.FixedPointProperty (spN7TTTTINLACA)) :=
  propLogicBTI3WTX5LYSO _ _ factGRQFP7SUQ7IN (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spN7TTTTINLACA)))
private theorem factRMBZWPBLZ7ZM : ¬(CompactSpace (spN7TTTTINLACA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDAFX44QMVXGW («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factA4P6O2YDH4PG : ¬(LocallyCompactSpace (spN7TTTTINLACA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTVLOJC6BEBBY («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact2F3Z3YVMENZM : SigmaCompactSpace (spN7TTTTINLACA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7WPSLWB3CGTB Shared01.fact5JU2GMBWFFNW («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact4AFWOIXUX6PD : ¬(TopologyByExample.NowhereLocallyCompactSpace (spN7TTTTINLACA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact734EQTAX3J3O («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factNSMFLRGEGK2Q : TopologyByExample.HasIsolatedPoint (spN7TTTTINLACA) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factJWS25PER4B6G («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factHOFYVIU4N77B : ¬(TopologyByExample.HomogeneousSpace (spN7TTTTINLACA)) :=
  have _h356 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h357 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared01.factNOND76Q2SXA5 Shared01.factUVBDUXRH3ZXR («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factQEECBOQY34SM : ¬(TopologyByExample.BihomogeneousSpace (spN7TTTTINLACA)) :=
  propLogicHSOW4744KAQM _ _ factHOFYVIU4N77B (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spN7TTTTINLACA)))
private theorem factAAH5YP6KX274 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spN7TTTTINLACA)) :=
  propLogicO7MRA3QZIUNU _ _ _ _ _ _ _ Shared01.factA3NIYJQFF5WV Shared01.factC4HFFYA3SET3 Shared01.factOZFMTKGZF4FC Shared01.fact7WSWFO65MDNI («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factDPOYAWJMKIQT : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spN7TTTTINLACA)) :=
  propLogicHSOW4744KAQM _ _ factQEECBOQY34SM (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spN7TTTTINLACA)))
private theorem factVISEYUZJPPPR : ¬(TopologyByExample.RigidSpace (spN7TTTTINLACA)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factIRV2KEY44AOZ («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factAO2XCU22FBY5 : SecondCountableTopology (spN7TTTTINLACA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factA3NIYJQFF5WV Shared01.factC4HFFYA3SET3 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact2P77RXBQHXGD : ¬(TopologyByExample.EmbeddableInRealLine (spN7TTTTINLACA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLIIWFY3TOXAQ («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27FT5NTHN2OD : ¬(∃ o : LinearOrder (spN7TTTTINLACA), @OrderTopology (spN7TTTTINLACA) _ o.toPreorder) := by
  have h372 : (SecondCountableTopology (spN7TTTTINLACA)) → (∃ o : LinearOrder (spN7TTTTINLACA), @OrderTopology (spN7TTTTINLACA) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spN7TTTTINLACA)) := by
    clear * -
    let X : Type _ := spN7TTTTINLACA
    intro h1 h2
    let : SecondCountableTopology (spN7TTTTINLACA) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spN7TTTTINLACA))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spN7TTTTINLACA))
  have h367 : ¬(∃ o : LinearOrder (spN7TTTTINLACA), @OrderTopology (spN7TTTTINLACA) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spN7TTTTINLACA)) (∃ o : LinearOrder (spN7TTTTINLACA), @OrderTopology (spN7TTTTINLACA) _ o.toPreorder) (SecondCountableTopology (spN7TTTTINLACA)) factAO2XCU22FBY5 fact2P77RXBQHXGD h372
  exact h367
private theorem factGXXMRP6T3FGS : ¬(TopologyByExample.DimAtMostOneSpace (spN7TTTTINLACA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factT5PGSBOO25PM («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact73QDC2H2N4CZ : ¬(TopologyByExample.FiniteDimensionalSpace (spN7TTTTINLACA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLSXSSQPDTHM3 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact2K67WR7KJGBT : TopologyByExample.CountableDimensionalSpace (spN7TTTTINLACA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factI7SISAFIDX6O Shared01.factGPTAKFMAMJB3 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factIOTCQXRJHSSJ : TopologyByExample.WeaklyInfiniteDimensionalSpace (spN7TTTTINLACA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTPZJPXF2GM35 Shared01.factSUOTT6NUVB2T («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factPBYA2RH3SITR : TopologicalSpace.IsCompletelyMetrizableSpace (spN7TTTTINLACA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXPC5LIWDRTCY Shared01.factNBQMXDLUH76T («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem factZG64QOHAWLG6 : TopologicalSpace.SeparableSpace (spN7TTTTINLACA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEOYQG2JCZF6E Shared01.fact4ZYBHEO5WNRB («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h387 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYT6SIA4DIKZK : Nonempty (ℝ × ℝ) := by
  have h388 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h388
  have h389 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h389
  have h386 : Nonempty (ℝ × ℝ) := inferInstance
  exact h386
private theorem fact4SKOJ6NZ5U2L : ¬(PreconnectedSpace (spR4YMBFZVOSLB)) :=
  have _h390 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h391 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factRS3MIU43UBOW : ¬(TopologyByExample.PathPreconnectedSpace (spR4YMBFZVOSLB)) :=
  have _h394 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h395 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact2JU2THHAOLOE : ¬(LocallyConnectedSpace (spR4YMBFZVOSLB)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3VFYBVM7UFV2 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factDE7S5RSU6HF4 : ¬(TopologyByExample.BiconnectedSpace (spR4YMBFZVOSLB)) :=
  propLogicHSOW4744KAQM _ _ fact4SKOJ6NZ5U2L (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spR4YMBFZVOSLB)))
private theorem factA3K5OSW2RWBN : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
private theorem factGCE34627ICO7 : ¬(TopologyByExample.HasCountableDispersionSet (spR4YMBFZVOSLB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factA3K5OSW2RWBN («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factVLR2WUOWE74T : ¬(TopologyByExample.HasDispersionPoint (spR4YMBFZVOSLB)) :=
  propLogicBTI3WTX5LYSO _ _ factGCE34627ICO7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spR4YMBFZVOSLB)))
private theorem factS5H3A2KC76TZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h407 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h408 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ Shared01.factDQMQPY6ZDENH («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem factODZ7CDIWWPET : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spR4YMBFZVOSLB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factS5H3A2KC76TZ («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact4AYG33INMIC2 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h413 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h414 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ Shared01.factNL6WZINCSBOQ («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact6QKK7UYCITX7 : ¬(TotallyDisconnectedSpace (spR4YMBFZVOSLB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact4AYG33INMIC2 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factIVS2CLLDFUUU : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h419 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h420 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ Shared01.fact5NAPMU2TGSHO («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem factCOXKIA2VWD3D : ¬(TotallySeparatedSpace (spR4YMBFZVOSLB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factIVS2CLLDFUUU («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact5R7S7KECZ3LL : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h425 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h426 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ Shared01.factPSEDOHEBRWAM («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem factM34BS5YHPEYW : ¬(ZeroDimensionalSpace (spR4YMBFZVOSLB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact5R7S7KECZ3LL («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact5MKGE6OSU7QF : TopologyByExample.LocallyInjectivelyPathConnectedSpace ℝ := TopologyByExample.locallyInjectivelyPathConnectedSpace_of_normedSpace
private theorem fact42CRUXESDCYZ : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogicHXGCY2TARWSJ _ _ _ fact5MKGE6OSU7QF Shared01.factYQUULD2MIZOO (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (ℝ)))
private theorem factKLJK774SJHLQ : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h433 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h434 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ fact42CRUXESDCYZ («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem factEGKJPBMJZBQ3 : ¬(TopologyByExample.ScatteredSpace (spR4YMBFZVOSLB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factKLJK774SJHLQ («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factOBW4FKMFA6UD : ¬(DiscreteTopology (spR4YMBFZVOSLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7WSWFO65MDNI («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factNUO6Y3XDNYS6 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h441 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h442 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogic2A4QOZ2YRGUV _ _ Shared01.fact6YMX73T23BJ4 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem factJJPYBIZX7DZM : ¬(TopologyByExample.PunctiformSpace (spR4YMBFZVOSLB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factNUO6Y3XDNYS6 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factXVXXKK2YW3QZ : ¬(ContractibleSpace (spR4YMBFZVOSLB)) :=
  propLogicHSOW4744KAQM _ _ factRS3MIU43UBOW (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spR4YMBFZVOSLB)))
private theorem factQJMOPT3ZOZ2F : ¬(TopologyByExample.FixedPointProperty (spR4YMBFZVOSLB)) :=
  propLogicBTI3WTX5LYSO _ _ fact4SKOJ6NZ5U2L (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spR4YMBFZVOSLB)))
private theorem factYBM4EAE2KADC : ¬(CompactSpace (spR4YMBFZVOSLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDAFX44QMVXGW («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factLPU2L7DIMTQF : ¬(LocallyCompactSpace (spR4YMBFZVOSLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTVLOJC6BEBBY («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factSKR3U6H5BBK7 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared01.factEFEUQ6U46UPG Shared01.factEFEUQ6U46UPG (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact2ELMAPEHWMUJ : SigmaCompactSpace (spR4YMBFZVOSLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factSKR3U6H5BBK7 Shared01.fact7WPSLWB3CGTB («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factTSU4NAJUMJY6 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spR4YMBFZVOSLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUCKLWCRCGM3D («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factKPW4PY6GWJ4E : TopologyByExample.HasIsolatedPoint (spR4YMBFZVOSLB) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factJWS25PER4B6G («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factIAOXE2KYRFPE : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared01.fact7DCE5OJAYXNO Shared01.fact7DCE5OJAYXNO (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact6TEX7IFBBGPT : ¬(TopologyByExample.HomogeneousSpace (spR4YMBFZVOSLB)) :=
  have _h464 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h465 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic3ER27UTIWHRY _ _ _ factIAOXE2KYRFPE fact3VFYBVM7UFV2 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factVCFZZESPS7RO : ¬(TopologyByExample.BihomogeneousSpace (spR4YMBFZVOSLB)) :=
  propLogicHSOW4744KAQM _ _ fact6TEX7IFBBGPT (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spR4YMBFZVOSLB)))
private theorem factKJFJWXQXGZPF : SecondCountableTopology (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared01.factLYEEXVTCGFNW Shared01.factLYEEXVTCGFNW (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
private theorem factDU7IKPM4MJRY : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spR4YMBFZVOSLB)) :=
  propLogic7N7EBELGY4PW _ _ _ _ _ _ _ factKJFJWXQXGZPF Shared01.factA3NIYJQFF5WV Shared01.factOZFMTKGZF4FC Shared01.fact7WSWFO65MDNI («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factVOTVTVN4PPRH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spR4YMBFZVOSLB)) :=
  propLogicHSOW4744KAQM _ _ factVCFZZESPS7RO (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spR4YMBFZVOSLB)))
private theorem factAFIYBLQL2ZCQ : ¬(TopologyByExample.RigidSpace (spR4YMBFZVOSLB)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factAGONW4SMB4EJ («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factMAYJYFKKJRNL : ¬(TopologyByExample.LocallyOrderableSpace (ℝ × ℝ)) := TopologyByExample.LocalOrder.plane
private theorem factFNFIB3HNQSYN : ¬(TopologyByExample.LocallyOrderableSpace (spR4YMBFZVOSLB)) :=
  propLogicAQEP42RROULG _ _ _ factMAYJYFKKJRNL («conditional_rule.sum-locally-orderable-reflects» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLTWTTFNXI4CA : ¬(∃ o : LinearOrder (spR4YMBFZVOSLB), @OrderTopology (spR4YMBFZVOSLB) _ o.toPreorder) := by
  have h480 : (∃ o : LinearOrder (spR4YMBFZVOSLB), @OrderTopology (spR4YMBFZVOSLB) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (spR4YMBFZVOSLB)) := by
    clear * -
    let X : Type _ := spR4YMBFZVOSLB
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (spR4YMBFZVOSLB))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (spR4YMBFZVOSLB))
  have h477 : ¬(∃ o : LinearOrder (spR4YMBFZVOSLB), @OrderTopology (spR4YMBFZVOSLB) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (spR4YMBFZVOSLB), @OrderTopology (spR4YMBFZVOSLB) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (spR4YMBFZVOSLB)) factFNFIB3HNQSYN h480
  exact h477
private theorem factINPUGR5WLIDN : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
private theorem factCKWXCGQFC2PK : ¬(TopologyByExample.EmbeddableInRealLine (spR4YMBFZVOSLB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factINPUGR5WLIDN («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factXUMWXIA6HX3A : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
private theorem fact5MNR5EGDAXKY : ¬(TopologyByExample.DimAtMostOneSpace (spR4YMBFZVOSLB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factXUMWXIA6HX3A («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact2GSBKQP3J5KR : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
private theorem factIOY74E2T2NO4 : TopologyByExample.FiniteDimensionalSpace (spR4YMBFZVOSLB) :=
  propLogicWZFWVUAVDWQS _ _ _ fact2GSBKQP3J5KR Shared01.factNHGWKSTLIPPG («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factAGW3VRVFLDV5 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared01.factEHKAO3LN3XCQ Shared01.factEHKAO3LN3XCQ (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
private theorem factDIVQU56LWWWP : TopologyByExample.CountableDimensionalSpace (spR4YMBFZVOSLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factAGW3VRVFLDV5 Shared01.factI7SISAFIDX6O («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factKI3XA723KOTY : TopologyByExample.CWComplexSpace (ℝ × ℝ) :=
  propLogicV5NG7MQCDZND _ _ _ Shared01.factVHAUSWYPUWPE Shared01.factVHAUSWYPUWPE Shared01.factR2WCL74NM3XT («conditional_rule.product-cw-complex-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem factMEM5VEPIEKIF : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic2ONNXVYZFURY _ _ factKI3XA723KOTY (fun _ ↦ «conditional_rule.cw-complex-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
private theorem factNPHSTXGRFZA7 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spR4YMBFZVOSLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factMEM5VEPIEKIF Shared01.factTPZJPXF2GM35 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factY7G3ZQZYBC35 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared01.factEBUKQLY4W6LC Shared01.factEBUKQLY4W6LC (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem factGCU7BI6LCCZE : TopologicalSpace.IsCompletelyMetrizableSpace (spR4YMBFZVOSLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factY7G3ZQZYBC35 Shared01.factXPC5LIWDRTCY («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem factJTETSN2MZ76T : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared01.factYCIQSXHZHR55 Shared01.factYCIQSXHZHR55 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact5JWSOEMUEJKB : TopologicalSpace.SeparableSpace (spR4YMBFZVOSLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factJTETSN2MZ76T Shared01.factEOYQG2JCZF6E («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h507 : Nonempty (ℕ → Bool) := inferInstance
  exact h507
private theorem factTZUUUAR36SDI : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h506 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h508 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factCD5TKHE3BMSZ : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h511 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h512 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factORRN4PK2SUCG : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factINNFECXTQP5R : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factTZUUUAR36SDI (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem factBNBCRB7EENVE : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factA3K5OSW2RWBN («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factQDQMNXTY7SNK : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogicBTI3WTX5LYSO _ _ factBNBCRB7EENVE (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem factEHX5WPBRHZM5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factS5H3A2KC76TZ («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact2JZ7YJZXQBGR : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact4AYG33INMIC2 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact7DPPCU3SXWCU : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factIVS2CLLDFUUU («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact6QHR7M3KZFUO : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact5R7S7KECZ3LL («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factDQ6AM2EH3TTQ : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factFTVYIHH4257X : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factGNYEIC2YFQJ4 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factNUO6Y3XDNYS6 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factM6GTFXTGT553 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factCD5TKHE3BMSZ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem fact6ZJKN6DQPPBX : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogicBTI3WTX5LYSO _ _ factTZUUUAR36SDI (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem factWNG4EI44ISMV : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h542 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h543 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicZ3UQKDYSAYKN _ _ Shared01.factORBRTPO755C3 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact4XYU27TBQRTY : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factKNL3O56T6ZYZ : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared01.factR2WCL74NM3XT Shared01.factR2WCL74NM3XT (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem factDYJW427ARQB6 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ factKNL3O56T6ZYZ Shared01.factTTOL2UZI6OBG («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factYYPVRQUBFTGP : SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ factSKR3U6H5BBK7 Shared01.factH2QKYGLQH4PR («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact3KHL45F434XH : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factOMSDP3LJ5EOJ : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factFH3OWNN27C3T («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
private theorem fact33RBOZHF3X5G : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogicSDYYPOFVIXUN _ _ _ factOMSDP3LJ5EOJ Shared01.fact3U4CR55TYHCD («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factUIXTLWL5G6SV : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  have _h559 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  have _h560 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic3ER27UTIWHRY _ _ _ factIAOXE2KYRFPE Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factP2QAOEWYDDYF : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factUIXTLWL5G6SV (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem factJ25ZO2W7KIEC : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
private theorem fact7MAGC2BIXQVL : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factJ25ZO2W7KIEC Shared01.factVDT2UMRDJT5N (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factHR4UW54IHHNG : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factP2QAOEWYDDYF (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))))
private theorem factSOSDH2ZLQU2W : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact5SBBEL7LJ2EJ : PreconnectedSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared01.factGL3NJRTX2I7V Shared01.factGL3NJRTX2I7V (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem factZBLDXKMQP4LE : TopologyByExample.HomogeneousSpace (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared01.fact2DAQQPSB2EQA Shared01.fact2DAQQPSB2EQA (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℝ)) (Y := (ℝ)))
private theorem fact3K74Y5CCILXL : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  have _h575 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic24Q66QM3P5G6 _ _ _ _ _ fact5SBBEL7LJ2EJ factZBLDXKMQP4LE Shared01.factD66FVHDWD7OV factWNG4EI44ISMV («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem fact2JZ25REPRCYU : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factINPUGR5WLIDN («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factOJ7JE62CIFEX : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factXUMWXIA6HX3A («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factJT7KUP6277HL : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ fact2GSBKQP3J5KR Shared01.fact5SAU2OFNOG4O («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factRSPPTJQLVJGQ : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ factAGW3VRVFLDV5 Shared01.factZDS34OKY6BV2 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factKH2ED7FH2YUG : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ factMEM5VEPIEKIF Shared01.factHCNIYY7Z4PX2 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factVMWAJN3URNFJ : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ factY7G3ZQZYBC35 Shared01.factF3TXXHE7LFMZ («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factTHMNXHB4HJJF : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogicWZFWVUAVDWQS _ _ _ factJTETSN2MZ76T Shared01.factK6ZP6FDQYJS2 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2BGI3ERXM7WE : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := by
  have h593 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  let : Nonempty (ℝ × ℝ) := h593
  have h592 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := inferInstance
  exact h592
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h596 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h596
  have h595 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h596
    exact (inferInstance))
  exact h595
private theorem factI7CXDDZAPQGW : ¬(PreconnectedSpace (sp34OU77ILXAQO)) :=
  have _h594 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := condition2BGI3ERXM7WE
  have _h597 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factMSAWZDWIMPCZ : ¬(TopologyByExample.PathPreconnectedSpace (sp34OU77ILXAQO)) :=
  have _h600 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := condition2BGI3ERXM7WE
  have _h601 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factMYN4TSQ7RSQE : ¬(LocallyConnectedSpace (sp34OU77ILXAQO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factORRN4PK2SUCG («conditional_rule.sum-locally-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact2VL3APCF6KQ7 : ¬(TopologyByExample.BiconnectedSpace (sp34OU77ILXAQO)) :=
  propLogicHSOW4744KAQM _ _ factI7CXDDZAPQGW (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp34OU77ILXAQO)))
private theorem factHYYKEQZ62YN2 : ¬(TopologyByExample.HasCountableDispersionSet (sp34OU77ILXAQO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factBNBCRB7EENVE («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact3KOOELEX4WP3 : ¬(TopologyByExample.HasDispersionPoint (sp34OU77ILXAQO)) :=
  propLogicBTI3WTX5LYSO _ _ factHYYKEQZ62YN2 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp34OU77ILXAQO)))
private theorem factJZWF4M54N5XU : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp34OU77ILXAQO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factEHX5WPBRHZM5 («conditional_rule.sum-totally-path-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factALLZ6IQN7D22 : ¬(TotallyDisconnectedSpace (sp34OU77ILXAQO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2JZ7YJZXQBGR («conditional_rule.sum-totally-disconnected» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factSCUITVWHKE7O : ¬(TotallySeparatedSpace (sp34OU77ILXAQO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact7DPPCU3SXWCU («conditional_rule.sum-totally-separated» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factQ4TK6EXWXCIB : ¬(ZeroDimensionalSpace (sp34OU77ILXAQO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact6QHR7M3KZFUO («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factG2FSWO5IJO63 : ¬(TopologyByExample.ScatteredSpace (sp34OU77ILXAQO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factDQ6AM2EH3TTQ («conditional_rule.sum-scattered» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factRBWRQ5LWGIBG : ¬(DiscreteTopology (sp34OU77ILXAQO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factFTVYIHH4257X («conditional_rule.sum-discrete» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factFNCJTERXVCHE : ¬(TopologyByExample.PunctiformSpace (sp34OU77ILXAQO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGNYEIC2YFQJ4 («conditional_rule.sum-punctiform» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factFJYUFHFEPX3D : ¬(ContractibleSpace (sp34OU77ILXAQO)) :=
  propLogicHSOW4744KAQM _ _ factMSAWZDWIMPCZ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp34OU77ILXAQO)))
private theorem fact2B3VQ2FIRFKO : ¬(TopologyByExample.FixedPointProperty (sp34OU77ILXAQO)) :=
  propLogicBTI3WTX5LYSO _ _ factI7CXDDZAPQGW (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp34OU77ILXAQO)))
private theorem factPEK72BQEZUPO : ¬(CompactSpace (sp34OU77ILXAQO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact4XYU27TBQRTY («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factL3M23RW5ICX3 : LocallyCompactSpace (sp34OU77ILXAQO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factDYJW427ARQB6 Shared01.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factK7IPJ7MH2ISG : SigmaCompactSpace (sp34OU77ILXAQO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factYYPVRQUBFTGP Shared01.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact2FWZIKR4ZSUL : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp34OU77ILXAQO)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factNAD4YTJT2E2U : TopologyByExample.HasIsolatedPoint (sp34OU77ILXAQO) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factDPNSLPTD2DEN : ¬(TopologyByExample.HomogeneousSpace (sp34OU77ILXAQO)) :=
  have _h640 : Nonempty ((ℝ × ℝ) ⊕ (ℕ → Bool)) := condition2BGI3ERXM7WE
  have _h641 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicTFPEMK7M3Q2Y _ _ _ factORRN4PK2SUCG Shared01.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factTDMHLVCLS4II : ¬(TopologyByExample.BihomogeneousSpace (sp34OU77ILXAQO)) :=
  propLogicHSOW4744KAQM _ _ factDPNSLPTD2DEN (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp34OU77ILXAQO)))
private theorem factUG35WU4LSCQY : TopologyByExample.CountableDenseHomogeneousSpace (sp34OU77ILXAQO) :=
  propLogicNA4FZDH3CX7X _ _ _ fact7MAGC2BIXQVL Shared01.fact5HGB5JK5XPOU (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factJ767EY2SO74V : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp34OU77ILXAQO)) :=
  propLogicHSOW4744KAQM _ _ factTDMHLVCLS4II (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp34OU77ILXAQO)))
private theorem fact6BKTJQIOZ6BO : ¬(TopologyByExample.RigidSpace (sp34OU77ILXAQO)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factAC2VGQ6OBLAM : ¬(TopologyByExample.LocallyOrderableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogicAQEP42RROULG _ _ _ factMAYJYFKKJRNL («conditional_rule.sum-locally-orderable-reflects» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
private theorem factU53RHHTY2E2I : ¬(TopologyByExample.LocallyOrderableSpace (sp34OU77ILXAQO)) :=
  propLogicNACS6WE5I6RT _ _ _ factAC2VGQ6OBLAM («conditional_rule.sum-locally-orderable-reflects» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQDRHKYM27CWS : ¬(∃ o : LinearOrder (sp34OU77ILXAQO), @OrderTopology (sp34OU77ILXAQO) _ o.toPreorder) := by
  have h656 : (∃ o : LinearOrder (sp34OU77ILXAQO), @OrderTopology (sp34OU77ILXAQO) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (sp34OU77ILXAQO)) := by
    clear * -
    let X : Type _ := sp34OU77ILXAQO
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (sp34OU77ILXAQO))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (sp34OU77ILXAQO))
  have h651 : ¬(∃ o : LinearOrder (sp34OU77ILXAQO), @OrderTopology (sp34OU77ILXAQO) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (sp34OU77ILXAQO), @OrderTopology (sp34OU77ILXAQO) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (sp34OU77ILXAQO)) factU53RHHTY2E2I h656
  exact h651
private theorem factZOXSVU4VJJND : ¬(TopologyByExample.EmbeddableInRealLine (sp34OU77ILXAQO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2JZ25REPRCYU («conditional_rule.sum-embeddable-in-real-line» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factNQYN7JRU4IY2 : ¬(TopologyByExample.DimAtMostOneSpace (sp34OU77ILXAQO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factOJ7JE62CIFEX («conditional_rule.sum-dim-at-most-one» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factS7O3YEHEJP42 : TopologyByExample.FiniteDimensionalSpace (sp34OU77ILXAQO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factJT7KUP6277HL Shared01.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem fact3KDZWTYATKHD : TopologyByExample.CountableDimensionalSpace (sp34OU77ILXAQO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factRSPPTJQLVJGQ Shared01.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factCUKTPEX3ECKE : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp34OU77ILXAQO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factKH2ED7FH2YUG Shared01.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factJUPRDMTLO5UC : TopologicalSpace.IsCompletelyMetrizableSpace (sp34OU77ILXAQO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factVMWAJN3URNFJ Shared01.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
private theorem factRJRKV5RE52E7 : TopologicalSpace.SeparableSpace (sp34OU77ILXAQO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factTHMNXHB4HJJF Shared01.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := ((ℝ × ℝ) ⊕ (ℕ → Bool))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBZWKZJY5K4CG : Nonempty (spWUWHYI2UAGK5) := by
  have h673 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h673
  have h674 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  let : Nonempty TopologyByExample.MetricFan := h674
  have h672 : Nonempty (spWUWHYI2UAGK5) := inferInstance
  exact h672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAGQAHKRT3GXR : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h676 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h676
private theorem factUAINMQOXIS3B : ¬(PreconnectedSpace (spNSKPYBFQ5GEF)) :=
  have _h675 : Nonempty (spWUWHYI2UAGK5) := conditionBZWKZJY5K4CG
  have _h677 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factWCD3CSQBMTBU : ¬(TopologyByExample.PathPreconnectedSpace (spNSKPYBFQ5GEF)) :=
  have _h680 : Nonempty (spWUWHYI2UAGK5) := conditionBZWKZJY5K4CG
  have _h681 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZID5W4GB46M2 : ¬(LocallyConnectedSpace (spWUWHYI2UAGK5)) :=
  have _h685 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h686 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factKLXIZVQOZFMG : ¬(LocallyConnectedSpace (spNSKPYBFQ5GEF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZID5W4GB46M2 («conditional_rule.sum-locally-connected» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3KCPZ4OF6SHC : ¬(TopologyByExample.BiconnectedSpace (spNSKPYBFQ5GEF)) :=
  propLogicHSOW4744KAQM _ _ factUAINMQOXIS3B (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spNSKPYBFQ5GEF)))
private theorem factZMAXTG4H4RWU : ¬(TopologyByExample.HasCountableDispersionSet (spNSKPYBFQ5GEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWYU3IXPJXOVW («conditional_rule.sum-has-countable-dispersion-set» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factVEWEDVZWCUXJ : ¬(TopologyByExample.HasDispersionPoint (spNSKPYBFQ5GEF)) :=
  propLogicBTI3WTX5LYSO _ _ factZMAXTG4H4RWU (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spNSKPYBFQ5GEF)))
private theorem factUTOB6GJS4WHK : TopologyByExample.TotallyPathDisconnectedSpace (spWUWHYI2UAGK5) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factJENTAEOU43NR Shared01.factMT3BYO5IL56M (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factNALWMTVGKWRW : TopologyByExample.TotallyPathDisconnectedSpace (spNSKPYBFQ5GEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factUTOB6GJS4WHK Shared01.factQTAAXH45RBMA («conditional_rule.sum-totally-path-disconnected» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact44MTVA7ETAYC : ¬(TotallyDisconnectedSpace (spNSKPYBFQ5GEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF43IHOCOTB66 («conditional_rule.sum-totally-disconnected» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factWZ45EFEE5RMC : ¬(TotallySeparatedSpace (spNSKPYBFQ5GEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIIBV5QUCXVLR («conditional_rule.sum-totally-separated» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factMK4KC2SID4RE : ¬(ZeroDimensionalSpace (spNSKPYBFQ5GEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3LYQESNYS4GC («conditional_rule.sum-zero-dimensional» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factT6VEGIF7SGG7 : ¬(TopologyByExample.ScatteredSpace (spWUWHYI2UAGK5)) :=
  have _h707 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h708 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factPMJKFRFKC3CA : ¬(TopologyByExample.ScatteredSpace (spNSKPYBFQ5GEF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factT6VEGIF7SGG7 («conditional_rule.sum-scattered» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factXW75YXXM7H3T : ¬(DiscreteTopology (spWUWHYI2UAGK5)) :=
  have _h713 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicFMFBO3QBI4TO _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factJWCKD7JFWIFD : ¬(DiscreteTopology (spNSKPYBFQ5GEF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXW75YXXM7H3T («conditional_rule.sum-discrete» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factHZXJ6PDUBR6G : ¬(TopologyByExample.PunctiformSpace (spNSKPYBFQ5GEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4KGSJ6XRSRSS («conditional_rule.sum-punctiform» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factK24F5RIREOEU : ¬(ContractibleSpace (spNSKPYBFQ5GEF)) :=
  propLogicHSOW4744KAQM _ _ factWCD3CSQBMTBU (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spNSKPYBFQ5GEF)))
private theorem factNYE6F3F3AWEB : ¬(TopologyByExample.FixedPointProperty (spNSKPYBFQ5GEF)) :=
  propLogicBTI3WTX5LYSO _ _ factUAINMQOXIS3B (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spNSKPYBFQ5GEF)))
private theorem factRQ4ANNKFZ333 : ¬(CompactSpace (spWUWHYI2UAGK5)) :=
  have _h724 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h725 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDAFX44QMVXGW («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factZT6RAWHSKYG7 : ¬(CompactSpace (spNSKPYBFQ5GEF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factRQ4ANNKFZ333 («conditional_rule.sum-compact» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factH2SSSTCPHMT2 : ¬(LocallyCompactSpace (spWUWHYI2UAGK5)) :=
  have _h730 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h731 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factTVLOJC6BEBBY («conditional_rule.product-locally-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact5ZS2R2BOS6JD : ¬(LocallyCompactSpace (spNSKPYBFQ5GEF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factH2SSSTCPHMT2 («conditional_rule.sum-locally-compact» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZ3AWUM4U7WZC : SigmaCompactSpace (spWUWHYI2UAGK5) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factH2QKYGLQH4PR Shared01.fact7WPSLWB3CGTB (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factMFGOJHZDO36C : SigmaCompactSpace (spNSKPYBFQ5GEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factZ3AWUM4U7WZC Shared01.factRCZ5SPYXZ3A3 («conditional_rule.sum-sigma-compact» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factRENPA5RVUAMM : ¬(TopologyByExample.NowhereLocallyCompactSpace (spWUWHYI2UAGK5)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.fact3AJ6HM64QSIP Shared01.factUCKLWCRCGM3D («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factSZ2G4PZFFCLK : ¬(TopologyByExample.NowhereLocallyCompactSpace (spNSKPYBFQ5GEF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factRENPA5RVUAMM («conditional_rule.sum-nowhere-locally-compact» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact6MXN6Z4ZANSV : ¬(TopologyByExample.HasIsolatedPoint (spWUWHYI2UAGK5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3U4CR55TYHCD («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factCNNDPDYZU6FO : ¬(TopologyByExample.HasIsolatedPoint (spNSKPYBFQ5GEF)) :=
  propLogicJZ4QQWTL2QRT _ _ _ fact6MXN6Z4ZANSV Shared01.factW5VMAJSPKKDB («conditional_rule.sum-has-isolated-point-clauses» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factSGSK7EQMDGLI : TotallyDisconnectedSpace (spWUWHYI2UAGK5) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.factNOND76Q2SXA5 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4BBS3GEXIDUD : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h750 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h750
private theorem factE3XQYIIONDHT : ¬(TopologyByExample.HomogeneousSpace (spNSKPYBFQ5GEF)) :=
  have _h749 : Nonempty (spWUWHYI2UAGK5) := conditionBZWKZJY5K4CG
  have _h751 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ factSGSK7EQMDGLI Shared01.factVRBLL2DX3FKH («conditional_rule.sum-td-connected-symmetry» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factVFO5OUOOQIKU : ¬(TopologyByExample.BihomogeneousSpace (spNSKPYBFQ5GEF)) :=
  propLogicHSOW4744KAQM _ _ factE3XQYIIONDHT (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spNSKPYBFQ5GEF)))
private theorem factOXTEMI3PN3HW : TopologicalSpace.SeparableSpace (spWUWHYI2UAGK5) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factEOYQG2JCZF6E (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factPZV6RQDNEIOV : SecondCountableTopology (spWUWHYI2UAGK5) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factBT7MKTLRPNFQ Shared01.factA3NIYJQFF5WV (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factYLZKWVKPHAEN : T2Space (spWUWHYI2UAGK5) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factE6LKLEVN3DST Shared01.factRNFY5DU2ME4R (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factPF2RCLMICWSP : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spWUWHYI2UAGK5)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factZ3AWUM4U7WZC factPZV6RQDNEIOV factYLZKWVKPHAEN factH2SSSTCPHMT2 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spWUWHYI2UAGK5)))
private theorem factE5JWSDDBKEVL : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spNSKPYBFQ5GEF)) :=
  have _h764 : Nonempty (spWUWHYI2UAGK5) := conditionBZWKZJY5K4CG
  have _h765 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicSDI2L3E2SAZN _ _ _ _ _ _ _ _ _ _ _ factOXTEMI3PN3HW Shared01.factJCCGHPON2GYX factSGSK7EQMDGLI Shared01.factVRBLL2DX3FKH factPF2RCLMICWSP («conditional_rule.sum-td-connected-symmetry» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factXNQUOSRR6L2J : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spNSKPYBFQ5GEF)) :=
  propLogicHSOW4744KAQM _ _ factVFO5OUOOQIKU (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spNSKPYBFQ5GEF)))
private theorem factVY4WGWIYZ57D : ¬(TopologyByExample.RigidSpace (spWUWHYI2UAGK5)) :=
  have _h771 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h772 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factQJSNAPR2OCLS : ¬(TopologyByExample.RigidSpace (spNSKPYBFQ5GEF)) :=
  propLogicNACS6WE5I6RT _ _ _ factVY4WGWIYZ57D («conditional_rule.sum-not-rigid-clauses» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZ3RFA4ZHPETR : SecondCountableTopology (spNSKPYBFQ5GEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factPZV6RQDNEIOV Shared01.fact2MRZEV6WOUVR («conditional_rule.sum-second-countable» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGYQHY7B3NAJX : ¬(TopologyByExample.EmbeddableInRealLine (spNSKPYBFQ5GEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRXAQ6BJROY4Q («conditional_rule.sum-embeddable-in-real-line» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIIX5GYV5HIMH : ¬(∃ o : LinearOrder (spNSKPYBFQ5GEF), @OrderTopology (spNSKPYBFQ5GEF) _ o.toPreorder) := by
  have h780 : (SecondCountableTopology (spNSKPYBFQ5GEF)) → (∃ o : LinearOrder (spNSKPYBFQ5GEF), @OrderTopology (spNSKPYBFQ5GEF) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spNSKPYBFQ5GEF)) := by
    clear * -
    let X : Type _ := spNSKPYBFQ5GEF
    intro h1 h2
    let : SecondCountableTopology (spNSKPYBFQ5GEF) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spNSKPYBFQ5GEF))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spNSKPYBFQ5GEF))
  have h775 : ¬(∃ o : LinearOrder (spNSKPYBFQ5GEF), @OrderTopology (spNSKPYBFQ5GEF) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spNSKPYBFQ5GEF)) (∃ o : LinearOrder (spNSKPYBFQ5GEF), @OrderTopology (spNSKPYBFQ5GEF) _ o.toPreorder) (SecondCountableTopology (spNSKPYBFQ5GEF)) factZ3RFA4ZHPETR factGYQHY7B3NAJX h780
  exact h775
private theorem factA7RDCGAZ5LEI : LindelofSpace TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact25QZXQXUS6KN (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
private theorem fact3RHRF2MUAWU2 : LindelofSpace (spWUWHYI2UAGK5) :=
  propLogicSPIDRE3GIRWV _ _ _ _ _ Shared01.factD66FVHDWD7OV factA7RDCGAZ5LEI («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact5FDTUECUPDFY : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factOZFMTKGZF4FC Shared01.factKVG7BRSLOABO (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem factMLKYRTPTJR5D : ZeroDimensionalSpace (spWUWHYI2UAGK5) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factGEQMZFXENIYF fact5FDTUECUPDFY (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factXDHSBJDR54VC : TopologyByExample.DimAtMostOneSpace (spWUWHYI2UAGK5) :=
  propLogicNA4FZDH3CX7X _ _ _ fact3RHRF2MUAWU2 factMLKYRTPTJR5D (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (spWUWHYI2UAGK5)))
private theorem factARQNYTD6UK36 : TopologyByExample.DimAtMostOneSpace (spNSKPYBFQ5GEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factXDHSBJDR54VC Shared01.factBC3YZJRKJS7E («conditional_rule.sum-dim-at-most-one» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factV75MTIAEMTVK : TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan :=
  propLogic2LR5MIIPGYPF _ _ _ _ fact5FDTUECUPDFY Shared01.factA3NIYJQFF5WV Shared01.factXHQWLYAEVSPG (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)))
private theorem factOHWL6SUA3BZD : TopologyByExample.EuclideanEmbeddable TopologyByExample.MetricFan :=
  propLogicOVQ5B3QYRHE2 _ _ factV75MTIAEMTVK (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-embeddable-in-euclidean-space» (X := (TopologyByExample.MetricFan)))
private theorem factBAY3222KPM3Z : TopologyByExample.EuclideanEmbeddable (spWUWHYI2UAGK5) :=
  propLogicPZGSMBANQDKN _ _ _ Shared01.factPVUPR5X72Z7R factOHWL6SUA3BZD («conditional_rule.product-embeddable-in-euclidean-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factHOQYIGDMOM3P : TopologyByExample.FiniteDimensionalSpace (spWUWHYI2UAGK5) :=
  propLogic2ONNXVYZFURY _ _ factBAY3222KPM3Z (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-finite-dimensional» (X := (spWUWHYI2UAGK5)))
private theorem factZ5ZJTPM6B7BC : TopologyByExample.FiniteDimensionalSpace (spNSKPYBFQ5GEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factHOQYIGDMOM3P Shared01.fact6WIHPMQVVKFE («conditional_rule.sum-finite-dimensional» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factEBDD56EPVCUW : TopologyByExample.CountableDimensionalSpace (spWUWHYI2UAGK5) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factZDS34OKY6BV2 Shared01.factI7SISAFIDX6O (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factSTV7DJ2GZL7Y : TopologyByExample.CountableDimensionalSpace (spNSKPYBFQ5GEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factEBDD56EPVCUW Shared01.factF3NDL6KG3L52 («conditional_rule.sum-countable-dimensional» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factTZ33CTV5XMRI : NormalSpace (spWUWHYI2UAGK5) :=
  propLogicPMY47UV3FY42 _ _ _ _ _ _ _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factXV67EOTIOSKM Shared01.factBT7MKTLRPNFQ Shared01.factJLNADLPJT7CS Shared01.factG3WNNLAURYSY («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact4L6TW7NZ7AAM : TopologyByExample.WeaklyInfiniteDimensionalSpace (spWUWHYI2UAGK5) :=
  propLogicIRMZMUXRMMDI _ _ _ factTZ33CTV5XMRI factHOQYIGDMOM3P (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (spWUWHYI2UAGK5)))
private theorem fact32IRFLY5J6S3 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spNSKPYBFQ5GEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact4L6TW7NZ7AAM Shared01.factXBFVPIEDVFGX («conditional_rule.sum-weakly-infinite-dimensional» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJIHH57S5AXHV : TopologicalSpace.IsCompletelyMetrizableSpace (spWUWHYI2UAGK5) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.factXPC5LIWDRTCY (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact2TZJWOKQGNWH : TopologicalSpace.IsCompletelyMetrizableSpace (spNSKPYBFQ5GEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factJIHH57S5AXHV Shared01.fact5GTO63DFULGW («conditional_rule.sum-completely-metrizable» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factY2WPRJ4HNOTT : TopologicalSpace.SeparableSpace (spNSKPYBFQ5GEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factOXTEMI3PN3HW Shared01.factJCCGHPON2GYX («conditional_rule.sum-separable» (X := (spWUWHYI2UAGK5)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTK2L2AVUCAAR : Nonempty TopologyByExample.CombSpace := by
  have h822 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionFJ6NAZEWNRW6 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := by
  have h821 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h821
  have h823 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  let : Nonempty TopologyByExample.CombSpace := h823
  have h820 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  exact h820
private theorem factN6Z2MGNKSEXD : ¬(PreconnectedSpace (spWDJ7L4KO7DCK)) :=
  have _h824 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := conditionFJ6NAZEWNRW6
  have _h825 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factWOZ3KTALJIWC : ¬(TopologyByExample.PathPreconnectedSpace (spWDJ7L4KO7DCK)) :=
  have _h828 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := conditionFJ6NAZEWNRW6
  have _h829 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact7WWW2KAN4MYF : ¬(LocallyConnectedSpace (spWDJ7L4KO7DCK)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact3VFYBVM7UFV2 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factT7J57X644EYD : ¬(TopologyByExample.BiconnectedSpace (spWDJ7L4KO7DCK)) :=
  propLogicHSOW4744KAQM _ _ factN6Z2MGNKSEXD (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spWDJ7L4KO7DCK)))
private theorem factTWMNKZCDR27W : ¬(TopologyByExample.HasCountableDispersionSet (spWDJ7L4KO7DCK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBCNCWBXL2ZEJ («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factPBLAJ6IWV6YD : ¬(TopologyByExample.HasDispersionPoint (spWDJ7L4KO7DCK)) :=
  propLogicBTI3WTX5LYSO _ _ factTWMNKZCDR27W (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spWDJ7L4KO7DCK)))
private theorem factY346SE5ZS3MI : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spWDJ7L4KO7DCK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPDWEVWCFDQNH («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact3E4BTS3Q3JQY : ¬(TotallyDisconnectedSpace (spWDJ7L4KO7DCK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5V67AURSBOQR («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factWNKIJIX3UVOO : ¬(TotallySeparatedSpace (spWDJ7L4KO7DCK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSK7DPXAE2V2H («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact2BQPDLRC7WBV : ¬(ZeroDimensionalSpace (spWDJ7L4KO7DCK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factM7L2FK22O2MD («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factMG7XEUVKNHDR : ¬(TopologyByExample.ScatteredSpace (spWDJ7L4KO7DCK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPKAMQTGO2AYN («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factMYBSUZAJCXJZ : ¬(DiscreteTopology (spWDJ7L4KO7DCK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact7WSWFO65MDNI («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factVTTT5ST5AFDU : ¬(TopologyByExample.PunctiformSpace (spWDJ7L4KO7DCK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTQBRA5475KYZ («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact72BJY4BL5LTL : ¬(ContractibleSpace (spWDJ7L4KO7DCK)) :=
  propLogicHSOW4744KAQM _ _ factWOZ3KTALJIWC (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spWDJ7L4KO7DCK)))
private theorem factO7TAGT2DFOOG : ¬(TopologyByExample.FixedPointProperty (spWDJ7L4KO7DCK)) :=
  propLogicBTI3WTX5LYSO _ _ factN6Z2MGNKSEXD (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spWDJ7L4KO7DCK)))
private theorem factEHWR3OPT42AT : ¬(CompactSpace (spWDJ7L4KO7DCK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDAFX44QMVXGW («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factQLQ7S567NJ4P : ¬(LocallyCompactSpace (spWDJ7L4KO7DCK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTVLOJC6BEBBY («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factL42AKWAAE6HK : SigmaCompactSpace (spWDJ7L4KO7DCK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7H4LJURTY7OG Shared01.fact7WPSLWB3CGTB («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factY55H2E5DESPF : ¬(TopologyByExample.NowhereLocallyCompactSpace (spWDJ7L4KO7DCK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factUCKLWCRCGM3D («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factLLDHNEKNYXBS : TopologyByExample.HasIsolatedPoint (spWDJ7L4KO7DCK) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared01.factJWS25PER4B6G («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factHUX7HBTYCP3A : ¬(TopologyByExample.HomogeneousSpace (spWDJ7L4KO7DCK)) :=
  have _h868 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := conditionFJ6NAZEWNRW6
  have _h869 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicYKPW44Q5KJOU _ _ _ _ _ Shared01.fact5V67AURSBOQR Shared01.factNOND76Q2SXA5 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factXG6NAAA54RKG : ¬(TopologyByExample.BihomogeneousSpace (spWDJ7L4KO7DCK)) :=
  propLogicHSOW4744KAQM _ _ factHUX7HBTYCP3A (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spWDJ7L4KO7DCK)))
private theorem factRBDS6Q7DYC2M : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spWDJ7L4KO7DCK)) :=
  propLogicHI6W2S3HT4NO _ _ _ _ _ _ _ Shared01.factWHGOCHSCTOPR Shared01.factA3NIYJQFF5WV Shared01.factOZFMTKGZF4FC Shared01.fact7WSWFO65MDNI («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factLBKPQNSKPRRT : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spWDJ7L4KO7DCK)) :=
  propLogicHSOW4744KAQM _ _ factXG6NAAA54RKG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spWDJ7L4KO7DCK)))
private theorem factJ4OXPH4HZHXK : ¬(TopologyByExample.RigidSpace (spWDJ7L4KO7DCK)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factAGONW4SMB4EJ («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factPXY253UXC77J : SecondCountableTopology (spWDJ7L4KO7DCK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factWHGOCHSCTOPR Shared01.factA3NIYJQFF5WV («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factYCRKZGJWYEHX : ¬(TopologyByExample.EmbeddableInRealLine (spWDJ7L4KO7DCK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factLCWV7TFFJW4C («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXMP3FPGVE2RM : ¬(∃ o : LinearOrder (spWDJ7L4KO7DCK), @OrderTopology (spWDJ7L4KO7DCK) _ o.toPreorder) := by
  have h884 : (SecondCountableTopology (spWDJ7L4KO7DCK)) → (∃ o : LinearOrder (spWDJ7L4KO7DCK), @OrderTopology (spWDJ7L4KO7DCK) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spWDJ7L4KO7DCK)) := by
    clear * -
    let X : Type _ := spWDJ7L4KO7DCK
    intro h1 h2
    let : SecondCountableTopology (spWDJ7L4KO7DCK) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spWDJ7L4KO7DCK))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spWDJ7L4KO7DCK))
  have h879 : ¬(∃ o : LinearOrder (spWDJ7L4KO7DCK), @OrderTopology (spWDJ7L4KO7DCK) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spWDJ7L4KO7DCK)) (∃ o : LinearOrder (spWDJ7L4KO7DCK), @OrderTopology (spWDJ7L4KO7DCK) _ o.toPreorder) (SecondCountableTopology (spWDJ7L4KO7DCK)) factPXY253UXC77J factYCRKZGJWYEHX h884
  exact h879
private theorem factK3S2XI7NRMTI : TopologyByExample.DimAtMostOneSpace (spWDJ7L4KO7DCK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factMXSPFSYQVGWX Shared01.factYERTJNEIJGB4 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factMJC2LGD727SO : TopologyByExample.FiniteDimensionalSpace (spWDJ7L4KO7DCK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBXRNJ6674D2X Shared01.factNHGWKSTLIPPG («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factZEG73OMMYJU3 : TopologyByExample.CountableDimensionalSpace (spWDJ7L4KO7DCK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factUASZ7O7II5JX Shared01.factI7SISAFIDX6O («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factPTBW6L4WLVUT : TopologyByExample.WeaklyInfiniteDimensionalSpace (spWDJ7L4KO7DCK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSHKVWXFFGCNI Shared01.factTPZJPXF2GM35 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factQOQK2APDDU3K : TopologicalSpace.IsCompletelyMetrizableSpace (spWDJ7L4KO7DCK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSJIAR5TQODOH Shared01.factXPC5LIWDRTCY («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact5WJE75EPL3WM : TopologicalSpace.SeparableSpace (spWDJ7L4KO7DCK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact6KLGKMT6W7RE Shared01.factEOYQG2JCZF6E («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem factX4IQJWG3VK5R : ¬(PreconnectedSpace (sp4UNLPG3HUDAP)) :=
  have _h898 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h899 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3IVHOWY3T2KB : ¬(TopologyByExample.PathPreconnectedSpace (sp4UNLPG3HUDAP)) :=
  have _h902 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h903 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factQ66OH3D3C24D : ¬(LocallyConnectedSpace (sp4UNLPG3HUDAP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3VFYBVM7UFV2 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3YI2XYN4ZJJR : ¬(TopologyByExample.BiconnectedSpace (sp4UNLPG3HUDAP)) :=
  propLogicHSOW4744KAQM _ _ factX4IQJWG3VK5R (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4UNLPG3HUDAP)))
private theorem factXD2QYZ3NQHWM : ¬(TopologyByExample.HasCountableDispersionSet (sp4UNLPG3HUDAP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWYU3IXPJXOVW («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factMQFXPZQJOBHE : ¬(TopologyByExample.HasDispersionPoint (sp4UNLPG3HUDAP)) :=
  propLogicBTI3WTX5LYSO _ _ factXD2QYZ3NQHWM (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4UNLPG3HUDAP)))
private theorem factF7RLDX2RNLCL : TopologyByExample.TotallyPathDisconnectedSpace (sp4UNLPG3HUDAP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factMT3BYO5IL56M Shared01.factQTAAXH45RBMA («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factEVPVZ6MJ6M3P : ¬(TotallyDisconnectedSpace (sp4UNLPG3HUDAP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF43IHOCOTB66 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factKMYPXLYVZSPB : ¬(TotallySeparatedSpace (sp4UNLPG3HUDAP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIIBV5QUCXVLR («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factS46URWIOGTYS : ¬(ZeroDimensionalSpace (sp4UNLPG3HUDAP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3LYQESNYS4GC («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factPCHAGVNGKABT : ¬(TopologyByExample.ScatteredSpace (sp4UNLPG3HUDAP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXYW7ENE3UKXA («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factUIZOKLES26NX : ¬(DiscreteTopology (sp4UNLPG3HUDAP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact7WSWFO65MDNI («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factIQ36AD5UJRJM : ¬(TopologyByExample.PunctiformSpace (sp4UNLPG3HUDAP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4KGSJ6XRSRSS («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGDMOX444WCF5 : ¬(ContractibleSpace (sp4UNLPG3HUDAP)) :=
  propLogicHSOW4744KAQM _ _ fact3IVHOWY3T2KB (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4UNLPG3HUDAP)))
private theorem fact2WHN2QKMXCUX : ¬(TopologyByExample.FixedPointProperty (sp4UNLPG3HUDAP)) :=
  propLogicBTI3WTX5LYSO _ _ factX4IQJWG3VK5R (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4UNLPG3HUDAP)))
private theorem factNGLLC4EDRWCZ : ¬(CompactSpace (sp4UNLPG3HUDAP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDAFX44QMVXGW («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factAJRQCPQXJZQ4 : ¬(LocallyCompactSpace (sp4UNLPG3HUDAP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTVLOJC6BEBBY («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factILSY455ZJTAA : SigmaCompactSpace (sp4UNLPG3HUDAP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7WPSLWB3CGTB Shared01.factRCZ5SPYXZ3A3 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factW2XXSSNDUDMZ : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4UNLPG3HUDAP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUCKLWCRCGM3D («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factHYSFR3O2PEXI : TopologyByExample.HasIsolatedPoint (sp4UNLPG3HUDAP) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factJWS25PER4B6G («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7OWXZOBHSUMI : ¬(TopologyByExample.HomogeneousSpace (sp4UNLPG3HUDAP)) :=
  have _h942 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  have _h943 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared01.factNOND76Q2SXA5 Shared01.factVRBLL2DX3FKH («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact33X2BWE3JOH4 : ¬(TopologyByExample.BihomogeneousSpace (sp4UNLPG3HUDAP)) :=
  propLogicHSOW4744KAQM _ _ fact7OWXZOBHSUMI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4UNLPG3HUDAP)))
private theorem factLABLW6BBPXDX : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4UNLPG3HUDAP)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared01.factA3NIYJQFF5WV Shared01.fact2MRZEV6WOUVR Shared01.factOZFMTKGZF4FC Shared01.fact7WSWFO65MDNI («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7USRAB5M3HJB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4UNLPG3HUDAP)) :=
  propLogicHSOW4744KAQM _ _ fact33X2BWE3JOH4 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4UNLPG3HUDAP)))
private theorem factOX5KZKVHCMCQ : ¬(TopologyByExample.RigidSpace (sp4UNLPG3HUDAP)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factAGONW4SMB4EJ («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factL45UU55BPNOP : SecondCountableTopology (sp4UNLPG3HUDAP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factA3NIYJQFF5WV Shared01.fact2MRZEV6WOUVR («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factEJVTSBYQCQDP : ¬(TopologyByExample.EmbeddableInRealLine (sp4UNLPG3HUDAP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRXAQ6BJROY4Q («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBEFAV6NNRJBA : ¬(∃ o : LinearOrder (sp4UNLPG3HUDAP), @OrderTopology (sp4UNLPG3HUDAP) _ o.toPreorder) := by
  have h958 : (SecondCountableTopology (sp4UNLPG3HUDAP)) → (∃ o : LinearOrder (sp4UNLPG3HUDAP), @OrderTopology (sp4UNLPG3HUDAP) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4UNLPG3HUDAP)) := by
    clear * -
    let X : Type _ := sp4UNLPG3HUDAP
    intro h1 h2
    let : SecondCountableTopology (sp4UNLPG3HUDAP) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4UNLPG3HUDAP))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4UNLPG3HUDAP))
  have h953 : ¬(∃ o : LinearOrder (sp4UNLPG3HUDAP), @OrderTopology (sp4UNLPG3HUDAP) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (sp4UNLPG3HUDAP)) (∃ o : LinearOrder (sp4UNLPG3HUDAP), @OrderTopology (sp4UNLPG3HUDAP) _ o.toPreorder) (SecondCountableTopology (sp4UNLPG3HUDAP)) factL45UU55BPNOP factEJVTSBYQCQDP h958
  exact h953
private theorem fact44SZC66NTVRT : TopologyByExample.DimAtMostOneSpace (sp4UNLPG3HUDAP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYERTJNEIJGB4 Shared01.factBC3YZJRKJS7E («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factUCTI4GFFJT5C : TopologyByExample.FiniteDimensionalSpace (sp4UNLPG3HUDAP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factNHGWKSTLIPPG Shared01.fact6WIHPMQVVKFE («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZ56LEADLIV4V : TopologyByExample.CountableDimensionalSpace (sp4UNLPG3HUDAP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factI7SISAFIDX6O Shared01.factF3NDL6KG3L52 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGDNL5K4NF7YM : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4UNLPG3HUDAP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTPZJPXF2GM35 Shared01.factXBFVPIEDVFGX («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factFNMOX7A3YF75 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4UNLPG3HUDAP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXPC5LIWDRTCY Shared01.fact5GTO63DFULGW («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factOJ25XCMLRMXA : TopologicalSpace.SeparableSpace (sp4UNLPG3HUDAP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factEOYQG2JCZF6E Shared01.factJCCGHPON2GYX («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factE7FSBZGB5XP5 : ¬(PreconnectedSpace (spWUWHYI2UAGK5)) :=
  have _h972 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h973 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factSFNO7AGGUWRU : ¬(TopologyByExample.PathPreconnectedSpace (spWUWHYI2UAGK5)) :=
  have _h976 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h977 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factU43GAX5HT2PZ («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factHJ7CKR6CVUNK : ¬(TopologyByExample.BiconnectedSpace (spWUWHYI2UAGK5)) :=
  have _h980 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h981 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ Shared01.factEEBQX33CKPRJ («conditional_rule.product-biconnected-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factUVR5FJMLNN6Q : ¬(TopologyByExample.HasDispersionPoint (spWUWHYI2UAGK5)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factFLRVMLW33VNH («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factAMGLAMQJFVLI : T0Space TopologyByExample.MetricFan :=
  propLogic2ONNXVYZFURY _ _ Shared01.factOZFMTKGZF4FC (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem factNZFWN4TMFBSG : TotallySeparatedSpace TopologyByExample.MetricFan :=
  propLogicILAKSUV5ZV37 _ _ _ fact5FDTUECUPDFY factAMGLAMQJFVLI (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MetricFan)))
private theorem fact5BE62LWJ3JT6 : TotallySeparatedSpace (spWUWHYI2UAGK5) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factXVIM4DI57N57 factNZFWN4TMFBSG (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factUZ5L2TDFLH4P : TopologyByExample.PunctiformSpace TopologyByExample.MetricFan :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factNOND76Q2SXA5 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.MetricFan)))
private theorem factYFTLKD364VUH : TopologyByExample.PunctiformSpace (spWUWHYI2UAGK5) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factY2RQGTUFGCS6 factUZ5L2TDFLH4P (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factKHPQNGFGDICB : TopologyByExample.HasCountableDispersionSet (spWUWHYI2UAGK5) :=
  have _h996 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h997 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicJOZRWJ2RXML3 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factOILS73XWGSG5 Shared01.fact25QZXQXUS6KN Shared01.factNOND76Q2SXA5 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factZ5H3NE7325W3 : ¬(ContractibleSpace (spWUWHYI2UAGK5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factF6K452PFFS6X («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factW2NARTHBYHWE : ¬(TopologyByExample.FixedPointProperty (spWUWHYI2UAGK5)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.fact5ITE72PPFH2G («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factQAPGIJU2QJ3Y : ¬(WeaklyLocallyCompactSpace (spWUWHYI2UAGK5)) :=
  have _h1005 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1006 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact67LASIFB6W6A («conditional_rule.product-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factEQXL3YSP2V3E : ¬(TopologyByExample.HomogeneousSpace (spWUWHYI2UAGK5)) :=
  propLogicNBUBIG26CRZ5 _ _ _ factQAPGIJU2QJ3Y factRENPA5RVUAMM (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (spWUWHYI2UAGK5)) (h2 := h2))
private theorem factHGKW7CURKWZM : ¬(TopologyByExample.BihomogeneousSpace (spWUWHYI2UAGK5)) :=
  propLogicHSOW4744KAQM _ _ factEQXL3YSP2V3E (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spWUWHYI2UAGK5)))
private theorem factQ2A36SCI3QGP : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spWUWHYI2UAGK5)) :=
  propLogicHSOW4744KAQM _ _ factHGKW7CURKWZM (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spWUWHYI2UAGK5)))
private theorem factLBP2ZVKOXOBY : T1Space (spWUWHYI2UAGK5) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact5GLI347YJ3VN Shared01.factXHQWLYAEVSPG (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKQ56SZB3LCES : ∃ o : LinearOrder (spWUWHYI2UAGK5), @OrderTopology (spWUWHYI2UAGK5) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1016 : (ZeroDimensionalSpace (spWUWHYI2UAGK5)) → (SecondCountableTopology (spWUWHYI2UAGK5)) → (T1Space (spWUWHYI2UAGK5)) → (∃ o : LinearOrder (spWUWHYI2UAGK5), @OrderTopology (spWUWHYI2UAGK5) _ o.toPreorder) := by
      clear * -
      let X : Type _ := spWUWHYI2UAGK5
      intro h1 h2 h3
      let : ZeroDimensionalSpace (spWUWHYI2UAGK5) := h1
      let : SecondCountableTopology (spWUWHYI2UAGK5) := h2
      let : T1Space (spWUWHYI2UAGK5) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (spWUWHYI2UAGK5), @OrderTopology (spWUWHYI2UAGK5) _ o.toPreorder)
    have h1013 : ∃ o : LinearOrder (spWUWHYI2UAGK5), @OrderTopology (spWUWHYI2UAGK5) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder (spWUWHYI2UAGK5), @OrderTopology (spWUWHYI2UAGK5) _ o.toPreorder) (SecondCountableTopology (spWUWHYI2UAGK5)) (T1Space (spWUWHYI2UAGK5)) (ZeroDimensionalSpace (spWUWHYI2UAGK5)) factMLKYRTPTJR5D factPZV6RQDNEIOV factLBP2ZVKOXOBY h1016
    exact h1013
private theorem factI64UP66FZQJJ : TopologyByExample.EmbeddableInRealLine (spWUWHYI2UAGK5) :=
  propLogic2LR5MIIPGYPF _ _ _ _ factMLKYRTPTJR5D factPZV6RQDNEIOV factLBP2ZVKOXOBY (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (spWUWHYI2UAGK5)))
private theorem factMLNV5Q4CXVDQ : ¬(PreconnectedSpace (spEKPG76WLE5DP)) :=
  have _h1020 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1021 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factAKUCCNWM7TPN : ¬(TopologyByExample.PathPreconnectedSpace (spEKPG76WLE5DP)) :=
  have _h1024 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1025 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factRLE26SL3BLT3 : ¬(LocallyConnectedSpace (spEKPG76WLE5DP)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factUZ36YMPNHDVR : ¬(TopologyByExample.BiconnectedSpace (spEKPG76WLE5DP)) :=
  propLogicHSOW4744KAQM _ _ factMLNV5Q4CXVDQ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spEKPG76WLE5DP)))
private theorem factOJZA3FKVFPHU : ¬(TopologyByExample.HasDispersionPoint (spEKPG76WLE5DP)) :=
  propLogicBTI3WTX5LYSO _ _ factUZ36YMPNHDVR (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spEKPG76WLE5DP)))
private theorem fact6QWDJWDE5XZT : TopologyByExample.TotallyPathDisconnectedSpace (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJENTAEOU43NR Shared01.factMT3BYO5IL56M («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factAL25AHPDHL7U : TotallyDisconnectedSpace (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.factNOND76Q2SXA5 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact2J2JWXXAXFLW : TotallySeparatedSpace (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXVIM4DI57N57 factNZFWN4TMFBSG («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factL5CIXO347LZH : ZeroDimensionalSpace (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGEQMZFXENIYF fact5FDTUECUPDFY («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factSZF2HVFOONSB : ¬(TopologyByExample.ScatteredSpace (spEKPG76WLE5DP)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factVNVMPQEBD54X : ¬(DiscreteTopology (spEKPG76WLE5DP)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factAQ6HF2V6HDU2 : TopologyByExample.PunctiformSpace (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY2RQGTUFGCS6 factUZ5L2TDFLH4P («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factKQEQ33R64V4U : TopologyByExample.HasCountableDispersionSet (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOILS73XWGSG5 Shared01.factMUO7PTUAENDV («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factTF63ZYMIKEJ4 : ¬(ContractibleSpace (spEKPG76WLE5DP)) :=
  propLogicHSOW4744KAQM _ _ factAKUCCNWM7TPN (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spEKPG76WLE5DP)))
private theorem factN6R67BU6RIJN : ¬(TopologyByExample.FixedPointProperty (spEKPG76WLE5DP)) :=
  propLogicBTI3WTX5LYSO _ _ factMLNV5Q4CXVDQ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spEKPG76WLE5DP)))
private theorem factAWXTUIS3QV66 : ¬(CompactSpace (spEKPG76WLE5DP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDAFX44QMVXGW («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factSLEQ7JHY6F7I : ¬(LocallyCompactSpace (spEKPG76WLE5DP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTVLOJC6BEBBY («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factF2E732TK5PMM : SigmaCompactSpace (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factH2QKYGLQH4PR Shared01.fact7WPSLWB3CGTB («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factL4YWRVKSNPGE : ¬(TopologyByExample.NowhereLocallyCompactSpace (spEKPG76WLE5DP)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factJGNBI2Y7RUMC : TopologyByExample.HasIsolatedPoint (spEKPG76WLE5DP) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factJWS25PER4B6G («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factFXL54AY7V6CO : ¬(TopologyByExample.HomogeneousSpace (spEKPG76WLE5DP)) :=
  have _h1064 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1065 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic2LQKFKYZ43WA _ _ _ _ _ Shared01.factTTOL2UZI6OBG Shared01.factTVLOJC6BEBBY («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factMXX74YGAIQUJ : ¬(TopologyByExample.BihomogeneousSpace (spEKPG76WLE5DP)) :=
  propLogicHSOW4744KAQM _ _ factFXL54AY7V6CO (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spEKPG76WLE5DP)))
private theorem factWAPWIK7JEZYD : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spEKPG76WLE5DP)) :=
  propLogic7N7EBELGY4PW _ _ _ _ _ _ _ Shared01.factBT7MKTLRPNFQ Shared01.factA3NIYJQFF5WV Shared01.factOZFMTKGZF4FC Shared01.fact7WSWFO65MDNI («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factMOV7ZLZ5H35Y : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spEKPG76WLE5DP)) :=
  propLogicHSOW4744KAQM _ _ factMXX74YGAIQUJ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spEKPG76WLE5DP)))
private theorem factLTZXFN5NVED5 : ¬(TopologyByExample.RigidSpace (spEKPG76WLE5DP)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factFMUXZL6UF6QB : SecondCountableTopology (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBT7MKTLRPNFQ Shared01.factA3NIYJQFF5WV («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factSP77A7F4LRCJ : T1Space (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5GLI347YJ3VN Shared01.factXHQWLYAEVSPG («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZNE4IT5KTD7W : ∃ o : LinearOrder (spEKPG76WLE5DP), @OrderTopology (spEKPG76WLE5DP) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1080 : (ZeroDimensionalSpace (spEKPG76WLE5DP)) → (SecondCountableTopology (spEKPG76WLE5DP)) → (T1Space (spEKPG76WLE5DP)) → (∃ o : LinearOrder (spEKPG76WLE5DP), @OrderTopology (spEKPG76WLE5DP) _ o.toPreorder) := by
      clear * -
      let X : Type _ := spEKPG76WLE5DP
      intro h1 h2 h3
      let : ZeroDimensionalSpace (spEKPG76WLE5DP) := h1
      let : SecondCountableTopology (spEKPG76WLE5DP) := h2
      let : T1Space (spEKPG76WLE5DP) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (spEKPG76WLE5DP), @OrderTopology (spEKPG76WLE5DP) _ o.toPreorder)
    have h1075 : ∃ o : LinearOrder (spEKPG76WLE5DP), @OrderTopology (spEKPG76WLE5DP) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder (spEKPG76WLE5DP), @OrderTopology (spEKPG76WLE5DP) _ o.toPreorder) (SecondCountableTopology (spEKPG76WLE5DP)) (T1Space (spEKPG76WLE5DP)) (ZeroDimensionalSpace (spEKPG76WLE5DP)) factL5CIXO347LZH factFMUXZL6UF6QB factSP77A7F4LRCJ h1080
    exact h1075
private theorem factNYZI3FTFPVDL : TopologyByExample.EmbeddableInRealLine (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factO6WFHAJMKSQZ factV75MTIAEMTVK («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factOR4IDMHGUNR3 : TopologyByExample.DimAtMostOneSpace (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5VIXBCMLH6JQ Shared01.factYERTJNEIJGB4 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factZLYU4WNM5DK4 : TopologyByExample.FiniteDimensionalSpace (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5SAU2OFNOG4O Shared01.factNHGWKSTLIPPG («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factH2ZELSWBD6WQ : TopologyByExample.CountableDimensionalSpace (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZDS34OKY6BV2 Shared01.factI7SISAFIDX6O («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factBVIBVGOSSSCZ : TopologyByExample.WeaklyInfiniteDimensionalSpace (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHCNIYY7Z4PX2 Shared01.factTPZJPXF2GM35 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factSW5ICJDEXHKU : TopologicalSpace.IsCompletelyMetrizableSpace (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.factXPC5LIWDRTCY («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem factNQI2L2L57U63 : TopologicalSpace.SeparableSpace (spEKPG76WLE5DP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factEOYQG2JCZF6E («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNCWM4EBGMSKM : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h1096 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h1096
private theorem fact7NEQ6L4P42Q6 : ¬(PreconnectedSpace (spR6SIHENCJKEH)) :=
  have _h1097 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1098 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJSGWVU66YKFZ («conditional_rule.product-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factV23QEHAV7U22 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact6BABSPGCRHWY («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3EWK3HQFVGZS : ¬(TopologyByExample.PathPreconnectedSpace (spR6SIHENCJKEH)) :=
  have _h1103 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1104 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ factV23QEHAV7U22 («conditional_rule.product-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact6IFEBFXZVMZD : ¬(LocallyConnectedSpace (spR6SIHENCJKEH)) :=
  have _h1107 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1108 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factABQDUDOQLIZB («conditional_rule.product-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factFDGRXCQK3WD2 : ¬(TopologyByExample.BiconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicQVVFWS6YJUX6 _ _ Shared01.factK6AOXD76NVIU («conditional_rule.countable-power-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factCBIOEIFF5HTM : ¬(TopologyByExample.BiconnectedSpace (spR6SIHENCJKEH)) :=
  have _h1113 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1114 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ factFDGRXCQK3WD2 («conditional_rule.product-biconnected-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factYS4JPSYQYGMC : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factKWYQUQQ62YJT (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact2CJ7MKNUI4IU : ¬(TopologyByExample.HasDispersionPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicIBBLHP4BUOTA _ _ _ factYS4JPSYQYGMC («conditional_rule.countable-power-has-dispersion-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factCZSMFRX6SPS2 : ¬(TopologyByExample.HasDispersionPoint (spR6SIHENCJKEH)) :=
  propLogicAQEP42RROULG _ _ _ fact2CJ7MKNUI4IU («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factSYLIUYU3H74F : TopologyByExample.TotallyPathDisconnectedSpace (spR6SIHENCJKEH) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factOK3WXO3O6VCW Shared01.factMT3BYO5IL56M (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact4XHKPSCNOKOI : ¬(TotallyDisconnectedSpace (spR6SIHENCJKEH)) :=
  have _h1125 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1126 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factA7HAZE5C7Y42 («conditional_rule.product-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factJO6FHIBKRRNI : ¬(TotallySeparatedSpace (spR6SIHENCJKEH)) :=
  have _h1129 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1130 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBV3JTGQPYEA4 («conditional_rule.product-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factLZWME2OEBCLR : ¬(ZeroDimensionalSpace (spR6SIHENCJKEH)) :=
  have _h1133 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1134 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7BZTQGJJIPSU («conditional_rule.product-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factWPFLGS4F25BS : ¬(TopologyByExample.ScatteredSpace (spR6SIHENCJKEH)) :=
  have _h1137 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1138 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYAEYNQLWDEMV («conditional_rule.product-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factZOQK4IBTVZT7 : ¬(DiscreteTopology (spR6SIHENCJKEH)) :=
  have _h1141 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicFMFBO3QBI4TO _ _ Shared01.factHKCI6A7S3GIU («conditional_rule.product-discrete-first-factor» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factZX7X4FGZZNVF : ¬(TopologyByExample.PunctiformSpace (spR6SIHENCJKEH)) :=
  have _h1144 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1145 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ Shared01.factHMVI7QETKC5R («conditional_rule.product-punctiform-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factWEEUQ442GPKS : ¬(TopologyByExample.HasCountableDispersionSet (spR6SIHENCJKEH)) :=
  have _h1148 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1149 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ Shared01.factC7CDT57MZ3CY («conditional_rule.product-has-countable-dispersion-set-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factO6BXK2FZH4OF : ¬(ContractibleSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factYALDKNKP4U2Y («conditional_rule.countable-power-contractible» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factMZXGHLEZ4INX : ¬(ContractibleSpace (spR6SIHENCJKEH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factO6BXK2FZH4OF («conditional_rule.product-contractible» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factHOJ2Z65LY7EF : ¬(TopologyByExample.FixedPointProperty (spR6SIHENCJKEH)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factEIAAW5CQI56B («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factY6VBGSWPTOAE : ¬(CompactSpace (spR6SIHENCJKEH)) :=
  have _h1158 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1159 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDAFX44QMVXGW («conditional_rule.product-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factGJ3TV2X77QE2 : ¬(LocallyCompactSpace (spR6SIHENCJKEH)) :=
  have _h1162 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1163 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factTVLOJC6BEBBY («conditional_rule.product-locally-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factBBEB5U6DY7I3 : SigmaCompactSpace (spR6SIHENCJKEH) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factXQ2SNNBXQTEZ Shared01.fact7WPSLWB3CGTB (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact437Q4HIKD7JH : ¬(TopologyByExample.NowhereLocallyCompactSpace (spR6SIHENCJKEH)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.fact2IBB6KPRKVW4 Shared01.factUCKLWCRCGM3D («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factHY7KIUYSML2N : ¬(TopologyByExample.HasIsolatedPoint (spR6SIHENCJKEH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact22GOI2P5YV46 («conditional_rule.product-has-isolated-point» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factZM2BCG5VBF5U : ¬(WeaklyLocallyCompactSpace (spR6SIHENCJKEH)) :=
  have _h1173 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1174 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact67LASIFB6W6A («conditional_rule.product-weakly-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact5F6EH6G7A7YX : ¬(TopologyByExample.HomogeneousSpace (spR6SIHENCJKEH)) :=
  propLogicNBUBIG26CRZ5 _ _ _ factZM2BCG5VBF5U fact437Q4HIKD7JH (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (spR6SIHENCJKEH)) (h2 := h2))
private theorem fact6WDPHBY3EKUX : ¬(TopologyByExample.BihomogeneousSpace (spR6SIHENCJKEH)) :=
  propLogicHSOW4744KAQM _ _ fact5F6EH6G7A7YX (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spR6SIHENCJKEH)))
private theorem factNPHC3FLLOELX : SecondCountableTopology (spR6SIHENCJKEH) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factOHABSGWTELAN Shared01.factA3NIYJQFF5WV (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factNIZMOF26DRNS : T2Space (spR6SIHENCJKEH) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factQN6XXUYMEOY3 Shared01.factRNFY5DU2ME4R (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact2F54HMLBPAD2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spR6SIHENCJKEH)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factBBEB5U6DY7I3 factNPHC3FLLOELX factNIZMOF26DRNS factGJ3TV2X77QE2 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spR6SIHENCJKEH)))
private theorem factCIPQOIKAZVSA : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spR6SIHENCJKEH)) :=
  propLogicHSOW4744KAQM _ _ fact6WDPHBY3EKUX (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spR6SIHENCJKEH)))
private theorem factT5POVNGETEE5 : ¬(TopologyByExample.RigidSpace (spR6SIHENCJKEH)) :=
  have _h1188 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1189 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ Shared01.fact6XEB4EV6U4EX («conditional_rule.product-rigid-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factR2XFW7S7FGUB : ¬(∃ o : LinearOrder (spR6SIHENCJKEH), @OrderTopology (spR6SIHENCJKEH) _ o.toPreorder) :=
  have _h1192 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1193 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared01.factSQYWQ4PUNCGW Shared01.factLIVZ7BLLFNHV («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factW6L3ISOV4LUD : ¬(TopologyByExample.EmbeddableInRealLine (spR6SIHENCJKEH)) :=
  have _h1196 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1197 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ Shared01.factMHO4QJXTO4IQ («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factW7TVMYSDZT6M : ¬(TopologyByExample.DimAtMostOneSpace (spR6SIHENCJKEH)) :=
  have _h1200 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1201 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ Shared01.factZ3JJ5UA7YG3Z («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factFT7A7LSIVFOI : ¬(TopologyByExample.FiniteDimensionalSpace (spR6SIHENCJKEH)) :=
  have _h1204 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1205 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ Shared01.factFENGZVUYHRPI («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact3CBQMJ25G4FG : ¬(TopologyByExample.CountableDimensionalSpace (spR6SIHENCJKEH)) :=
  have _h1208 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1209 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ Shared01.factHLEGV2KML7JN («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact56AHXALMCYZ7 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spR6SIHENCJKEH)) :=
  have _h1212 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1213 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicAQEP42RROULG _ _ _ Shared01.factGZGP7D5YX7FV («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factR3BFZOYPWPCW : TopologicalSpace.IsCompletelyMetrizableSpace (spR6SIHENCJKEH) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factMDDC64Z3OPYX Shared01.factXPC5LIWDRTCY (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factJAQF6CMRHZYM : TopologicalSpace.SeparableSpace (spR6SIHENCJKEH) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factHYJZQQW54RY5 Shared01.factEOYQG2JCZF6E (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factMG7CXT4AOAHZ : ¬(PreconnectedSpace (spB7DMHR6CRSDI)) :=
  have _h1220 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1221 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factRRTKVXBMFRP3 : ¬(TopologyByExample.PathPreconnectedSpace (spB7DMHR6CRSDI)) :=
  have _h1224 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1225 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factU3XSRJOQYNZS : ¬(LocallyConnectedSpace (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factABQDUDOQLIZB («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact5LL3AE62EQHG : ¬(TopologyByExample.BiconnectedSpace (spB7DMHR6CRSDI)) :=
  propLogicHSOW4744KAQM _ _ factMG7CXT4AOAHZ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spB7DMHR6CRSDI)))
private theorem factLF3NU2U4XT5H : ¬(TopologyByExample.HasCountableDispersionSet (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factC7CDT57MZ3CY («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factHSH4RJAYVHWA : ¬(TopologyByExample.HasDispersionPoint (spB7DMHR6CRSDI)) :=
  propLogicBTI3WTX5LYSO _ _ factLF3NU2U4XT5H (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spB7DMHR6CRSDI)))
private theorem factYUI4S7LHZIR4 : TopologyByExample.TotallyPathDisconnectedSpace (spB7DMHR6CRSDI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOK3WXO3O6VCW Shared01.factMT3BYO5IL56M («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factGBHC6VWKEUC6 : ¬(TotallyDisconnectedSpace (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factA7HAZE5C7Y42 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factQ4SLWGJVEJA6 : ¬(TotallySeparatedSpace (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBV3JTGQPYEA4 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factFWBN66573F57 : ¬(ZeroDimensionalSpace (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7BZTQGJJIPSU («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factE73QV2SXUSFM : ¬(TopologyByExample.ScatteredSpace (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYAEYNQLWDEMV («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact2QGHJEQDPPP7 : ¬(DiscreteTopology (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHKCI6A7S3GIU («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact653HAP25RASR : ¬(TopologyByExample.PunctiformSpace (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHMVI7QETKC5R («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factMW7OMKBEWBMI : ¬(ContractibleSpace (spB7DMHR6CRSDI)) :=
  propLogicHSOW4744KAQM _ _ factRRTKVXBMFRP3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spB7DMHR6CRSDI)))
private theorem fact3QFPUUAL3R7G : ¬(TopologyByExample.FixedPointProperty (spB7DMHR6CRSDI)) :=
  propLogicBTI3WTX5LYSO _ _ factMG7CXT4AOAHZ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spB7DMHR6CRSDI)))
private theorem factXL7WJI5QOWAD : ¬(CompactSpace (spB7DMHR6CRSDI)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDAFX44QMVXGW («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factFYP4WWQJWYXV : ¬(LocallyCompactSpace (spB7DMHR6CRSDI)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTVLOJC6BEBBY («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factZJURUDQHZ4HP : SigmaCompactSpace (spB7DMHR6CRSDI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXQ2SNNBXQTEZ Shared01.fact7WPSLWB3CGTB («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factTPNF5OFGPS5S : ¬(TopologyByExample.NowhereLocallyCompactSpace (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2IBB6KPRKVW4 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factCQROKTVLXYS6 : TopologyByExample.HasIsolatedPoint (spB7DMHR6CRSDI) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factJWS25PER4B6G («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factQUAAD7GTHV7N : ¬(TopologyByExample.HomogeneousSpace (spB7DMHR6CRSDI)) :=
  have _h1264 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h1265 : Nonempty TopologyByExample.MetricFan := conditionLTEHJQAX7S7X
  propLogicFMZQVVX55HZD _ _ _ _ _ Shared01.factA7HAZE5C7Y42 Shared01.factNOND76Q2SXA5 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factJ625EVZIUZMQ : ¬(TopologyByExample.BihomogeneousSpace (spB7DMHR6CRSDI)) :=
  propLogicHSOW4744KAQM _ _ factQUAAD7GTHV7N (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spB7DMHR6CRSDI)))
private theorem factNT2KUFJDIM7R : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spB7DMHR6CRSDI)) :=
  propLogic7N7EBELGY4PW _ _ _ _ _ _ _ Shared01.factOHABSGWTELAN Shared01.factA3NIYJQFF5WV Shared01.factOZFMTKGZF4FC Shared01.fact7WSWFO65MDNI («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factOGZQXHIZPNZ5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spB7DMHR6CRSDI)) :=
  propLogicHSOW4744KAQM _ _ factJ625EVZIUZMQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spB7DMHR6CRSDI)))
private theorem factHRL4T2WJOR75 : ¬(TopologyByExample.RigidSpace (spB7DMHR6CRSDI)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.fact6XEB4EV6U4EX («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact5F57QG7ZUAHF : SecondCountableTopology (spB7DMHR6CRSDI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOHABSGWTELAN Shared01.factA3NIYJQFF5WV («conditional_rule.sum-second-countable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact54QQHTANOFUG : ¬(TopologyByExample.EmbeddableInRealLine (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMHO4QJXTO4IQ («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTKZ4LGSUSJC3 : ¬(∃ o : LinearOrder (spB7DMHR6CRSDI), @OrderTopology (spB7DMHR6CRSDI) _ o.toPreorder) := by
  have h1280 : (SecondCountableTopology (spB7DMHR6CRSDI)) → (∃ o : LinearOrder (spB7DMHR6CRSDI), @OrderTopology (spB7DMHR6CRSDI) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spB7DMHR6CRSDI)) := by
    clear * -
    let X : Type _ := spB7DMHR6CRSDI
    intro h1 h2
    let : SecondCountableTopology (spB7DMHR6CRSDI) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spB7DMHR6CRSDI))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spB7DMHR6CRSDI))
  have h1275 : ¬(∃ o : LinearOrder (spB7DMHR6CRSDI), @OrderTopology (spB7DMHR6CRSDI) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spB7DMHR6CRSDI)) (∃ o : LinearOrder (spB7DMHR6CRSDI), @OrderTopology (spB7DMHR6CRSDI) _ o.toPreorder) (SecondCountableTopology (spB7DMHR6CRSDI)) fact5F57QG7ZUAHF fact54QQHTANOFUG h1280
  exact h1275
private theorem fact6LMJTNQTYO6E : ¬(TopologyByExample.DimAtMostOneSpace (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ3JJ5UA7YG3Z («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factRPB4VHQZ24OO : ¬(TopologyByExample.FiniteDimensionalSpace (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFENGZVUYHRPI («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem fact4K7IGLJU7NJJ : ¬(TopologyByExample.CountableDimensionalSpace (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHLEGV2KML7JN («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factIQRHAV5FDY3C : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spB7DMHR6CRSDI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGZGP7D5YX7FV («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factUBLDPZRMEJSG : TopologicalSpace.IsCompletelyMetrizableSpace (spB7DMHR6CRSDI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factMDDC64Z3OPYX Shared01.factXPC5LIWDRTCY («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
private theorem factNQ77HI3IWRNK : TopologicalSpace.SeparableSpace (spB7DMHR6CRSDI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHYJZQQW54RY5 Shared01.factEOYQG2JCZF6E («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (TopologyByExample.MetricFan)))
-- 0000000000000000010000000000000: sum(hilbert-cube, infinite-cage)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) := ⟨fact75DI25RESVHW, factSRZFMFJUEHJS, factNX4FZUNLNINP, factNKMRUIWVVMFN, factOGK2BEARZRT3, fact3H5WAK7BNVU6, factCQMCACSMSUWK, factRXLODK24RKZC, factPYRRJKPHX2JZ, fact5JU5WJKEPDIM, factBFFNO74K7WYN, factV3U3X4SN67UL, factWVRJIV4XJWXS, factOOJQWTPJXTAQ, factE72R2FKZYU42, fact2CTRQXBSUNFP, factEA5KOBXKHVXY, factPQEMSTN2U6XH, factCAUW4L77NP6F, factRY2KM7KLNY53, fact64UHLFAGXNXX, factN7GJHPUR3N2I, factNUZZIBBVZRUF, fact6TXBDBEZHIGE, factJ7K2PNOBRBLI, fact6VX5AC2FIGUB, factITU7DUAYNZDB, factWVWTH7G2IC4E, factTWD37IRA3P3B, factHS3BRJETEYUV, factOUQOM5IRTYO3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) = (fun i ↦ (131072 : Nat).testBit i.val) :=
  Core.mk_realises 131072 (dec_false fact75DI25RESVHW) (dec_false factSRZFMFJUEHJS) (dec_false factNX4FZUNLNINP) (dec_false factNKMRUIWVVMFN) (dec_false factOGK2BEARZRT3) (dec_false fact3H5WAK7BNVU6) (dec_false factCQMCACSMSUWK) (dec_false factRXLODK24RKZC) (dec_false factPYRRJKPHX2JZ) (dec_false fact5JU5WJKEPDIM) (dec_false factBFFNO74K7WYN) (dec_false factV3U3X4SN67UL) (dec_false factWVRJIV4XJWXS) (dec_false factOOJQWTPJXTAQ) (dec_false factE72R2FKZYU42) (dec_false fact2CTRQXBSUNFP) (dec_false factEA5KOBXKHVXY) (dec_true factPQEMSTN2U6XH) (dec_false factCAUW4L77NP6F) (dec_false factRY2KM7KLNY53) (dec_false fact64UHLFAGXNXX) (dec_false factN7GJHPUR3N2I) (dec_false factNUZZIBBVZRUF) (dec_false fact6TXBDBEZHIGE) (dec_false factJ7K2PNOBRBLI) (dec_false fact6VX5AC2FIGUB) (dec_false factITU7DUAYNZDB) (dec_false factWVWTH7G2IC4E) (dec_false factTWD37IRA3P3B) (dec_false factHS3BRJETEYUV) (dec_false factOUQOM5IRTYO3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131072 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), inferInstance, ⟨factEFNJXSYV5EZL, fact7LCZVBTABPXQ⟩, realises9⟩
-- 0000000000000000010100000000000: sum(metric-fan, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) := ⟨factXALQGHHXCTTI, fact2FXCZCOBBI43, factJLVID5V6WCU4, factTOML2TVU4RGD, factVNWESD2KZ3EV, factEK5EEDZ74NG3, factM7NGDGJLHP3F, factETDIWAGLOGZI, factLKQX72AFEGFU, factVEPOD26SEVBP, factK7HQFXDWQ6NN, factDEEAXISVB7JN, factBNUZTB2G2HWM, factRAFZQNTRRKDK, factBEXHZUWUSQ5E, factORB426TDSGG5, fact3TETDIQMLMJR, factKEBATVDDUNLA, factUVPUBRQISYCQ, factMW53CZSHTLSO, factRWII3BZGJGMT, factV5T363L6HKKM, factFIX5UJV6DWRZ, factE25D4GRARRLO, factWFBYTPX2LRNS, factZM7V5MVK7TGR, factVT4MSWZTWGPN, factNLFY4RBUI6AX, factTUAHDW5UUPXV, factXVQBXACGQE3U, fact3NXFB6LRG5W5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)) = (fun i ↦ (655360 : Nat).testBit i.val) :=
  Core.mk_realises 655360 (dec_false factXALQGHHXCTTI) (dec_false fact2FXCZCOBBI43) (dec_false factJLVID5V6WCU4) (dec_false factTOML2TVU4RGD) (dec_false factVNWESD2KZ3EV) (dec_false factEK5EEDZ74NG3) (dec_false factM7NGDGJLHP3F) (dec_false factETDIWAGLOGZI) (dec_false factLKQX72AFEGFU) (dec_false factVEPOD26SEVBP) (dec_false factK7HQFXDWQ6NN) (dec_false factDEEAXISVB7JN) (dec_false factBNUZTB2G2HWM) (dec_false factRAFZQNTRRKDK) (dec_false factBEXHZUWUSQ5E) (dec_false factORB426TDSGG5) (dec_false fact3TETDIQMLMJR) (dec_true factKEBATVDDUNLA) (dec_false factUVPUBRQISYCQ) (dec_true factMW53CZSHTLSO) (dec_false factRWII3BZGJGMT) (dec_false factV5T363L6HKKM) (dec_false factFIX5UJV6DWRZ) (dec_false factE25D4GRARRLO) (dec_false factWFBYTPX2LRNS) (dec_false factZM7V5MVK7TGR) (dec_false factVT4MSWZTWGPN) (dec_false factNLFY4RBUI6AX) (dec_false factTUAHDW5UUPXV) (dec_false factXVQBXACGQE3U) (dec_false fact3NXFB6LRG5W5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)), inferInstance, ⟨factCESCVCTY54IS, factVC4M4UNOWSZ6⟩, realises29⟩
-- 0000000000000000010000000000011: product(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) := ⟨factO3PSOZ3BDVBA, factW5NEBKVK6IUV, factMCJUWNZ2SPXL, factMFEUXVXTBEEH, factACEK3664IIHR, factQ4SK7CNMVSKK, factJGLHUFWOFVPT, factQTRL77UWNYPZ, factBJRJ2IITP3EZ, factPAHZFMQVMEH2, factPO65QDB52SCA, factJCCESCZHQDFK, factGZMOALZT3LYZ, factTATQ5WZQOEFB, factGKL6QQBCCEYZ, factUBRL6OIBK5LW, factEVZ7NDPXADPT, factWLI4UANUN4HU, factP7WDXHNPP3W6, factO5E4D3CPOPWW, factOHT4UJHWGN5P, factOZY4ZGHAOYXO, factPMJF3Y6J6EWZ, fact2MMIBVZPGDZC, factLQ224TFXD2YL, factB4EEOKUIQ7JM, factAQGFOOLYKA3S, factQXBFFQD6BZIW, factCJUMWIAANVTC, factFBMYSUW4ULSZ, factZB2NKT22YUAY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  Core.mk_realises 1610743808 (dec_false factO3PSOZ3BDVBA) (dec_false factW5NEBKVK6IUV) (dec_false factMCJUWNZ2SPXL) (dec_false factMFEUXVXTBEEH) (dec_false factACEK3664IIHR) (dec_false factQ4SK7CNMVSKK) (dec_false factJGLHUFWOFVPT) (dec_false factQTRL77UWNYPZ) (dec_false factBJRJ2IITP3EZ) (dec_false factPAHZFMQVMEH2) (dec_false factPO65QDB52SCA) (dec_false factJCCESCZHQDFK) (dec_false factGZMOALZT3LYZ) (dec_false factTATQ5WZQOEFB) (dec_false factGKL6QQBCCEYZ) (dec_false factUBRL6OIBK5LW) (dec_false factEVZ7NDPXADPT) (dec_true factWLI4UANUN4HU) (dec_false factP7WDXHNPP3W6) (dec_false factO5E4D3CPOPWW) (dec_false factOHT4UJHWGN5P) (dec_false factOZY4ZGHAOYXO) (dec_false factPMJF3Y6J6EWZ) (dec_false fact2MMIBVZPGDZC) (dec_false factLQ224TFXD2YL) (dec_false factB4EEOKUIQ7JM) (dec_false factAQGFOOLYKA3S) (dec_false factQXBFFQD6BZIW) (dec_false factCJUMWIAANVTC) (dec_true factFBMYSUW4ULSZ) (dec_true factZB2NKT22YUAY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), inferInstance, ⟨factDG3FEZXMRY3R, factWWM6QOKB5UIU⟩, realises59⟩
-- 0000000000000001110000000000011: compact-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(PreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(LocallyConnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CompactCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes)) ∧ (¬(DiscreteTopology TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes)) ∧ (¬(ContractibleSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes)) ∧ (CompactSpace TopologyByExample.CompactCubes) ∧ (LocallyCompactSpace TopologyByExample.CompactCubes) ∧ (SigmaCompactSpace TopologyByExample.CompactCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes) := ⟨factD3J7H33VOY2F, factHRPPQ6XCQUAJ, Shared01.fact65CYMTC5HQS6, factYTVZRCG53ZAP, factKTC6EO2WOQYI, Shared01.factN346WXLYRYZG, Shared01.factUVBDUXRH3ZXR, Shared01.factBJVEXTMOLXU3, Shared01.factEIUP33AT2JFL, Shared01.factBZI4FXRW4LW6, Shared01.factA67Z4XPBTSIL, Shared01.fact4LHF5CT2445M, Shared01.factEUD64BZTMS5R, factZRAVH5REPDE2, factNWOK7AR5RJKI, Shared01.fact4MWDKTT6UQMA, Shared01.factC5ZXWJW27FAS, Shared01.fact5JU2GMBWFFNW, Shared01.fact734EQTAX3J3O, Shared01.factRZ7IEOGQSINB, factKY73VNH3RLTD, fact6VJQTJLGS3IW, Shared01.factDZFZIHQ4LPVN, factPFMDTOCGUNXE, Shared01.factIRV2KEY44AOZ, factW6RBYTVU5X7U, Shared01.factLIIWFY3TOXAQ, Shared01.factT5PGSBOO25PM, Shared01.factLSXSSQPDTHM3, Shared01.factGPTAKFMAMJB3, Shared01.factSUOTT6NUVB2T⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow (TopologyByExample.CompactCubes) = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  Core.mk_realises 1610842112 (dec_false factD3J7H33VOY2F) (dec_false factHRPPQ6XCQUAJ) (dec_false Shared01.fact65CYMTC5HQS6) (dec_false factYTVZRCG53ZAP) (dec_false factKTC6EO2WOQYI) (dec_false Shared01.factN346WXLYRYZG) (dec_false Shared01.factUVBDUXRH3ZXR) (dec_false Shared01.factBJVEXTMOLXU3) (dec_false Shared01.factEIUP33AT2JFL) (dec_false Shared01.factBZI4FXRW4LW6) (dec_false Shared01.factA67Z4XPBTSIL) (dec_false Shared01.fact4LHF5CT2445M) (dec_false Shared01.factEUD64BZTMS5R) (dec_false factZRAVH5REPDE2) (dec_false factNWOK7AR5RJKI) (dec_true Shared01.fact4MWDKTT6UQMA) (dec_true Shared01.factC5ZXWJW27FAS) (dec_true Shared01.fact5JU2GMBWFFNW) (dec_false Shared01.fact734EQTAX3J3O) (dec_false Shared01.factRZ7IEOGQSINB) (dec_false factKY73VNH3RLTD) (dec_false fact6VJQTJLGS3IW) (dec_false Shared01.factDZFZIHQ4LPVN) (dec_false factPFMDTOCGUNXE) (dec_false Shared01.factIRV2KEY44AOZ) (dec_false factW6RBYTVU5X7U) (dec_false Shared01.factLIIWFY3TOXAQ) (dec_false Shared01.factT5PGSBOO25PM) (dec_false Shared01.factLSXSSQPDTHM3) (dec_true Shared01.factGPTAKFMAMJB3) (dec_true Shared01.factSUOTT6NUVB2T)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactCubes), inferInstance, ⟨Shared01.factNBQMXDLUH76T, Shared01.fact4ZYBHEO5WNRB⟩, realises62⟩
-- 0000000000000000010100000000011: sum(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) := ⟨factGRQFP7SUQ7IN, factGVNITUS7L77Q, fact5PEHNLACZHUR, factF7WR3CCAJJFJ, factPYFULMU3S2E5, factNAXWM625BUIQ, factU3IMLO2COPLS, factBDEZFTRC5LUX, factSJBYBRGJCZ3Z, factQPAU36KXZ4JR, factZ4WR3MTXQDWE, factUNKORBZZB4KZ, factUO4HWYQCUKOF, factGJ5NX6DUHYQF, factGTVKNVHF7V7B, factRMBZWPBLZ7ZM, factA4P6O2YDH4PG, fact2F3Z3YVMENZM, fact4AFWOIXUX6PD, factNSMFLRGEGK2Q, factHOFYVIU4N77B, factQEECBOQY34SM, factAAH5YP6KX274, factDPOYAWJMKIQT, factVISEYUZJPPPR, fact27FT5NTHN2OD, fact2P77RXBQHXGD, factGXXMRP6T3FGS, fact73QDC2H2N4CZ, fact2K67WR7KJGBT, factIOTCQXRJHSSJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  Core.mk_realises 1611268096 (dec_false factGRQFP7SUQ7IN) (dec_false factGVNITUS7L77Q) (dec_false fact5PEHNLACZHUR) (dec_false factF7WR3CCAJJFJ) (dec_false factPYFULMU3S2E5) (dec_false factNAXWM625BUIQ) (dec_false factU3IMLO2COPLS) (dec_false factBDEZFTRC5LUX) (dec_false factSJBYBRGJCZ3Z) (dec_false factQPAU36KXZ4JR) (dec_false factZ4WR3MTXQDWE) (dec_false factUNKORBZZB4KZ) (dec_false factUO4HWYQCUKOF) (dec_false factGJ5NX6DUHYQF) (dec_false factGTVKNVHF7V7B) (dec_false factRMBZWPBLZ7ZM) (dec_false factA4P6O2YDH4PG) (dec_true fact2F3Z3YVMENZM) (dec_false fact4AFWOIXUX6PD) (dec_true factNSMFLRGEGK2Q) (dec_false factHOFYVIU4N77B) (dec_false factQEECBOQY34SM) (dec_false factAAH5YP6KX274) (dec_false factDPOYAWJMKIQT) (dec_false factVISEYUZJPPPR) (dec_false fact27FT5NTHN2OD) (dec_false fact2P77RXBQHXGD) (dec_false factGXXMRP6T3FGS) (dec_false fact73QDC2H2N4CZ) (dec_true fact2K67WR7KJGBT) (dec_true factIOTCQXRJHSSJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨factPBYA2RH3SITR, factZG64QOHAWLG6⟩, realises65⟩
-- 0000000000000000010100000000111: sum(plane, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) := ⟨fact4SKOJ6NZ5U2L, factRS3MIU43UBOW, fact2JU2THHAOLOE, factDE7S5RSU6HF4, factVLR2WUOWE74T, factODZ7CDIWWPET, fact6QKK7UYCITX7, factCOXKIA2VWD3D, factM34BS5YHPEYW, factEGKJPBMJZBQ3, factOBW4FKMFA6UD, factJJPYBIZX7DZM, factGCE34627ICO7, factXVXXKK2YW3QZ, factQJMOPT3ZOZ2F, factYBM4EAE2KADC, factLPU2L7DIMTQF, fact2ELMAPEHWMUJ, factTSU4NAJUMJY6, factKPW4PY6GWJ4E, fact6TEX7IFBBGPT, factVCFZZESPS7RO, factDU7IKPM4MJRY, factVOTVTVN4PPRH, factAFIYBLQL2ZCQ, factLTWTTFNXI4CA, factCKWXCGQFC2PK, fact5MNR5EGDAXKY, factIOY74E2T2NO4, factDIVQU56LWWWP, factNPHSTXGRFZA7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (1879703552 : Nat).testBit i.val) :=
  Core.mk_realises 1879703552 (dec_false fact4SKOJ6NZ5U2L) (dec_false factRS3MIU43UBOW) (dec_false fact2JU2THHAOLOE) (dec_false factDE7S5RSU6HF4) (dec_false factVLR2WUOWE74T) (dec_false factODZ7CDIWWPET) (dec_false fact6QKK7UYCITX7) (dec_false factCOXKIA2VWD3D) (dec_false factM34BS5YHPEYW) (dec_false factEGKJPBMJZBQ3) (dec_false factOBW4FKMFA6UD) (dec_false factJJPYBIZX7DZM) (dec_false factGCE34627ICO7) (dec_false factXVXXKK2YW3QZ) (dec_false factQJMOPT3ZOZ2F) (dec_false factYBM4EAE2KADC) (dec_false factLPU2L7DIMTQF) (dec_true fact2ELMAPEHWMUJ) (dec_false factTSU4NAJUMJY6) (dec_true factKPW4PY6GWJ4E) (dec_false fact6TEX7IFBBGPT) (dec_false factVCFZZESPS7RO) (dec_false factDU7IKPM4MJRY) (dec_false factVOTVTVN4PPRH) (dec_false factAFIYBLQL2ZCQ) (dec_false factLTWTTFNXI4CA) (dec_false factCKWXCGQFC2PK) (dec_false fact5MNR5EGDAXKY) (dec_true factIOY74E2T2NO4) (dec_true factDIVQU56LWWWP) (dec_true factNPHSTXGRFZA7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879703552 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨factGCU7BI6LCCZE, fact5JWSOEMUEJKB⟩, realises80⟩
-- 0000000000000000110000100000111: sum(plane, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → Bool)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) := ⟨factTZUUUAR36SDI, factCD5TKHE3BMSZ, factORRN4PK2SUCG, factINNFECXTQP5R, factQDQMNXTY7SNK, factEHX5WPBRHZM5, fact2JZ7YJZXQBGR, fact7DPPCU3SXWCU, fact6QHR7M3KZFUO, factDQ6AM2EH3TTQ, factFTVYIHH4257X, factGNYEIC2YFQJ4, factBNBCRB7EENVE, factM6GTFXTGT553, fact6ZJKN6DQPPBX, fact4XYU27TBQRTY, factDYJW427ARQB6, factYYPVRQUBFTGP, fact3KHL45F434XH, fact33RBOZHF3X5G, factUIXTLWL5G6SV, factP2QAOEWYDDYF, fact7MAGC2BIXQVL, factHR4UW54IHHNG, factSOSDH2ZLQU2W, fact3K74Y5CCILXL, fact2JZ25REPRCYU, factOJ7JE62CIFEX, factJT7KUP6277HL, factRSPPTJQLVJGQ, factKH2ED7FH2YUG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  Core.mk_realises 1883439104 (dec_false factTZUUUAR36SDI) (dec_false factCD5TKHE3BMSZ) (dec_false factORRN4PK2SUCG) (dec_false factINNFECXTQP5R) (dec_false factQDQMNXTY7SNK) (dec_false factEHX5WPBRHZM5) (dec_false fact2JZ7YJZXQBGR) (dec_false fact7DPPCU3SXWCU) (dec_false fact6QHR7M3KZFUO) (dec_false factDQ6AM2EH3TTQ) (dec_false factFTVYIHH4257X) (dec_false factGNYEIC2YFQJ4) (dec_false factBNBCRB7EENVE) (dec_false factM6GTFXTGT553) (dec_false fact6ZJKN6DQPPBX) (dec_false fact4XYU27TBQRTY) (dec_true factDYJW427ARQB6) (dec_true factYYPVRQUBFTGP) (dec_false fact3KHL45F434XH) (dec_false fact33RBOZHF3X5G) (dec_false factUIXTLWL5G6SV) (dec_false factP2QAOEWYDDYF) (dec_true fact7MAGC2BIXQVL) (dec_false factHR4UW54IHHNG) (dec_false factSOSDH2ZLQU2W) (dec_false fact3K74Y5CCILXL) (dec_false fact2JZ25REPRCYU) (dec_false factOJ7JE62CIFEX) (dec_true factJT7KUP6277HL) (dec_true factRSPPTJQLVJGQ) (dec_true factKH2ED7FH2YUG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883439104 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → Bool)), inferInstance, ⟨factVMWAJN3URNFJ, factTHMNXHB4HJJF⟩, realises87⟩
-- 0000000000000000110100100000111: sum(sum(plane, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(PreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (LocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨factI7CXDDZAPQGW, factMSAWZDWIMPCZ, factMYN4TSQ7RSQE, fact2VL3APCF6KQ7, fact3KOOELEX4WP3, factJZWF4M54N5XU, factALLZ6IQN7D22, factSCUITVWHKE7O, factQ4TK6EXWXCIB, factG2FSWO5IJO63, factRBWRQ5LWGIBG, factFNCJTERXVCHE, factHYYKEQZ62YN2, factFJYUFHFEPX3D, fact2B3VQ2FIRFKO, factPEK72BQEZUPO, factL3M23RW5ICX3, factK7IPJ7MH2ISG, fact2FWZIKR4ZSUL, factNAD4YTJT2E2U, factDPNSLPTD2DEN, factTDMHLVCLS4II, factUG35WU4LSCQY, factJ767EY2SO74V, fact6BKTJQIOZ6BO, factQDRHKYM27CWS, factZOXSVU4VJJND, factNQYN7JRU4IY2, factS7O3YEHEJP42, fact3KDZWTYATKHD, factCUKTPEX3ECKE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow (((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883963392 : Nat).testBit i.val) :=
  Core.mk_realises 1883963392 (dec_false factI7CXDDZAPQGW) (dec_false factMSAWZDWIMPCZ) (dec_false factMYN4TSQ7RSQE) (dec_false fact2VL3APCF6KQ7) (dec_false fact3KOOELEX4WP3) (dec_false factJZWF4M54N5XU) (dec_false factALLZ6IQN7D22) (dec_false factSCUITVWHKE7O) (dec_false factQ4TK6EXWXCIB) (dec_false factG2FSWO5IJO63) (dec_false factRBWRQ5LWGIBG) (dec_false factFNCJTERXVCHE) (dec_false factHYYKEQZ62YN2) (dec_false factFJYUFHFEPX3D) (dec_false fact2B3VQ2FIRFKO) (dec_false factPEK72BQEZUPO) (dec_true factL3M23RW5ICX3) (dec_true factK7IPJ7MH2ISG) (dec_false fact2FWZIKR4ZSUL) (dec_true factNAD4YTJT2E2U) (dec_false factDPNSLPTD2DEN) (dec_false factTDMHLVCLS4II) (dec_true factUG35WU4LSCQY) (dec_false factJ767EY2SO74V) (dec_false fact6BKTJQIOZ6BO) (dec_false factQDRHKYM27CWS) (dec_false factZOXSVU4VJJND) (dec_false factNQYN7JRU4IY2) (dec_true factS7O3YEHEJP42) (dec_true fact3KDZWTYATKHD) (dec_true factCUKTPEX3ECKE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883963392 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨factJUPRDMTLO5UC, factRJRKV5RE52E7⟩, realises90⟩
-- 0000010000000000010000000001111: sum(product(cantor-set, metric-fan), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨factUAINMQOXIS3B, factWCD3CSQBMTBU, factKLXIZVQOZFMG, fact3KCPZ4OF6SHC, factVEWEDVZWCUXJ, factNALWMTVGKWRW, fact44MTVA7ETAYC, factWZ45EFEE5RMC, factMK4KC2SID4RE, factPMJKFRFKC3CA, factJWCKD7JFWIFD, factHZXJ6PDUBR6G, factZMAXTG4H4RWU, factK24F5RIREOEU, factNYE6F3F3AWEB, factZT6RAWHSKYG7, fact5ZS2R2BOS6JD, factMFGOJHZDO36C, factSZ2G4PZFFCLK, factCNNDPDYZU6FO, factE3XQYIIONDHT, factVFO5OUOOQIKU, factE5JWSDDBKEVL, factXNQUOSRR6L2J, factQJSNAPR2OCLS, factIIX5GYV5HIMH, factGYQHY7B3NAJX, factARQNYTD6UK36, factZ5ZJTPM6B7BC, factSTV7DJ2GZL7Y, fact32IRFLY5J6S3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  Core.mk_realises 2013397024 (dec_false factUAINMQOXIS3B) (dec_false factWCD3CSQBMTBU) (dec_false factKLXIZVQOZFMG) (dec_false fact3KCPZ4OF6SHC) (dec_false factVEWEDVZWCUXJ) (dec_true factNALWMTVGKWRW) (dec_false fact44MTVA7ETAYC) (dec_false factWZ45EFEE5RMC) (dec_false factMK4KC2SID4RE) (dec_false factPMJKFRFKC3CA) (dec_false factJWCKD7JFWIFD) (dec_false factHZXJ6PDUBR6G) (dec_false factZMAXTG4H4RWU) (dec_false factK24F5RIREOEU) (dec_false factNYE6F3F3AWEB) (dec_false factZT6RAWHSKYG7) (dec_false fact5ZS2R2BOS6JD) (dec_true factMFGOJHZDO36C) (dec_false factSZ2G4PZFFCLK) (dec_false factCNNDPDYZU6FO) (dec_false factE3XQYIIONDHT) (dec_false factVFO5OUOOQIKU) (dec_false factE5JWSDDBKEVL) (dec_false factXNQUOSRR6L2J) (dec_false factQJSNAPR2OCLS) (dec_false factIIX5GYV5HIMH) (dec_false factGYQHY7B3NAJX) (dec_true factARQNYTD6UK36) (dec_true factZ5ZJTPM6B7BC) (dec_true factSTV7DJ2GZL7Y) (dec_true fact32IRFLY5J6S3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013397024 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.MetricFan)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact2TZJWOKQGNWH, factY2WPRJ4HNOTT⟩, realises107⟩
-- 0000000000000000010100000001111: sum(product(cantor-set, comb-space), metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) := ⟨factN6Z2MGNKSEXD, factWOZ3KTALJIWC, fact7WWW2KAN4MYF, factT7J57X644EYD, factPBLAJ6IWV6YD, factY346SE5ZS3MI, fact3E4BTS3Q3JQY, factWNKIJIX3UVOO, fact2BQPDLRC7WBV, factMG7XEUVKNHDR, factMYBSUZAJCXJZ, factVTTT5ST5AFDU, factTWMNKZCDR27W, fact72BJY4BL5LTL, factO7TAGT2DFOOG, factEHWR3OPT42AT, factQLQ7S567NJ4P, factL42AKWAAE6HK, factY55H2E5DESPF, factLLDHNEKNYXBS, factHUX7HBTYCP3A, factXG6NAAA54RKG, factRBDS6Q7DYC2M, factLBKPQNSKPRRT, factJ4OXPH4HZHXK, factXMP3FPGVE2RM, factYCRKZGJWYEHX, factK3S2XI7NRMTI, factMJC2LGD727SO, factZEG73OMMYJU3, factPTBW6L4WLVUT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013921280 : Nat).testBit i.val) :=
  Core.mk_realises 2013921280 (dec_false factN6Z2MGNKSEXD) (dec_false factWOZ3KTALJIWC) (dec_false fact7WWW2KAN4MYF) (dec_false factT7J57X644EYD) (dec_false factPBLAJ6IWV6YD) (dec_false factY346SE5ZS3MI) (dec_false fact3E4BTS3Q3JQY) (dec_false factWNKIJIX3UVOO) (dec_false fact2BQPDLRC7WBV) (dec_false factMG7XEUVKNHDR) (dec_false factMYBSUZAJCXJZ) (dec_false factVTTT5ST5AFDU) (dec_false factTWMNKZCDR27W) (dec_false fact72BJY4BL5LTL) (dec_false factO7TAGT2DFOOG) (dec_false factEHWR3OPT42AT) (dec_false factQLQ7S567NJ4P) (dec_true factL42AKWAAE6HK) (dec_false factY55H2E5DESPF) (dec_true factLLDHNEKNYXBS) (dec_false factHUX7HBTYCP3A) (dec_false factXG6NAAA54RKG) (dec_false factRBDS6Q7DYC2M) (dec_false factLBKPQNSKPRRT) (dec_false factJ4OXPH4HZHXK) (dec_false factXMP3FPGVE2RM) (dec_false factYCRKZGJWYEHX) (dec_true factK3S2XI7NRMTI) (dec_true factMJC2LGD727SO) (dec_true factZEG73OMMYJU3) (dec_true factPTBW6L4WLVUT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921280 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨factQOQK2APDDU3K, fact5WJE75EPL3WM⟩, realises131⟩
-- 0000010000000000010100000001111: sum(metric-fan, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨factX4IQJWG3VK5R, fact3IVHOWY3T2KB, factQ66OH3D3C24D, fact3YI2XYN4ZJJR, factMQFXPZQJOBHE, factF7RLDX2RNLCL, factEVPVZ6MJ6M3P, factKMYPXLYVZSPB, factS46URWIOGTYS, factPCHAGVNGKABT, factUIZOKLES26NX, factIQ36AD5UJRJM, factXD2QYZ3NQHWM, factGDMOX444WCF5, fact2WHN2QKMXCUX, factNGLLC4EDRWCZ, factAJRQCPQXJZQ4, factILSY455ZJTAA, factW2XXSSNDUDMZ, factHYSFR3O2PEXI, fact7OWXZOBHSUMI, fact33X2BWE3JOH4, factLABLW6BBPXDX, fact7USRAB5M3HJB, factOX5KZKVHCMCQ, factBEFAV6NNRJBA, factEJVTSBYQCQDP, fact44SZC66NTVRT, factUCTI4GFFJT5C, factZ56LEADLIV4V, factGDNL5K4NF7YM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  Core.mk_realises 2013921312 (dec_false factX4IQJWG3VK5R) (dec_false fact3IVHOWY3T2KB) (dec_false factQ66OH3D3C24D) (dec_false fact3YI2XYN4ZJJR) (dec_false factMQFXPZQJOBHE) (dec_true factF7RLDX2RNLCL) (dec_false factEVPVZ6MJ6M3P) (dec_false factKMYPXLYVZSPB) (dec_false factS46URWIOGTYS) (dec_false factPCHAGVNGKABT) (dec_false factUIZOKLES26NX) (dec_false factIQ36AD5UJRJM) (dec_false factXD2QYZ3NQHWM) (dec_false factGDMOX444WCF5) (dec_false fact2WHN2QKMXCUX) (dec_false factNGLLC4EDRWCZ) (dec_false factAJRQCPQXJZQ4) (dec_true factILSY455ZJTAA) (dec_false factW2XXSSNDUDMZ) (dec_true factHYSFR3O2PEXI) (dec_false fact7OWXZOBHSUMI) (dec_false fact33X2BWE3JOH4) (dec_false factLABLW6BBPXDX) (dec_false fact7USRAB5M3HJB) (dec_false factOX5KZKVHCMCQ) (dec_false factBEFAV6NNRJBA) (dec_false factEJVTSBYQCQDP) (dec_true fact44SZC66NTVRT) (dec_true factUCTI4GFFJT5C) (dec_true factZ56LEADLIV4V) (dec_true factGDNL5K4NF7YM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨factFNMOX7A3YF75, factOJ25XCMLRMXA⟩, realises132⟩
-- 0000011110011000010000000111111: product(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) := ⟨factE7FSBZGB5XP5, factSFNO7AGGUWRU, factZID5W4GB46M2, factHJ7CKR6CVUNK, factUVR5FJMLNN6Q, factUTOB6GJS4WHK, factSGSK7EQMDGLI, fact5BE62LWJ3JT6, factMLKYRTPTJR5D, factT6VEGIF7SGG7, factXW75YXXM7H3T, factYFTLKD364VUH, factKHPQNGFGDICB, factZ5H3NE7325W3, factW2NARTHBYHWE, factRQ4ANNKFZ333, factH2SSSTCPHMT2, factZ3AWUM4U7WZC, factRENPA5RVUAMM, fact6MXN6Z4ZANSV, factEQXL3YSP2V3E, factHGKW7CURKWZM, factPF2RCLMICWSP, factQ2A36SCI3QGP, factVY4WGWIYZ57D, factKQ56SZB3LCES, factI64UP66FZQJJ, factXDHSBJDR54VC, factHOQYIGDMOM3P, factEBDD56EPVCUW, fact4L6TW7NZ7AAM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.MetricFan)) = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  Core.mk_realises 2114066912 (dec_false factE7FSBZGB5XP5) (dec_false factSFNO7AGGUWRU) (dec_false factZID5W4GB46M2) (dec_false factHJ7CKR6CVUNK) (dec_false factUVR5FJMLNN6Q) (dec_true factUTOB6GJS4WHK) (dec_true factSGSK7EQMDGLI) (dec_true fact5BE62LWJ3JT6) (dec_true factMLKYRTPTJR5D) (dec_false factT6VEGIF7SGG7) (dec_false factXW75YXXM7H3T) (dec_true factYFTLKD364VUH) (dec_true factKHPQNGFGDICB) (dec_false factZ5H3NE7325W3) (dec_false factW2NARTHBYHWE) (dec_false factRQ4ANNKFZ333) (dec_false factH2SSSTCPHMT2) (dec_true factZ3AWUM4U7WZC) (dec_false factRENPA5RVUAMM) (dec_false fact6MXN6Z4ZANSV) (dec_false factEQXL3YSP2V3E) (dec_false factHGKW7CURKWZM) (dec_false factPF2RCLMICWSP) (dec_false factQ2A36SCI3QGP) (dec_false factVY4WGWIYZ57D) (dec_true factKQ56SZB3LCES) (dec_true factI64UP66FZQJJ) (dec_true factXDHSBJDR54VC) (dec_true factHOQYIGDMOM3P) (dec_true factEBDD56EPVCUW) (dec_true fact4L6TW7NZ7AAM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.MetricFan)), inferInstance, ⟨factJIHH57S5AXHV, factOXTEMI3PN3HW⟩, realises160⟩
-- 0000011110011000010100000111111: sum(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) := ⟨factMLNV5Q4CXVDQ, factAKUCCNWM7TPN, factRLE26SL3BLT3, factUZ36YMPNHDVR, factOJZA3FKVFPHU, fact6QWDJWDE5XZT, factAL25AHPDHL7U, fact2J2JWXXAXFLW, factL5CIXO347LZH, factSZF2HVFOONSB, factVNVMPQEBD54X, factAQ6HF2V6HDU2, factKQEQ33R64V4U, factTF63ZYMIKEJ4, factN6R67BU6RIJN, factAWXTUIS3QV66, factSLEQ7JHY6F7I, factF2E732TK5PMM, factL4YWRVKSNPGE, factJGNBI2Y7RUMC, factFXL54AY7V6CO, factMXX74YGAIQUJ, factWAPWIK7JEZYD, factMOV7ZLZ5H35Y, factLTZXFN5NVED5, factZNE4IT5KTD7W, factNYZI3FTFPVDL, factOR4IDMHGUNR3, factZLYU4WNM5DK4, factH2ZELSWBD6WQ, factBVIBVGOSSSCZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  Core.mk_realises 2114591200 (dec_false factMLNV5Q4CXVDQ) (dec_false factAKUCCNWM7TPN) (dec_false factRLE26SL3BLT3) (dec_false factUZ36YMPNHDVR) (dec_false factOJZA3FKVFPHU) (dec_true fact6QWDJWDE5XZT) (dec_true factAL25AHPDHL7U) (dec_true fact2J2JWXXAXFLW) (dec_true factL5CIXO347LZH) (dec_false factSZF2HVFOONSB) (dec_false factVNVMPQEBD54X) (dec_true factAQ6HF2V6HDU2) (dec_true factKQEQ33R64V4U) (dec_false factTF63ZYMIKEJ4) (dec_false factN6R67BU6RIJN) (dec_false factAWXTUIS3QV66) (dec_false factSLEQ7JHY6F7I) (dec_true factF2E732TK5PMM) (dec_false factL4YWRVKSNPGE) (dec_true factJGNBI2Y7RUMC) (dec_false factFXL54AY7V6CO) (dec_false factMXX74YGAIQUJ) (dec_false factWAPWIK7JEZYD) (dec_false factMOV7ZLZ5H35Y) (dec_false factLTZXFN5NVED5) (dec_true factZNE4IT5KTD7W) (dec_true factNYZI3FTFPVDL) (dec_true factOR4IDMHGUNR3) (dec_true factZLYU4WNM5DK4) (dec_true factH2ZELSWBD6WQ) (dec_true factBVIBVGOSSSCZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨factSW5ICJDEXHKU, factNQI2L2L57U63⟩, realises167⟩
-- 0000010000000000010000000000000: product(countable-power-pseudo-arc, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)))) := ⟨fact7NEQ6L4P42Q6, fact3EWK3HQFVGZS, fact6IFEBFXZVMZD, factCBIOEIFF5HTM, factCZSMFRX6SPS2, factSYLIUYU3H74F, fact4XHKPSCNOKOI, factJO6FHIBKRRNI, factLZWME2OEBCLR, factWPFLGS4F25BS, factZOQK4IBTVZT7, factZX7X4FGZZNVF, factWEEUQ442GPKS, factMZXGHLEZ4INX, factHOJ2Z65LY7EF, factY6VBGSWPTOAE, factGJ3TV2X77QE2, factBBEB5U6DY7I3, fact437Q4HIKD7JH, factHY7KIUYSML2N, fact5F6EH6G7A7YX, fact6WDPHBY3EKUX, fact2F54HMLBPAD2, factCIPQOIKAZVSA, factT5POVNGETEE5, factR2XFW7S7FGUB, factW6L3ISOV4LUD, factW7TVMYSDZT6M, factFT7A7LSIVFOI, fact3CBQMJ25G4FG, fact56AHXALMCYZ7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)) = (fun i ↦ (131104 : Nat).testBit i.val) :=
  Core.mk_realises 131104 (dec_false fact7NEQ6L4P42Q6) (dec_false fact3EWK3HQFVGZS) (dec_false fact6IFEBFXZVMZD) (dec_false factCBIOEIFF5HTM) (dec_false factCZSMFRX6SPS2) (dec_true factSYLIUYU3H74F) (dec_false fact4XHKPSCNOKOI) (dec_false factJO6FHIBKRRNI) (dec_false factLZWME2OEBCLR) (dec_false factWPFLGS4F25BS) (dec_false factZOQK4IBTVZT7) (dec_false factZX7X4FGZZNVF) (dec_false factWEEUQ442GPKS) (dec_false factMZXGHLEZ4INX) (dec_false factHOJ2Z65LY7EF) (dec_false factY6VBGSWPTOAE) (dec_false factGJ3TV2X77QE2) (dec_true factBBEB5U6DY7I3) (dec_false fact437Q4HIKD7JH) (dec_false factHY7KIUYSML2N) (dec_false fact5F6EH6G7A7YX) (dec_false fact6WDPHBY3EKUX) (dec_false fact2F54HMLBPAD2) (dec_false factCIPQOIKAZVSA) (dec_false factT5POVNGETEE5) (dec_false factR2XFW7S7FGUB) (dec_false factW6L3ISOV4LUD) (dec_false factW7TVMYSDZT6M) (dec_false factFT7A7LSIVFOI) (dec_false fact3CBQMJ25G4FG) (dec_false fact56AHXALMCYZ7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131104 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) × (TopologyByExample.MetricFan)), inferInstance, ⟨factR3BFZOYPWPCW, factJAQF6CMRHZYM⟩, realises207⟩
-- 0000010000000000010100000000000: sum(countable-power-pseudo-arc, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness208 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)))) := ⟨factMG7CXT4AOAHZ, factRRTKVXBMFRP3, factU3XSRJOQYNZS, fact5LL3AE62EQHG, factHSH4RJAYVHWA, factYUI4S7LHZIR4, factGBHC6VWKEUC6, factQ4SLWGJVEJA6, factFWBN66573F57, factE73QV2SXUSFM, fact2QGHJEQDPPP7, fact653HAP25RASR, factLF3NU2U4XT5H, factMW7OMKBEWBMI, fact3QFPUUAL3R7G, factXL7WJI5QOWAD, factFYP4WWQJWYXV, factZJURUDQHZ4HP, factTPNF5OFGPS5S, factCQROKTVLXYS6, factQUAAD7GTHV7N, factJ625EVZIUZMQ, factNT2KUFJDIM7R, factOGZQXHIZPNZ5, factHRL4T2WJOR75, factTKZ4LGSUSJC3, fact54QQHTANOFUG, fact6LMJTNQTYO6E, factRPB4VHQZ24OO, fact4K7IGLJU7NJJ, factIQRHAV5FDY3C⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises208 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (655392 : Nat).testBit i.val) :=
  Core.mk_realises 655392 (dec_false factMG7CXT4AOAHZ) (dec_false factRRTKVXBMFRP3) (dec_false factU3XSRJOQYNZS) (dec_false fact5LL3AE62EQHG) (dec_false factHSH4RJAYVHWA) (dec_true factYUI4S7LHZIR4) (dec_false factGBHC6VWKEUC6) (dec_false factQ4SLWGJVEJA6) (dec_false factFWBN66573F57) (dec_false factE73QV2SXUSFM) (dec_false fact2QGHJEQDPPP7) (dec_false fact653HAP25RASR) (dec_false factLF3NU2U4XT5H) (dec_false factMW7OMKBEWBMI) (dec_false fact3QFPUUAL3R7G) (dec_false factXL7WJI5QOWAD) (dec_false factFYP4WWQJWYXV) (dec_true factZJURUDQHZ4HP) (dec_false factTPNF5OFGPS5S) (dec_true factCQROKTVLXYS6) (dec_false factQUAAD7GTHV7N) (dec_false factJ625EVZIUZMQ) (dec_false factNT2KUFJDIM7R) (dec_false factOGZQXHIZPNZ5) (dec_false factHRL4T2WJOR75) (dec_false factTKZ4LGSUSJC3) (dec_false fact54QQHTANOFUG) (dec_false fact6LMJTNQTYO6E) (dec_false factRPB4VHQZ24OO) (dec_false fact4K7IGLJU7NJJ) (dec_false factIQRHAV5FDY3C)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655392 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨factUBLDPZRMEJSG, factNQ77HI3IWRNK⟩, realises208⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
