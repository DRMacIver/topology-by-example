/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Slices.CompactHausdorff.WitnessShared01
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
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcPathTools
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
import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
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
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CozeroMore
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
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
import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesProperties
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
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 12 for explicit study spaces.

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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
private noncomputable abbrev spQZJI4N42QKDI := (TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)
private noncomputable abbrev spKYXWLKGX2LOU := (TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)
private noncomputable abbrev sp6HQZGS5DFENN := TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)
private noncomputable abbrev spKFTMPMIIBBRY := ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)
private noncomputable abbrev spZTXKXE2J3P4X := (ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)
private noncomputable abbrev sp2I3ZOO3ZFU7I := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev spITFNBJNQMEHV := (Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)
private noncomputable abbrev spZY2KLKFCV2V6 := (Circle) ⊕ (TopologyByExample.CompactUncountableStar)
private noncomputable abbrev spQB6EZNKLJFOQ := (ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)
private theorem factPNYLIX4VUCOR : ¬(Finite (spKFTMPMIIBBRY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJETZUMMSPDJB («conditional_rule.sum-finite» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factUGFSLWTW37TR : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
private theorem fact5BWAV6W2AMRC : CompletelyRegularSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factUGFSLWTW37TR (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Circle)))
private theorem fact2PKR7OFCGQRC : ¬(Countable Circle) :=
  propLogicYBXLQPAK6EFF _ _ _ fact5BWAV6W2AMRC Shared01.factQXCBVKXH47MD (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (Circle)))
private theorem factNBUVLUSF2J45 : ¬(Countable (spKFTMPMIIBBRY)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact2PKR7OFCGQRC («conditional_rule.sum-countable» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factAYBBZ6PKP6YX : Cardinal.mk (sp2I3ZOO3ZFU7I) ≤ Cardinal.continuum :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZAWA42PZE7XQ Shared01.factGTJAR3KXT3VN («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact5GWDUYKLL4AK : Cardinal.mk (spKFTMPMIIBBRY) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAYBBZ6PKP6YX Shared01.fact4OMJWGQB52JK («conditional_rule.sum-cardinality-at-most-c» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factAX3JUTULIEPR : TopologyByExample.WeightAtMostContinuum (sp2I3ZOO3ZFU7I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4QQPIY6UIRTA Shared01.fact4XXBESVIXLEP («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factBC6VZJWPRHMM : TopologyByExample.WeightAtMostContinuum (spKFTMPMIIBBRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAX3JUTULIEPR Shared01.factUKNK7ELM27IC («conditional_rule.sum-weight-at-most-c» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem fact35MTWDIGP3DE : ¬(TopologicalSpace.MetrizableSpace (sp2I3ZOO3ZFU7I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDRUX7CJ6QQKO («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factEUAHAP4RMNWK : ¬(TopologicalSpace.MetrizableSpace (spKFTMPMIIBBRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact35MTWDIGP3DE («conditional_rule.sum-metrizable» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factAJLSS2QRGENN : TopologicalSpace.SeparableSpace (sp2I3ZOO3ZFU7I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factYAUB26GA7XYU («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factTEPCVD77H5OX : TopologicalSpace.SeparableSpace (spKFTMPMIIBBRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAJLSS2QRGENN Shared01.factTGINRJEPPBZW («conditional_rule.sum-separable» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factIG4PIOWRUP35 : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factK6ZP6FDQYJS2 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)))
private theorem fact7MCXCC6XGIRR : ∀ S : Set (Set (sp2I3ZOO3ZFU7I)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicWZFWVUAVDWQS _ _ _ factIG4PIOWRUP35 Shared01.fact3DVDV2XQHVI2 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factRKWHQSXF4YAU : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factZDGZINGKFVX6 factUGFSLWTW37TR (fun _ _ ↦ «conditional_rule.compact-admits-group-implies-ccc» (X := (Circle)))
private theorem factGQ7CV2UVSD4N : ∀ S : Set (Set (spKFTMPMIIBBRY)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact7MCXCC6XGIRR factRKWHQSXF4YAU («conditional_rule.sum-countable-chain-condition» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factR5HCCWBCYMDE : ¬(FirstCountableTopology (sp2I3ZOO3ZFU7I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJ5KKRQYMBUVX («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factUSZC6HEBM3UF : ¬(FirstCountableTopology (spKFTMPMIIBBRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factR5HCCWBCYMDE («conditional_rule.sum-first-countable» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem fact64UCQQ36HKRO : FrechetUrysohnSpace (sp2I3ZOO3ZFU7I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRVTVRTLUXKZB Shared01.factXZIP5LACEELL («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factA7247NBVPTEW : FrechetUrysohnSpace Circle :=
  propLogic2ONNXVYZFURY _ _ Shared01.factKYHRFZJUFH7A (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
private theorem factQIL2BR72XVVD : FrechetUrysohnSpace (spKFTMPMIIBBRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact64UCQQ36HKRO factA7247NBVPTEW («conditional_rule.sum-frechet-urysohn» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factSCGMLYCHXSZJ : SequentialSpace (sp2I3ZOO3ZFU7I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXCM3CNSFADM4 Shared01.fact47BWTCDC3JVG («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factS7RWDVD55POC : SequentialSpace (spKFTMPMIIBBRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSCGMLYCHXSZJ Shared01.factWTZG65JWWGJQ («conditional_rule.sum-sequential» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factSFYOWVEULPXB : TopologyByExample.CountablyTightSpace (sp2I3ZOO3ZFU7I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUUCO5DOJGJFC Shared01.factBSOQ5PSKCMYZ («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact66FXVWM3FWIN : TopologyByExample.CountablyTightSpace (spKFTMPMIIBBRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSFYOWVEULPXB Shared01.factBCSK4AP5S37X («conditional_rule.sum-countable-tightness» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factFADMWXQ3NE2X : TopologyByExample.RadialSpace (sp2I3ZOO3ZFU7I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGHDVPNCEIFKI Shared01.factOLRQNDBD7INU («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factICC7UWVIMQXP : TopologyByExample.RadialSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factA7247NBVPTEW (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Circle)))
private theorem factR35XBDZLEY4G : TopologyByExample.RadialSpace (spKFTMPMIIBBRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factFADMWXQ3NE2X factICC7UWVIMQXP («conditional_rule.sum-radial» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factGURFTIG7FK5O : SeqCompactSpace (sp2I3ZOO3ZFU7I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFMHGCWFU3HG5 Shared01.factGSQCQCQ2XSOH («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factC62SLAV4G4T4 : SeqCompactSpace (spKFTMPMIIBBRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factGURFTIG7FK5O Shared01.factYQ4BY4LAWPVG («conditional_rule.sum-sequentially-compact» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem fact2AGXUSIREM2J : TopologyByExample.HasNontrivialConvergentSequence (spKFTMPMIIBBRY) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared01.factP4RYFTBNYFES («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem fact2HQKJTLGQO2K : ¬(TopologyByExample.ContainsBetaNat (sp2I3ZOO3ZFU7I)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factEREFWQ6V76DC Shared01.factQONBBEDA3U7E («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact4AIOL22SDVZ7 : TopologyByExample.HereditarilyParacompactSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle)))
private theorem factMDYOI4WLEVRY : ¬(TopologyByExample.ContainsBetaNat Circle) :=
  propLogic2LID34P6SCUI _ _ fact4AIOL22SDVZ7 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (Circle)))
private theorem factPE5C7MMXN7LA : ¬(TopologyByExample.ContainsBetaNat (spKFTMPMIIBBRY)) :=
  propLogicJZ4QQWTL2QRT _ _ _ fact2HQKJTLGQO2K factMDYOI4WLEVRY («conditional_rule.sum-contains-beta-nat» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factVCMH3QCLFNMM : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factE7RGF7NR27WT (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem factMAHYXANRX2RM : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicFMFBO3QBI4TO _ _ factVCMH3QCLFNMM («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
private theorem factYOGJXCJHTBGC : ¬(PerfectlyNormalSpace (sp2I3ZOO3ZFU7I)) :=
  propLogicEORSNBC7IGRK _ _ _ factMAHYXANRX2RM («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factWBZPBVMKJ5TW : ¬(PerfectlyNormalSpace (spKFTMPMIIBBRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factYOGJXCJHTBGC («conditional_rule.sum-perfectly-normal» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factJCH27B7BU52L : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2I3ZOO3ZFU7I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDPQTADKK3JXN («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact7JT5KFZFXLC6 : ¬(TopologyByExample.HereditarilyParacompactSpace (spKFTMPMIIBBRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJCH27B7BU52L («conditional_rule.sum-hereditarily-paracompact» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factNJTIJ67S4TZ2 : ¬(CompletelyNormalSpace (sp2I3ZOO3ZFU7I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factREVVUPPF2BUM («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact6OTM27VR6YJA : ¬(CompletelyNormalSpace (spKFTMPMIIBBRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factNJTIJ67S4TZ2 («conditional_rule.sum-completely-normal» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factTIFHNWQ6S33I : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.rationalSequenceCompactification_not_hereditarilySeparable
private theorem factDGL3NAJGRHIZ : ¬(TopologyByExample.HereditarilySeparableSpace (sp2I3ZOO3ZFU7I)) :=
  propLogicEORSNBC7IGRK _ _ _ factTIFHNWQ6S33I («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact6GADLLENUEI2 : ¬(TopologyByExample.HereditarilySeparableSpace (spKFTMPMIIBBRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factDGL3NAJGRHIZ («conditional_rule.sum-hereditarily-separable» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factR2JWD4VV7GTP : ¬(TopologyByExample.ScatteredSpace (spKFTMPMIIBBRY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factS7TSYJ6LNJIU («conditional_rule.sum-scattered» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factCGKKF3YPWYGF : ¬(ZeroDimensionalSpace (spKFTMPMIIBBRY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem fact6FZ6GVAQZCLB : ¬(ExtremallyDisconnected (spKFTMPMIIBBRY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factPOWGB4AUKFSZ («conditional_rule.sum-extremally-disconnected» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factJULHZJ6FPLTQ : ¬(TopologyByExample.FSpace (spKFTMPMIIBBRY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBJWUOZIXA3HI («conditional_rule.sum-f-space» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factLBQILZEKNRI2 : CompactSpace (sp2I3ZOO3ZFU7I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD66FVHDWD7OV Shared01.factSSERX6OJ3MDK («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factVQOFQUBOUGYE : ¬(∃ o : LinearOrder (spKFTMPMIIBBRY), @OrderTopology (spKFTMPMIIBBRY) _ o.toPreorder) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ factLBQILZEKNRI2 Shared01.factZDGZINGKFVX6 Shared01.factHX7DJF3KQS3K («conditional_rule.sum-linearly-orderable-compact» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factWDCZ733LANAF : ¬(Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) :=
  propLogic5WFBFOOQH3TN _ _ Shared01.fact7GJCQ3HSD7BM (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
private theorem factMQYNUZ3FBYFK : ¬(Countable TopologyByExample.RationalSequence) :=
  propLogicBTI3WTX5LYSO _ _ factWDCZ733LANAF (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)))
private theorem factOWI63LXWWKID : ¬(Countable (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic65OWCPMFE6TS _ _ factMQYNUZ3FBYFK («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.RationalSequence)))
private theorem factPTT5UTJDJJKM : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared01.factFL7ND5NHGCOP factOWI63LXWWKID (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (OnePoint TopologyByExample.RationalSequence)))
private theorem factZHSBOCRYBH7I : ¬(TopologyByExample.DyadicSpace (sp2I3ZOO3ZFU7I)) :=
  propLogicEORSNBC7IGRK _ _ _ factPTT5UTJDJJKM («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factVDLBKHMGDITX : ¬(TopologyByExample.DyadicSpace (spKFTMPMIIBBRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZHSBOCRYBH7I («conditional_rule.sum-dyadic» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem fact5KMTB6LYSLA4 : ¬(TopologyByExample.EberleinCompactSpace (sp2I3ZOO3ZFU7I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVTY3UFGESGTH («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factFS72FF4DFAGY : ¬(TopologyByExample.EberleinCompactSpace (spKFTMPMIIBBRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5KMTB6LYSLA4 («conditional_rule.sum-eberlein-compact» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factCR4NMSYKTFVP : ¬(TopologyByExample.CorsonCompactSpace (sp2I3ZOO3ZFU7I)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factU4NFOSJJWL64 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factI4DHETJFJJZY : ¬(TopologyByExample.CorsonCompactSpace (spKFTMPMIIBBRY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCR4NMSYKTFVP («conditional_rule.sum-corson-compact» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h125 : Nonempty (ℕ → Bool) := inferInstance
  exact h125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQLCPF4TIFY7H : Nonempty (sp2I3ZOO3ZFU7I) := by
  have h126 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h126
  have h124 : Nonempty (sp2I3ZOO3ZFU7I) := inferInstance
  exact h124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h128 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h128
private theorem factHS3QU4R53W34 : ¬(PreconnectedSpace (spKFTMPMIIBBRY)) :=
  have _h127 : Nonempty (sp2I3ZOO3ZFU7I) := conditionQLCPF4TIFY7H
  have _h129 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factCQG5FHKCKYUC : CompactSpace (spKFTMPMIIBBRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factLBQILZEKNRI2 Shared01.factZDGZINGKFVX6 («conditional_rule.sum-compact» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factVXDRJ35GAJIZ : T2Space (sp2I3ZOO3ZFU7I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factE6LKLEVN3DST Shared01.factJFY2NLAP5A33 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact5CHUOPD3J3NJ : T2Space (spKFTMPMIIBBRY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factVXDRJ35GAJIZ Shared01.factWAWTMTDH57HF («conditional_rule.sum-t2» (X := (sp2I3ZOO3ZFU7I)) (Y := (Circle)))
private theorem factZONJ7ZBC63TU : ¬(Finite (spITFNBJNQMEHV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJETZUMMSPDJB («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factSVT2QFYYBZLJ : ¬(Countable (spITFNBJNQMEHV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2PKR7OFCGQRC («conditional_rule.sum-countable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factCHUVC6QWXP2P : Cardinal.mk TopologyByExample.LexicographicHilbertCube = Cardinal.continuum := TopologyByExample.LexicographicHilbertCube.cardinality_continuum
private theorem factJ5LTS4FTDAUV : Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factCHUVC6QWXP2P (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) (h1 := h1))
private theorem factFYYFI4VCJVJV : Cardinal.mk (spITFNBJNQMEHV) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact4OMJWGQB52JK factJ5LTS4FTDAUV («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factDEXQODCY6URB : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
private theorem factMOLQUBE5UBKC : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicHilbertCube :=
  propLogicIRMZMUXRMMDI _ _ _ factDEXQODCY6URB factJ5LTS4FTDAUV (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) (h2 := h2))
private theorem factYUHOBJQFJALG : TopologyByExample.WeightAtMostContinuum (spITFNBJNQMEHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factUKNK7ELM27IC factMOLQUBE5UBKC («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factVVCDCWKWPVPX : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.LexicographicHilbertCube) := TopologyByExample.CozeroMore.not_lex_cube
private theorem factC6IZFTUHX2NI : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicBTI3WTX5LYSO _ _ factVVCDCWKWPVPX (fun _ ↦ «conditional_rule.perfectly-normal-implies-cozero-complemented» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem factNQQZSMEKOVAH : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicHSOW4744KAQM _ _ factC6IZFTUHX2NI (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem factGEUDBTJS74FW : ¬(TopologicalSpace.MetrizableSpace (spITFNBJNQMEHV)) :=
  propLogicFV2LFWBCLOWO _ _ _ factNQQZSMEKOVAH («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact4AVPXQT57JXM : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
private theorem factEGJWAOG3EOX7 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicBTI3WTX5LYSO _ _ fact4AVPXQT57JXM (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem factLGJAZEKJEWWU : ¬(TopologicalSpace.SeparableSpace (spITFNBJNQMEHV)) :=
  propLogicFV2LFWBCLOWO _ _ _ factEGJWAOG3EOX7 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factLKBXQZ353S7K : ¬(∀ S : Set (Set (spITFNBJNQMEHV)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicFV2LFWBCLOWO _ _ _ fact4AVPXQT57JXM («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact2LYKYIQKHBMN : FirstCountableTopology (spITFNBJNQMEHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKYHRFZJUFH7A factDEXQODCY6URB («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factTDOZNCKNVIIR : FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factDEXQODCY6URB (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem factQNJ4RGPREE6A : FrechetUrysohnSpace (spITFNBJNQMEHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factA7247NBVPTEW factTDOZNCKNVIIR («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact5WABZ36MCNWO : SequentialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factTDOZNCKNVIIR (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem factJA6TT6UFV2P4 : SequentialSpace (spITFNBJNQMEHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factWTZG65JWWGJQ fact5WABZ36MCNWO («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factSK6FOAGTWMFJ : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicHilbertCube :=
  propLogicOVQ5B3QYRHE2 _ _ fact5WABZ36MCNWO (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem factEMHU26TE5H6E : TopologyByExample.CountablyTightSpace (spITFNBJNQMEHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBCSK4AP5S37X factSK6FOAGTWMFJ («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factTRD6ODZBWCHD : TopologyByExample.RadialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factTDOZNCKNVIIR (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem factRBZUY3VPOHF2 : TopologyByExample.RadialSpace (spITFNBJNQMEHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factICC7UWVIMQXP factTRD6ODZBWCHD («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factYT6LUBC27YBI : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube inferInstance o.toLinearOrder.toPartialOrder.toPreorder := by first | exact TopologyByExample.LexicographicHilbertCube.completeLinearOrder | exact ⟨inferInstance, inferInstance⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXYRPNDY5WFOY : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h183 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube inferInstance o.toLinearOrder.toPartialOrder.toPreorder) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h182 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogicOVQ5B3QYRHE2 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube inferInstance o.toLinearOrder.toPartialOrder.toPreorder) factYT6LUBC27YBI h183
    exact h182
private theorem fact5ISJUYTT6UXI : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factXYRPNDY5WFOY (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem factCL5HI7OJHQAU : SeqCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogicIRMZMUXRMMDI _ _ _ fact5WABZ36MCNWO fact5ISJUYTT6UXI (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact7V2M45CPAAB4 : SeqCompactSpace (spITFNBJNQMEHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYQ4BY4LAWPVG factCL5HI7OJHQAU («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact4PENQBO5YBRC : TopologyByExample.HasNontrivialConvergentSequence (spITFNBJNQMEHV) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factP4RYFTBNYFES («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factCHTXI6VVZSLH : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicHilbertCube) :=
  propLogicMWKKQGY7A2YT _ _ factJ5LTS4FTDAUV (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem factHA4T7YQMCRD6 : ¬(TopologyByExample.ContainsBetaNat (spITFNBJNQMEHV)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factMDYOI4WLEVRY factCHTXI6VVZSLH («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factIVXVDZ7PTBLH : ¬(PerfectlyNormalSpace (spITFNBJNQMEHV)) :=
  propLogicFV2LFWBCLOWO _ _ _ factC6IZFTUHX2NI («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2EPBS5JDQWRY : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h198 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube inferInstance o.toLinearOrder.toPartialOrder.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h197 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2ONNXVYZFURY (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube inferInstance o.toLinearOrder.toPartialOrder.toPreorder) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) factYT6LUBC27YBI h198
    exact h197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKPIPDPF55HVA : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h199 : (CompactSpace TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicHilbertCube := h1
      let : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube)
    have h196 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube := propLogicXGS5HABBK3YX (CompactSpace TopologyByExample.LexicographicHilbertCube) (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) factXYRPNDY5WFOY fact2EPBS5JDQWRY factDEXQODCY6URB h199
    exact h196
private theorem factWXP3K4GUSXMN : TopologyByExample.HereditarilyParacompactSpace (spITFNBJNQMEHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact4AIOL22SDVZ7 factKPIPDPF55HVA («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factSBD3ZWPS66YB : CompletelyNormalSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.fact3PQXF2TLSPZ4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2WNSLXBSQNAO : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h205 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h204 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact2EPBS5JDQWRY h205
    exact h204
private theorem factH2XJNO6KN5JR : CompletelyNormalSpace (spITFNBJNQMEHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSBD3ZWPS66YB fact2WNSLXBSQNAO («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factRKZNNBDUYGHC : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicHSOW4744KAQM _ _ factEGJWAOG3EOX7 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact5SUHHZZQ3L4T : ¬(TopologyByExample.HereditarilySeparableSpace (spITFNBJNQMEHV)) :=
  propLogicFV2LFWBCLOWO _ _ _ factRKZNNBDUYGHC («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factLNXWJNGZ2ZXR : ¬(TopologyByExample.ScatteredSpace (spITFNBJNQMEHV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factS7TSYJ6LNJIU («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factAI2PVCB5JHF7 : ¬(ZeroDimensionalSpace (spITFNBJNQMEHV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factWB5DMN26FSU7 : ¬(ExtremallyDisconnected (spITFNBJNQMEHV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPOWGB4AUKFSZ («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factXBPNALXCRWUH : ¬(TopologyByExample.FSpace (spITFNBJNQMEHV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBJWUOZIXA3HI («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factYNS5YACJV64Q : ¬(∃ o : LinearOrder (spITFNBJNQMEHV), @OrderTopology (spITFNBJNQMEHV) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factZDGZINGKFVX6 factXYRPNDY5WFOY Shared01.factHX7DJF3KQS3K («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factNNQBW2XQPDDD : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicBTI3WTX5LYSO _ _ fact4AVPXQT57JXM (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem factKNLOJW43QLOZ : ¬(TopologyByExample.DyadicSpace (spITFNBJNQMEHV)) :=
  propLogicFV2LFWBCLOWO _ _ _ factNNQBW2XQPDDD («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factUHX2PDFZFWTB : ¬(TopologyByExample.ProximalSpace TopologyByExample.LexicographicHilbertCube) := TopologyByExample.ProximalSpace.not_lex_cube
private theorem factBD2OREPMIQT3 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicHSOW4744KAQM _ _ factUHX2PDFZFWTB (fun _ ↦ «conditional_rule.corson-compact-implies-proximal» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem factGKMKJ2PLLYEA : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicBTI3WTX5LYSO _ _ factBD2OREPMIQT3 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem factJBUDYP367XNN : ¬(TopologyByExample.EberleinCompactSpace (spITFNBJNQMEHV)) :=
  propLogicFV2LFWBCLOWO _ _ _ factGKMKJ2PLLYEA («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact3IC4L26GULFZ : ¬(TopologyByExample.CorsonCompactSpace (spITFNBJNQMEHV)) :=
  propLogicFV2LFWBCLOWO _ _ _ factBD2OREPMIQT3 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6GFRFZSDTNOW : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h235 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h235
private theorem factO56UDIUYXNTS : ¬(PreconnectedSpace (spITFNBJNQMEHV)) :=
  have _h234 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h236 : Nonempty TopologyByExample.LexicographicHilbertCube := condition6GFRFZSDTNOW
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact7YJ5MHLBWJ3M : CompactSpace (spITFNBJNQMEHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZDGZINGKFVX6 factXYRPNDY5WFOY («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFBN332JJNC6N : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h242 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h241 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact2EPBS5JDQWRY h242
    exact h241
private theorem factBTEC4LYHWQMI : T2Space (spITFNBJNQMEHV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factWAWTMTDH57HF factFBN332JJNC6N («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem factANUGH4YRP4GS : ¬(Finite (sp2I3ZOO3ZFU7I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factHGOMKFFQTQYI : ¬(Countable (sp2I3ZOO3ZFU7I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact7S4PTWRHDN7Q : TopologyByExample.HasNontrivialConvergentSequence (sp2I3ZOO3ZFU7I) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factKU64ZBW75ULO : ¬(TopologyByExample.ScatteredSpace (sp2I3ZOO3ZFU7I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factHILWXFOIWREX : ZeroDimensionalSpace (sp2I3ZOO3ZFU7I) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGEQMZFXENIYF Shared01.fact24P3CFB27KDY («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factBUI54BJUU4IA : ¬(ExtremallyDisconnected (sp2I3ZOO3ZFU7I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factKJV3EEKN3MWN : ¬(TopologyByExample.FSpace (sp2I3ZOO3ZFU7I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factVD7U5JTFBTHC : ¬(∃ o : LinearOrder (sp2I3ZOO3ZFU7I), @OrderTopology (sp2I3ZOO3ZFU7I) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factSSERX6OJ3MDK Shared01.factBO27ON2A4VRX («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMHQDCFJ3W3J4 : Nonempty (OnePoint TopologyByExample.RationalSequence) := by
  have h262 : Nonempty (OnePoint TopologyByExample.RationalSequence) := inferInstance
  exact h262
private theorem fact3IQC6Y5TVTN6 : ¬(PreconnectedSpace (sp2I3ZOO3ZFU7I)) :=
  have _h261 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h263 : Nonempty (OnePoint TopologyByExample.RationalSequence) := conditionMHQDCFJ3W3J4
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factNC2LKYIRWTRW : ¬(Finite (spZTXKXE2J3P4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factW5TVWNCEA77D : ¬(Countable (spZTXKXE2J3P4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factXJA4Y53SDDC6 : ¬(Cardinal.mk (spZTXKXE2J3P4X) ≤ Cardinal.continuum) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTPUQI67NQBAT («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact4SVDPMZAGSBC : ¬(TopologyByExample.WeightAtMostContinuum (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQSMPPXGHTVZ5 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factMFVFMSP45XPL : ¬(TopologicalSpace.MetrizableSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact4KNO5KNGZKKL («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factICVRGGH6DTHL : ¬(TopologicalSpace.SeparableSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNT2VC4KLYSOY («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factHYMA3KBBMKXO : ¬(∀ S : Set (Set (spZTXKXE2J3P4X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCEQFIM6KGYUS («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factBZRIWLGT2C5G : ¬(FirstCountableTopology (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factX6PZP6577HQY («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact5QRNG3MICDOD : ¬(FrechetUrysohnSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCCA4BZFMNZVK («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factK7JQKTQ4B66K : ¬(SequentialSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCNCB7GYTHDXT («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact2XUCSYUB4TZ2 : ¬(TopologyByExample.CountablyTightSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIQ65T7ZHIGQO («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factYAGD2ERL3SZM : ¬(TopologyByExample.RadialSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQWF4JM6IN6RB («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact4RXTPOOJQRA5 : ¬(SeqCompactSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWZEFGIL5NVIF («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factUNQ5IVCIYOOZ : TopologyByExample.HasNontrivialConvergentSequence (spZTXKXE2J3P4X) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factMPCTPHDXBDCU : TopologyByExample.ContainsBetaNat (spZTXKXE2J3P4X) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factFSZBSLS5HKXI («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact2Q2DZTRQLOSY : ¬(PerfectlyNormalSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factU4H6MKFACPT7 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factSVPLGF6WL2RI : ¬(TopologyByExample.HereditarilyParacompactSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact47ETQVO2S2LM («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factR6ZUR4SEVPUW : ¬(CompletelyNormalSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2Y3CJHG7YLDK («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factIU7B7ZGD5QDP : ¬(TopologyByExample.HereditarilySeparableSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMQWKZXCZRCNU («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factDG7QK2IHRP6E : ¬(TopologyByExample.ScatteredSpace (spZTXKXE2J3P4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factL6DS2BJLQH7F : ZeroDimensionalSpace (spZTXKXE2J3P4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGEQMZFXENIYF Shared01.factFJYS3V52QELA («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factHPFT3ATBXPZ7 : ¬(ExtremallyDisconnected (spZTXKXE2J3P4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factDFPDGTRYV52M : ¬(TopologyByExample.FSpace (spZTXKXE2J3P4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factCQZ2LCELXGFP : ¬(∃ o : LinearOrder (spZTXKXE2J3P4X), @OrderTopology (spZTXKXE2J3P4X) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factZBKXOEQZICEU Shared01.factGJWB7Q5BADCO («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factI4FBKGHOMMHW : ¬(TopologyByExample.DyadicSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5VOQ62F4YPLH («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factPQ45VW5XWK3Q : ¬(TopologyByExample.EberleinCompactSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKWIMZU7TZR5G («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factODFUFB3HZV3A : ¬(TopologyByExample.CorsonCompactSpace (spZTXKXE2J3P4X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factI7EFDSN2Z2WP («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionK6HWTFL7FJ3L : Nonempty TopologyByExample.StoneCechUncountable.Space := by
  have h321 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  exact h321
private theorem fact46MUHG6PXO6G : ¬(PreconnectedSpace (spZTXKXE2J3P4X)) :=
  have _h320 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h322 : Nonempty TopologyByExample.StoneCechUncountable.Space := conditionK6HWTFL7FJ3L
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factI3HG6XK4NDUP : CompactSpace (spZTXKXE2J3P4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD66FVHDWD7OV Shared01.factZBKXOEQZICEU («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factIDXZDPK4KFHD : T2Space (spZTXKXE2J3P4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factE6LKLEVN3DST Shared01.factESDLUMQW6EXJ («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factR2F5F4ICVQSM : ¬(Finite (spQB6EZNKLJFOQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact3NT2ZI4RDOGI : ¬(Countable (spQB6EZNKLJFOQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factASBQDB3OCGSW : ¬(Cardinal.mk (spQB6EZNKLJFOQ) ≤ Cardinal.continuum) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNEEIDRK6JTZ5 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factTIIS7N6NCKQL : TopologyByExample.WeightAtMostContinuum (spQB6EZNKLJFOQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4QQPIY6UIRTA Shared01.factY5QPUHW3FPHS («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factYHXJUFK3Z4DJ : ¬(TopologicalSpace.MetrizableSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJE5PNBF2CGDG («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact4WY6WM4YYLZF : ¬(TopologicalSpace.SeparableSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWRY7X774W73U («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factWBOT3HYDPAN7 : ¬(∀ S : Set (Set (spQB6EZNKLJFOQ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZLAKA3WRIOOA («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factQEGTYVW4GNMR : ¬(FirstCountableTopology (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factI6ZDLDJRLTOP («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact2Q7RZ26J5UKL : ¬(FrechetUrysohnSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCUHUVP2JVB72 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factY2HLHA2TJCZO : ¬(SequentialSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLQKDN5QCC7VF («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factHG2P5YXOB4X2 : ¬(TopologyByExample.CountablyTightSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3KCZQ3TIGQJ5 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factWDIDLOJPTW5B : ¬(TopologyByExample.RadialSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZNAFD7IJFPEZ («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factDYUCNS4CQDRK : ¬(SeqCompactSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5NBAPGMBOVZT («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factVHHWCZ2PRCKD : TopologyByExample.HasNontrivialConvergentSequence (spQB6EZNKLJFOQ) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact5VP2ZSM334FC : TopologyByExample.ContainsBetaNat (spQB6EZNKLJFOQ) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.fact5JUQDDUW7JQI («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factAPP4YRSSARPT : ¬(PerfectlyNormalSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXDZXKELHYUXS («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factBVPR23QV7S4S : ¬(TopologyByExample.HereditarilyParacompactSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIH5FC42KACV7 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factIZSSBSAFUM52 : ¬(CompletelyNormalSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIYC6CCBFHYWP («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factELDSRHYS2TFQ : ¬(TopologyByExample.HereditarilySeparableSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factM3DZ4VUKNFQU («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factPJ4K75WEF5JU : ¬(TopologyByExample.ScatteredSpace (spQB6EZNKLJFOQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factSDNDJL4EF4QF : ZeroDimensionalSpace (spQB6EZNKLJFOQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGEQMZFXENIYF Shared01.factGVXWMFT5DXRW («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factRHPQK7VYMS3M : ¬(ExtremallyDisconnected (spQB6EZNKLJFOQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factMBFIUMR5CY6Z : ¬(TopologyByExample.FSpace (spQB6EZNKLJFOQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factS2HWJKYE232Z : ¬(∃ o : LinearOrder (spQB6EZNKLJFOQ), @OrderTopology (spQB6EZNKLJFOQ) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factWHTSTPQ6AL3B Shared01.fact4H3SGKEVUZP6 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factUGWEUSNKEIGD : ¬(TopologyByExample.DyadicSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factI4OTRX477V4I («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factIWKMZCWNP5XJ : ¬(TopologyByExample.EberleinCompactSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZXG7HEQBMWXX («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factVXXF5SLSLNMT : ¬(TopologyByExample.CorsonCompactSpace (spQB6EZNKLJFOQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5NQK2Y6GMVFM («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionB63TZD3M3RVH : Nonempty TopologyByExample.StoneCechRemainder := by
  have h384 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  exact h384
private theorem factZHR6ZIEETIXD : ¬(PreconnectedSpace (spQB6EZNKLJFOQ)) :=
  have _h383 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h385 : Nonempty TopologyByExample.StoneCechRemainder := conditionB63TZD3M3RVH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factJVTPN7IQZHAA : CompactSpace (spQB6EZNKLJFOQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD66FVHDWD7OV Shared01.factWHTSTPQ6AL3B («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factDOIS26UARJMH : T2Space (spQB6EZNKLJFOQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factE6LKLEVN3DST Shared01.factE7TZOPU76QGH («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem factQXOW55K5ATWF : ¬(Finite (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factYWONGS2XB46K («conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact4AOOGIH6DTK7 : ¬(Countable (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factOPYQ2XGUG6CU («conditional_rule.sum-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factZV45AGJ3LLTJ : ¬(Cardinal.mk (spQZJI4N42QKDI) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factLDUFAPAM3I5C («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factMXMIUUQFFMJB : ¬(TopologyByExample.WeightAtMostContinuum (spQZJI4N42QKDI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQSMPPXGHTVZ5 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact42TYI2WJ2ARG : ¬(TopologicalSpace.MetrizableSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIGFKL4OGMKC7 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factDRXDRKDKMATC : ¬(TopologicalSpace.SeparableSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIYOHYGBCZFT5 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factBARONQ4H4H57 : ¬(∀ S : Set (Set (spQZJI4N42QKDI)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2WZK6DDREPIE («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact2SSGSO5X427F : ¬(FirstCountableTopology (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factWN2IHFMOCTEK («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factV2G6YEAJIWR2 : ¬(FrechetUrysohnSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRYLNODNVMK5S («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factAGMSFTFLL3FT : ¬(SequentialSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3CZKVQJ7OKOS («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact37KKUYJW2RMP : ¬(TopologyByExample.CountablyTightSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFUQF6AI3A2ZV («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factAWKUANWJ32PS : ¬(TopologyByExample.RadialSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2I3JZDNPGHU3 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factCCQ7XKSCP5GI : ¬(SeqCompactSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factT3APC5R6AON6 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factLVMBDKPIT4DJ : ¬(TopologyByExample.HasNontrivialConvergentSequence (spQZJI4N42QKDI)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factIJ2FEDPIVLHX Shared01.factO3LMVCJVE75P («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factYX6EYTTM4RIH : TopologyByExample.ContainsBetaNat (spQZJI4N42QKDI) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factQM7LJYLPAXTZ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factAFL3OIIFQABD : ¬(PerfectlyNormalSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUO7JYCBHTNE3 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact6QUYOSC432ND : ¬(TopologyByExample.HereditarilyParacompactSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTHN6RTHGBCSD («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factDPR4EM3VZALK : ¬(CompletelyNormalSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factV3XHENGWA7VN («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact2H44WYVF7G7D : ¬(TopologyByExample.HereditarilySeparableSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factINYKB3ILBRZE («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact3K4XNNCPQBEM : ¬(TopologyByExample.ScatteredSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHPQOSYN2RFFD («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact555WPH74INUS : ¬(ZeroDimensionalSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factK7I6FMAOFC6K («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factGUT5M5SFYDID : ¬(ExtremallyDisconnected (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAR45UHK7ASQW («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factJ3GGRNWLX3HV : TopologyByExample.FSpace (spQZJI4N42QKDI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factFK2J7KDB7GYP Shared01.factJBE5FVYTVOBR («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factLX7XIDB4F3GP : ¬(∃ o : LinearOrder (spQZJI4N42QKDI), @OrderTopology (spQZJI4N42QKDI) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factYF3QPFF3ZK36 Shared01.factZBKXOEQZICEU Shared01.fact4UPFUTRIQ7EK («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factLGKFGYZ7JEQX : ¬(TopologyByExample.DyadicSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factXXXMNXU2HVAV («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factWU5BWNIGOWMW : ¬(TopologyByExample.EberleinCompactSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDJVDXO3VBQBF («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factDUIAQ7ZPVWKW : ¬(TopologyByExample.CorsonCompactSpace (spQZJI4N42QKDI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPD7DTRLL22QM («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3PDT2RZWJ7W4 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := by
  have h446 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.nonempty_space
  exact h446
private theorem fact6LDURDTW5UZB : ¬(PreconnectedSpace (spQZJI4N42QKDI)) :=
  have _h447 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := condition3PDT2RZWJ7W4
  have _h448 : Nonempty TopologyByExample.StoneCechUncountable.Space := conditionK6HWTFL7FJ3L
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factUOFGUE6HWAOA : CompactSpace (spQZJI4N42QKDI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYF3QPFF3ZK36 Shared01.factZBKXOEQZICEU («conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact5J4AU6TWLP5E : T2Space (spQZJI4N42QKDI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBST56MIXOPDZ Shared01.factESDLUMQW6EXJ («conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factV6IEHT62JWLI : ¬(Finite (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSQ7BYM5GABHT («conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factNRCA3TZU5UHC : ¬(Countable (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factYD5XS5FNIGSB («conditional_rule.sum-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factBJPMKPTHJQLX : ¬(Cardinal.mk (spKYXWLKGX2LOU) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNEEIDRK6JTZ5 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factKIAXQDDQD4VJ : ¬(TopologyByExample.WeightAtMostContinuum (spKYXWLKGX2LOU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQSMPPXGHTVZ5 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact4H4IWBLNBZTL : ¬(TopologicalSpace.MetrizableSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJE5PNBF2CGDG («conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factGZQOLYND5JRB : ¬(TopologicalSpace.SeparableSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factWRY7X774W73U («conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factEURYMWRGOD7B : ¬(∀ S : Set (Set (spKYXWLKGX2LOU)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZLAKA3WRIOOA («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact3FATZEGCPXO2 : ¬(FirstCountableTopology (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factI6ZDLDJRLTOP («conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factPGOIK57LAH7X : ¬(FrechetUrysohnSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCUHUVP2JVB72 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact3NSW2FWIWPXO : ¬(SequentialSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factLQKDN5QCC7VF («conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact5VDYJYPZHKRT : ¬(TopologyByExample.CountablyTightSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3KCZQ3TIGQJ5 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact7UULJYJDGHEB : ¬(TopologyByExample.RadialSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZNAFD7IJFPEZ («conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factGJW3KKCQID56 : ¬(SeqCompactSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5NBAPGMBOVZT («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factI5EMKVUXXUIK : ¬(TopologyByExample.HasNontrivialConvergentSequence (spKYXWLKGX2LOU)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factSPAVVV7HNBWW Shared01.factO3LMVCJVE75P («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factGC3ZD5WP6UAM : TopologyByExample.ContainsBetaNat (spKYXWLKGX2LOU) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.fact5JUQDDUW7JQI («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factLIWRUAJJHO6F : ¬(PerfectlyNormalSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factXDZXKELHYUXS («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact4SZ5732NT556 : ¬(TopologyByExample.HereditarilyParacompactSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIH5FC42KACV7 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factRPI3B3OPFMAH : ¬(CompletelyNormalSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIYC6CCBFHYWP («conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factW7X4NE3DCXDJ : ¬(TopologyByExample.HereditarilySeparableSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factM3DZ4VUKNFQU («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factP6YSR5P7NDIH : ¬(TopologyByExample.ScatteredSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact4PBJJBY7DJ6M («conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factI4YZCMM2UBAU : ZeroDimensionalSpace (spKYXWLKGX2LOU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGVXWMFT5DXRW Shared01.factFJYS3V52QELA («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact6QLELLPX46RH : ¬(ExtremallyDisconnected (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRLRITYPCVDB4 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factGNFAP4Y2ZUXP : TopologyByExample.FSpace (spKYXWLKGX2LOU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQ77VRNGZ6ED6 Shared01.factJBE5FVYTVOBR («conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factG67IC352KJAR : ¬(∃ o : LinearOrder (spKYXWLKGX2LOU), @OrderTopology (spKYXWLKGX2LOU) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factWHTSTPQ6AL3B Shared01.factZBKXOEQZICEU Shared01.fact4H3SGKEVUZP6 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factJEK74D27M262 : ¬(TopologyByExample.DyadicSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factI4OTRX477V4I («conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factWOQ4INS7RBGW : ¬(TopologyByExample.EberleinCompactSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZXG7HEQBMWXX («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factG73QCM66MMSZ : ¬(TopologyByExample.CorsonCompactSpace (spKYXWLKGX2LOU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5NQK2Y6GMVFM («conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact4M6MX7WQZMMN : ¬(PreconnectedSpace (spKYXWLKGX2LOU)) :=
  have _h509 : Nonempty TopologyByExample.StoneCechRemainder := conditionB63TZD3M3RVH
  have _h510 : Nonempty TopologyByExample.StoneCechUncountable.Space := conditionK6HWTFL7FJ3L
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factUTFJV6QCJWO6 : CompactSpace (spKYXWLKGX2LOU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factWHTSTPQ6AL3B Shared01.factZBKXOEQZICEU («conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact62IAX6QWKZP4 : T2Space (spKYXWLKGX2LOU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factE7TZOPU76QGH Shared01.factESDLUMQW6EXJ («conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factLMVLRCLUGYLZ : ¬(Finite (spZY2KLKFCV2V6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJETZUMMSPDJB («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factBIT3A4PVRP2W : ¬(Countable (spZY2KLKFCV2V6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2PKR7OFCGQRC («conditional_rule.sum-countable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factWQ27UAFU72RE : Cardinal.mk (spZY2KLKFCV2V6) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact4OMJWGQB52JK Shared01.fact3OGWXK7UZYFB («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factK5UOCWJSA2GJ : TopologyByExample.WeightAtMostContinuum (spZY2KLKFCV2V6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factUKNK7ELM27IC Shared01.factP5JNZK6PNGCC («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factRFOHQ6R2A3QY : ¬(TopologicalSpace.MetrizableSpace (spZY2KLKFCV2V6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKWRMVFIHS4TL («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factLRQ7IJID5OA4 : ¬(TopologicalSpace.SeparableSpace (spZY2KLKFCV2V6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact44KEY54SEEUM («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factHOBF5CNSJMXA : ¬(∀ S : Set (Set (spZY2KLKFCV2V6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRKK3KT7ZCLPV («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact4PWZLPEL63HI : ¬(FirstCountableTopology (spZY2KLKFCV2V6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factSKH4VOVNCPJ6 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factRZHLDNUUH75A : FrechetUrysohnSpace (spZY2KLKFCV2V6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factA7247NBVPTEW Shared01.factNVVAFW3PQ733 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factXW5FGVY2P7WL : SequentialSpace (spZY2KLKFCV2V6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factWTZG65JWWGJQ Shared01.factUWJXSEPDCOPW («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factL5O6DNSPDQD2 : TopologyByExample.CountablyTightSpace (spZY2KLKFCV2V6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBCSK4AP5S37X Shared01.factZNO5RORIWHNK («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factKIZV34UDUNUL : TopologyByExample.RadialSpace (spZY2KLKFCV2V6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factICC7UWVIMQXP Shared01.factAZNUW7NH3TQC («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factMVTD2CJ2SC3J : SeqCompactSpace (spZY2KLKFCV2V6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYQ4BY4LAWPVG Shared01.factIDTJYUKK6EFA («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factSUUUTGE3AVKF : TopologyByExample.HasNontrivialConvergentSequence (spZY2KLKFCV2V6) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factP4RYFTBNYFES («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factE5TFEOYMX5FH : ¬(TopologyByExample.ContainsBetaNat (spZY2KLKFCV2V6)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factMDYOI4WLEVRY Shared01.factKW5IQ5Y355AG («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factJV62OIPERS5M : ¬(PerfectlyNormalSpace (spZY2KLKFCV2V6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBYQNVQCHXNCG («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factQC2TVKGW5CMC : TopologyByExample.HereditarilyParacompactSpace (spZY2KLKFCV2V6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact4AIOL22SDVZ7 Shared01.factPNE3XBZZVBLZ («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factXUSIEJW6P4WH : CompletelyNormalSpace (spZY2KLKFCV2V6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSBD3ZWPS66YB Shared01.factRTBRELEV4TKA («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factHXNCFFGBSIYO : ¬(TopologyByExample.HereditarilySeparableSpace (spZY2KLKFCV2V6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factNO3ORHT66NGP («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factKIDNGBZHFU2Q : ¬(TopologyByExample.ScatteredSpace (spZY2KLKFCV2V6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factS7TSYJ6LNJIU («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factUMI6PJDLVCBP : ¬(ZeroDimensionalSpace (spZY2KLKFCV2V6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factWCHUT7YB7F7K : ¬(ExtremallyDisconnected (spZY2KLKFCV2V6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPOWGB4AUKFSZ («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factOWZKCORZEO6P : ¬(TopologyByExample.FSpace (spZY2KLKFCV2V6)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBJWUOZIXA3HI («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factZPCJDHXULKCI : ¬(∃ o : LinearOrder (spZY2KLKFCV2V6), @OrderTopology (spZY2KLKFCV2V6) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factZDGZINGKFVX6 Shared01.factEWQRZQBN7PUB Shared01.factHX7DJF3KQS3K («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factVWG7HOEH4DYD : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactUncountableStar) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factRKK3KT7ZCLPV (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactUncountableStar)))
private theorem factRQFP2KAQWTUB : ¬(TopologyByExample.DyadicSpace (spZY2KLKFCV2V6)) :=
  propLogicFV2LFWBCLOWO _ _ _ factVWG7HOEH4DYD («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factMQKSGUXKBPDM : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_eberleinCompact
private theorem factIBACKAWRKCJB : TopologyByExample.EberleinCompactSpace (spZY2KLKFCV2V6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact5IR7TU5H3NMR factMQKSGUXKBPDM («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factZYZZCWLPRKM3 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogicOVQ5B3QYRHE2 _ _ factMQKSGUXKBPDM (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactUncountableStar)))
private theorem factXEKIZ53ZRXST : TopologyByExample.CorsonCompactSpace (spZY2KLKFCV2V6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDGVY4QSE4H6D factZYZZCWLPRKM3 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSXLEK2SZJZBE : Nonempty TopologyByExample.CompactUncountableStar := by
  have h576 : Nonempty TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.nonempty
  exact h576
private theorem factCLG5534INMCU : ¬(PreconnectedSpace (spZY2KLKFCV2V6)) :=
  have _h575 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h577 : Nonempty TopologyByExample.CompactUncountableStar := conditionSXLEK2SZJZBE
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact4JCKITV7WZYU : CompactSpace (spZY2KLKFCV2V6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZDGZINGKFVX6 Shared01.factEWQRZQBN7PUB («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem fact7R72A57FW35K : T2Space (spZY2KLKFCV2V6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factWAWTMTDH57HF Shared01.factJ7GO4QUMDJW6 («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.CompactUncountableStar)))
private theorem factLYCSCNDHXCKW : ¬(SecondCountableTopology (sp6HQZGS5DFENN)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.fact5HMKTJCJEYAI («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factFU4HKCXE2EQL : ¬(Finite (sp6HQZGS5DFENN)) :=
  propLogicHSOW4744KAQM _ _ factLYCSCNDHXCKW (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp6HQZGS5DFENN)))
private theorem factGBHB6UUT7PVH : ¬(TopologicalSpace.SeparableSpace (sp6HQZGS5DFENN)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factNT2VC4KLYSOY («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factE3ZJNN6AL3QO : ¬(Countable (sp6HQZGS5DFENN)) :=
  propLogicHSOW4744KAQM _ _ factGBHB6UUT7PVH (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6HQZGS5DFENN)))
private theorem factMFSJHHGWZFDE : ¬(Cardinal.mk (sp6HQZGS5DFENN) ≤ Cardinal.continuum) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factTPUQI67NQBAT («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factZFIE2DHC2XFI : ¬(TopologyByExample.WeightAtMostContinuum (sp6HQZGS5DFENN)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factQSMPPXGHTVZ5 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factFOVQLWZJMM2A : ¬(TopologicalSpace.MetrizableSpace (sp6HQZGS5DFENN)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.fact4KNO5KNGZKKL («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factM3YRTCEA3KST : ¬(∀ S : Set (Set (sp6HQZGS5DFENN)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factCEQFIM6KGYUS («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factCVEQWRX6VRXG : ¬(FirstCountableTopology (sp6HQZGS5DFENN)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factX6PZP6577HQY («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factIBFUBFAZNMQF : ¬(FrechetUrysohnSpace (sp6HQZGS5DFENN)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factCCA4BZFMNZVK («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact5ERKVNIYLHEL : ¬(SequentialSpace (sp6HQZGS5DFENN)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factCNCB7GYTHDXT («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factFOQAU3OWWHRR : ¬(TopologyByExample.CountablyTightSpace (sp6HQZGS5DFENN)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factIQ65T7ZHIGQO («conditional_rule.uniform-cone-countable-tightness-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factADZB7X55JMR5 : ¬(TopologyByExample.RadialSpace (sp6HQZGS5DFENN)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factIQ65T7ZHIGQO («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factAQJFUG62KIYC : ¬(SeqCompactSpace (sp6HQZGS5DFENN)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factWZEFGIL5NVIF («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factYC4LOKRJZ6ZK : TopologyByExample.HasNontrivialConvergentSequence (sp6HQZGS5DFENN) :=
  have _h612 : Nonempty TopologyByExample.StoneCechUncountable.Space := conditionK6HWTFL7FJ3L
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact7EJYSVVAOSUA : TopologyByExample.ContainsBetaNat (sp6HQZGS5DFENN) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factFSZBSLS5HKXI («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factWMMYGZXZPSUP : ¬(PerfectlyNormalSpace (sp6HQZGS5DFENN)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factU4H6MKFACPT7 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factOP7TNKLTAPM6 : T2Space (sp6HQZGS5DFENN) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factESDLUMQW6EXJ (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factB7WAL6R2GTUK : ¬(CompletelyNormalSpace (sp6HQZGS5DFENN)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.fact2Y3CJHG7YLDK («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factOFUSEE4VXMZN : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6HQZGS5DFENN)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factOP7TNKLTAPM6 factB7WAL6R2GTUK (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp6HQZGS5DFENN)))
private theorem factGFSWSHMZB3NS : ¬(TopologyByExample.HereditarilySeparableSpace (sp6HQZGS5DFENN)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factMQWKZXCZRCNU («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factFSA5Y56APAZV : ¬(TopologyByExample.ScatteredSpace (sp6HQZGS5DFENN)) :=
  have _h627 : Nonempty TopologyByExample.StoneCechUncountable.Space := conditionK6HWTFL7FJ3L
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factRGCYKMASX6MK : ¬(ZeroDimensionalSpace (sp6HQZGS5DFENN)) :=
  have _h630 : Nonempty TopologyByExample.StoneCechUncountable.Space := conditionK6HWTFL7FJ3L
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factOA6TAYJFW5KE : ¬(TopologyByExample.FSpace (sp6HQZGS5DFENN)) :=
  have _h634 : Nonempty TopologyByExample.StoneCechUncountable.Space := conditionK6HWTFL7FJ3L
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factOASYLOPAQ4C4 : ¬(ExtremallyDisconnected (sp6HQZGS5DFENN)) :=
  propLogicHSOW4744KAQM _ _ factOA6TAYJFW5KE (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp6HQZGS5DFENN)))
private theorem factHX5JRCQU374T : ¬(∃ o : LinearOrder (sp6HQZGS5DFENN), @OrderTopology (sp6HQZGS5DFENN) _ o.toPreorder) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factACWH7BKGJE2X («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact7DEFTOKJ2MON : ¬(TopologyByExample.DyadicSpace (sp6HQZGS5DFENN)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.fact5VOQ62F4YPLH («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factXS3T3MJREY25 : ¬(TopologyByExample.EberleinCompactSpace (sp6HQZGS5DFENN)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factKWIMZU7TZR5G («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact26DQNWZYEJCZ : ¬(TopologyByExample.CorsonCompactSpace (sp6HQZGS5DFENN)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factI7EFDSN2Z2WP («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factF35ABUVMOANY : TopologyByExample.PathPreconnectedSpace (sp6HQZGS5DFENN) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factGUJIQ3VMBSTR : PreconnectedSpace (sp6HQZGS5DFENN) :=
  propLogicOVQ5B3QYRHE2 _ _ factF35ABUVMOANY (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6HQZGS5DFENN)))
private theorem fact6HOSVUI3LJRF : CompactSpace (sp6HQZGS5DFENN) :=
  have _h650 : Nonempty TopologyByExample.StoneCechUncountable.Space := conditionK6HWTFL7FJ3L
  propLogic2ONNXVYZFURY _ _ Shared01.factZBKXOEQZICEU (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem factPXFNOM7NVB4P : ¬(ExtremallyDisconnected TopologyByExample.CompactUncountableStar) :=
  propLogicPO62FX7M2V75 _ _ _ Shared01.factJ7GO4QUMDJW6 Shared01.factGBGUTNRFRY4Y (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.CompactUncountableStar)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAHPAGILWSDZF : ¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) := by
  have h655 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.CompactUncountableStar) → (∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) → (FirstCountableTopology TopologyByExample.CompactUncountableStar) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactUncountableStar
    intro h1 h2
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.CompactUncountableStar := h1
    first
    | exact («conditional_rule.locally-arc-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.CompactUncountableStar)
    | exact («conditional_rule.locally-arc-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactUncountableStar)
  have h654 : ¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) := propLogic7P4VMALEVM6E (FirstCountableTopology TopologyByExample.CompactUncountableStar) (∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder) (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.CompactUncountableStar) Shared01.factVGW2BT3SVZPI Shared01.factSKH4VOVNCPJ6 h655
  exact h654
private theorem factTSC4N3S2LMXY : TopologyByExample.InjectivelyPathConnectedSpace Circle := TopologyByExample.injectivelyPathConnectedSpace_circle
private theorem fact4KY3B2TUSJY7 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factTSC4N3S2LMXY (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
private theorem fact7IOEVKABKI3D : PreconnectedSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ fact4KY3B2TUSJY7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
-- 0011011011111100000000000000: sum(sum(cantor-set, rational-sequence-compactification), circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(Finite (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(Countable (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (Cardinal.mk (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (TopologicalSpace.SeparableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (∀ S : Set (Set (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (FrechetUrysohnSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (SequentialSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.CountablyTightSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.RadialSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (SeqCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(PerfectlyNormalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(CompletelyNormalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(ExtremallyDisconnected (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)), @OrderTopology (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) := ⟨factPNYLIX4VUCOR, factNBUVLUSF2J45, fact5GWDUYKLL4AK, factBC6VZJWPRHMM, factEUAHAP4RMNWK, factTEPCVD77H5OX, factGQ7CV2UVSD4N, factUSZC6HEBM3UF, factQIL2BR72XVVD, factS7RWDVD55POC, fact66FXVWM3FWIN, factR35XBDZLEY4G, factC62SLAV4G4T4, fact2AGXUSIREM2J, factPE5C7MMXN7LA, factWBZPBVMKJ5TW, fact7JT5KFZFXLC6, fact6OTM27VR6YJA, fact6GADLLENUEI2, factR2JWD4VV7GTP, factCGKKF3YPWYGF, fact6FZ6GVAQZCLB, factJULHZJ6FPLTQ, factVQOFQUBOUGYE, factVDLBKHMGDITX, factFS72FF4DFAGY, factI4DHETJFJJZY, factHS3QU4R53W34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) = (fun i ↦ (16236 : Nat).testBit i.val) :=
  Core.mk_realises 16236 (dec_false factPNYLIX4VUCOR) (dec_false factNBUVLUSF2J45) (dec_true fact5GWDUYKLL4AK) (dec_true factBC6VZJWPRHMM) (dec_false factEUAHAP4RMNWK) (dec_true factTEPCVD77H5OX) (dec_true factGQ7CV2UVSD4N) (dec_false factUSZC6HEBM3UF) (dec_true factQIL2BR72XVVD) (dec_true factS7RWDVD55POC) (dec_true fact66FXVWM3FWIN) (dec_true factR35XBDZLEY4G) (dec_true factC62SLAV4G4T4) (dec_true fact2AGXUSIREM2J) (dec_false factPE5C7MMXN7LA) (dec_false factWBZPBVMKJ5TW) (dec_false fact7JT5KFZFXLC6) (dec_false fact6OTM27VR6YJA) (dec_false fact6GADLLENUEI2) (dec_false factR2JWD4VV7GTP) (dec_false factCGKKF3YPWYGF) (dec_false fact6FZ6GVAQZCLB) (dec_false factJULHZJ6FPLTQ) (dec_false factVQOFQUBOUGYE) (dec_false factVDLBKHMGDITX) (dec_false factFS72FF4DFAGY) (dec_false factI4DHETJFJJZY) (dec_false factHS3QU4R53W34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16236 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)), inferInstance, ⟨factCQG5FHKCKYUC, fact5CHUOPD3J3NJ⟩, realises12⟩
-- 0011000111111100110000000000: sum(circle, lexicographic-hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(Finite ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)), @OrderTopology ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) := ⟨factZONJ7ZBC63TU, factSVT2QFYYBZLJ, factFYYFI4VCJVJV, factYUHOBJQFJALG, factGEUDBTJS74FW, factLGJAZEKJEWWU, factLKBXQZ353S7K, fact2LYKYIQKHBMN, factQNJ4RGPREE6A, factJA6TT6UFV2P4, factEMHU26TE5H6E, factRBZUY3VPOHF2, fact7V2M45CPAAB4, fact4PENQBO5YBRC, factHA4T7YQMCRD6, factIVXVDZ7PTBLH, factWXP3K4GUSXMN, factH2XJNO6KN5JR, fact5SUHHZZQ3L4T, factLNXWJNGZ2ZXR, factAI2PVCB5JHF7, factWB5DMN26FSU7, factXBPNALXCRWUH, factYNS5YACJV64Q, factKNLOJW43QLOZ, factJBUDYP367XNN, fact3IC4L26GULFZ, factO56UDIUYXNTS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) = (fun i ↦ (212876 : Nat).testBit i.val) :=
  Core.mk_realises 212876 (dec_false factZONJ7ZBC63TU) (dec_false factSVT2QFYYBZLJ) (dec_true factFYYFI4VCJVJV) (dec_true factYUHOBJQFJALG) (dec_false factGEUDBTJS74FW) (dec_false factLGJAZEKJEWWU) (dec_false factLKBXQZ353S7K) (dec_true fact2LYKYIQKHBMN) (dec_true factQNJ4RGPREE6A) (dec_true factJA6TT6UFV2P4) (dec_true factEMHU26TE5H6E) (dec_true factRBZUY3VPOHF2) (dec_true fact7V2M45CPAAB4) (dec_true fact4PENQBO5YBRC) (dec_false factHA4T7YQMCRD6) (dec_false factIVXVDZ7PTBLH) (dec_true factWXP3K4GUSXMN) (dec_true factH2XJNO6KN5JR) (dec_false fact5SUHHZZQ3L4T) (dec_false factLNXWJNGZ2ZXR) (dec_false factAI2PVCB5JHF7) (dec_false factWB5DMN26FSU7) (dec_false factXBPNALXCRWUH) (dec_false factYNS5YACJV64Q) (dec_false factKNLOJW43QLOZ) (dec_false factJBUDYP367XNN) (dec_false fact3IC4L26GULFZ) (dec_false factO56UDIUYXNTS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212876 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)), inferInstance, ⟨fact7YJ5MHLBWJ3M, factBTEC4LYHWQMI⟩, realises27⟩
-- 0011011011111100000010000000: sum(cantor-set, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨factANUGH4YRP4GS, factHGOMKFFQTQYI, factAYBBZ6PKP6YX, factAX3JUTULIEPR, fact35MTWDIGP3DE, factAJLSS2QRGENN, fact7MCXCC6XGIRR, factR5HCCWBCYMDE, fact64UCQQ36HKRO, factSCGMLYCHXSZJ, factSFYOWVEULPXB, factFADMWXQ3NE2X, factGURFTIG7FK5O, fact7S4PTWRHDN7Q, fact2HQKJTLGQO2K, factYOGJXCJHTBGC, factJCH27B7BU52L, factNJTIJ67S4TZ2, factDGL3NAJGRHIZ, factKU64ZBW75ULO, factHILWXFOIWREX, factBUI54BJUU4IA, factKJV3EEKN3MWN, factVD7U5JTFBTHC, factZHSBOCRYBH7I, fact5KMTB6LYSLA4, factCR4NMSYKTFVP, fact3IQC6Y5TVTN6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  Core.mk_realises 1064812 (dec_false factANUGH4YRP4GS) (dec_false factHGOMKFFQTQYI) (dec_true factAYBBZ6PKP6YX) (dec_true factAX3JUTULIEPR) (dec_false fact35MTWDIGP3DE) (dec_true factAJLSS2QRGENN) (dec_true fact7MCXCC6XGIRR) (dec_false factR5HCCWBCYMDE) (dec_true fact64UCQQ36HKRO) (dec_true factSCGMLYCHXSZJ) (dec_true factSFYOWVEULPXB) (dec_true factFADMWXQ3NE2X) (dec_true factGURFTIG7FK5O) (dec_true fact7S4PTWRHDN7Q) (dec_false fact2HQKJTLGQO2K) (dec_false factYOGJXCJHTBGC) (dec_false factJCH27B7BU52L) (dec_false factNJTIJ67S4TZ2) (dec_false factDGL3NAJGRHIZ) (dec_false factKU64ZBW75ULO) (dec_true factHILWXFOIWREX) (dec_false factBUI54BJUU4IA) (dec_false factKJV3EEKN3MWN) (dec_false factVD7U5JTFBTHC) (dec_false factZHSBOCRYBH7I) (dec_false fact5KMTB6LYSLA4) (dec_false factCR4NMSYKTFVP) (dec_false fact3IQC6Y5TVTN6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨factLBQILZEKNRI2, factVXDRJ35GAJIZ⟩, realises41⟩
-- 0000000000000110000010000000: sum(cantor-set, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨factNC2LKYIRWTRW, factW5TVWNCEA77D, factXJA4Y53SDDC6, fact4SVDPMZAGSBC, factMFVFMSP45XPL, factICVRGGH6DTHL, factHYMA3KBBMKXO, factBZRIWLGT2C5G, fact5QRNG3MICDOD, factK7JQKTQ4B66K, fact2XUCSYUB4TZ2, factYAGD2ERL3SZM, fact4RXTPOOJQRA5, factUNQ5IVCIYOOZ, factMPCTPHDXBDCU, fact2Q2DZTRQLOSY, factSVPLGF6WL2RI, factR6ZUR4SEVPUW, factIU7B7ZGD5QDP, factDG7QK2IHRP6E, factL6DS2BJLQH7F, factHPFT3ATBXPZ7, factDFPDGTRYV52M, factCQZ2LCELXGFP, factI4FBKGHOMMHW, factPQ45VW5XWK3Q, factODFUFB3HZV3A, fact46MUHG6PXO6G⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (1073152 : Nat).testBit i.val) :=
  Core.mk_realises 1073152 (dec_false factNC2LKYIRWTRW) (dec_false factW5TVWNCEA77D) (dec_false factXJA4Y53SDDC6) (dec_false fact4SVDPMZAGSBC) (dec_false factMFVFMSP45XPL) (dec_false factICVRGGH6DTHL) (dec_false factHYMA3KBBMKXO) (dec_false factBZRIWLGT2C5G) (dec_false fact5QRNG3MICDOD) (dec_false factK7JQKTQ4B66K) (dec_false fact2XUCSYUB4TZ2) (dec_false factYAGD2ERL3SZM) (dec_false fact4RXTPOOJQRA5) (dec_true factUNQ5IVCIYOOZ) (dec_true factMPCTPHDXBDCU) (dec_false fact2Q2DZTRQLOSY) (dec_false factSVPLGF6WL2RI) (dec_false factR6ZUR4SEVPUW) (dec_false factIU7B7ZGD5QDP) (dec_false factDG7QK2IHRP6E) (dec_true factL6DS2BJLQH7F) (dec_false factHPFT3ATBXPZ7) (dec_false factDFPDGTRYV52M) (dec_false factCQZ2LCELXGFP) (dec_false factI4FBKGHOMMHW) (dec_false factPQ45VW5XWK3Q) (dec_false factODFUFB3HZV3A) (dec_false fact46MUHG6PXO6G)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073152 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨factI3HG6XK4NDUP, factIDXZDPK4KFHD⟩, realises48⟩
-- 0001000000000110000010000000: sum(cantor-set, stone-cech-remainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) := ⟨factR2F5F4ICVQSM, fact3NT2ZI4RDOGI, factASBQDB3OCGSW, factTIIS7N6NCKQL, factYHXJUFK3Z4DJ, fact4WY6WM4YYLZF, factWBOT3HYDPAN7, factQEGTYVW4GNMR, fact2Q7RZ26J5UKL, factY2HLHA2TJCZO, factHG2P5YXOB4X2, factWDIDLOJPTW5B, factDYUCNS4CQDRK, factVHHWCZ2PRCKD, fact5VP2ZSM334FC, factAPP4YRSSARPT, factBVPR23QV7S4S, factIZSSBSAFUM52, factELDSRHYS2TFQ, factPJ4K75WEF5JU, factSDNDJL4EF4QF, factRHPQK7VYMS3M, factMBFIUMR5CY6Z, factS2HWJKYE232Z, factUGWEUSNKEIGD, factIWKMZCWNP5XJ, factVXXF5SLSLNMT, factZHR6ZIEETIXD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  Core.mk_realises 1073160 (dec_false factR2F5F4ICVQSM) (dec_false fact3NT2ZI4RDOGI) (dec_false factASBQDB3OCGSW) (dec_true factTIIS7N6NCKQL) (dec_false factYHXJUFK3Z4DJ) (dec_false fact4WY6WM4YYLZF) (dec_false factWBOT3HYDPAN7) (dec_false factQEGTYVW4GNMR) (dec_false fact2Q7RZ26J5UKL) (dec_false factY2HLHA2TJCZO) (dec_false factHG2P5YXOB4X2) (dec_false factWDIDLOJPTW5B) (dec_false factDYUCNS4CQDRK) (dec_true factVHHWCZ2PRCKD) (dec_true fact5VP2ZSM334FC) (dec_false factAPP4YRSSARPT) (dec_false factBVPR23QV7S4S) (dec_false factIZSSBSAFUM52) (dec_false factELDSRHYS2TFQ) (dec_false factPJ4K75WEF5JU) (dec_true factSDNDJL4EF4QF) (dec_false factRHPQK7VYMS3M) (dec_false factMBFIUMR5CY6Z) (dec_false factS2HWJKYE232Z) (dec_false factUGWEUSNKEIGD) (dec_false factIWKMZCWNP5XJ) (dec_false factVXXF5SLSLNMT) (dec_false factZHR6ZIEETIXD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), inferInstance, ⟨factJVTPN7IQZHAA, factDOIS26UARJMH⟩, realises49⟩
-- 0000000000000010000000100000: sum(beta-half-line-remainder, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(Finite ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨factQXOW55K5ATWF, fact4AOOGIH6DTK7, factZV45AGJ3LLTJ, factMXMIUUQFFMJB, fact42TYI2WJ2ARG, factDRXDRKDKMATC, factBARONQ4H4H57, fact2SSGSO5X427F, factV2G6YEAJIWR2, factAGMSFTFLL3FT, fact37KKUYJW2RMP, factAWKUANWJ32PS, factCCQ7XKSCP5GI, factLVMBDKPIT4DJ, factYX6EYTTM4RIH, factAFL3OIIFQABD, fact6QUYOSC432ND, factDPR4EM3VZALK, fact2H44WYVF7G7D, fact3K4XNNCPQBEM, fact555WPH74INUS, factGUT5M5SFYDID, factJ3GGRNWLX3HV, factLX7XIDB4F3GP, factLGKFGYZ7JEQX, factWU5BWNIGOWMW, factDUIAQ7ZPVWKW, fact6LDURDTW5UZB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  Core.mk_realises 4210688 (dec_false factQXOW55K5ATWF) (dec_false fact4AOOGIH6DTK7) (dec_false factZV45AGJ3LLTJ) (dec_false factMXMIUUQFFMJB) (dec_false fact42TYI2WJ2ARG) (dec_false factDRXDRKDKMATC) (dec_false factBARONQ4H4H57) (dec_false fact2SSGSO5X427F) (dec_false factV2G6YEAJIWR2) (dec_false factAGMSFTFLL3FT) (dec_false fact37KKUYJW2RMP) (dec_false factAWKUANWJ32PS) (dec_false factCCQ7XKSCP5GI) (dec_false factLVMBDKPIT4DJ) (dec_true factYX6EYTTM4RIH) (dec_false factAFL3OIIFQABD) (dec_false fact6QUYOSC432ND) (dec_false factDPR4EM3VZALK) (dec_false fact2H44WYVF7G7D) (dec_false fact3K4XNNCPQBEM) (dec_false fact555WPH74INUS) (dec_false factGUT5M5SFYDID) (dec_true factJ3GGRNWLX3HV) (dec_false factLX7XIDB4F3GP) (dec_false factLGKFGYZ7JEQX) (dec_false factWU5BWNIGOWMW) (dec_false factDUIAQ7ZPVWKW) (dec_false fact6LDURDTW5UZB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨factUOFGUE6HWAOA, fact5J4AU6TWLP5E⟩, realises73⟩
-- 0000000000000010000010100000: sum(stone-cech-remainder, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(Finite ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨factV6IEHT62JWLI, factNRCA3TZU5UHC, factBJPMKPTHJQLX, factKIAXQDDQD4VJ, fact4H4IWBLNBZTL, factGZQOLYND5JRB, factEURYMWRGOD7B, fact3FATZEGCPXO2, factPGOIK57LAH7X, fact3NSW2FWIWPXO, fact5VDYJYPZHKRT, fact7UULJYJDGHEB, factGJW3KKCQID56, factI5EMKVUXXUIK, factGC3ZD5WP6UAM, factLIWRUAJJHO6F, fact4SZ5732NT556, factRPI3B3OPFMAH, factW7X4NE3DCXDJ, factP6YSR5P7NDIH, factI4YZCMM2UBAU, fact6QLELLPX46RH, factGNFAP4Y2ZUXP, factG67IC352KJAR, factJEK74D27M262, factWOQ4INS7RBGW, factG73QCM66MMSZ, fact4M6MX7WQZMMN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (5259264 : Nat).testBit i.val) :=
  Core.mk_realises 5259264 (dec_false factV6IEHT62JWLI) (dec_false factNRCA3TZU5UHC) (dec_false factBJPMKPTHJQLX) (dec_false factKIAXQDDQD4VJ) (dec_false fact4H4IWBLNBZTL) (dec_false factGZQOLYND5JRB) (dec_false factEURYMWRGOD7B) (dec_false fact3FATZEGCPXO2) (dec_false factPGOIK57LAH7X) (dec_false fact3NSW2FWIWPXO) (dec_false fact5VDYJYPZHKRT) (dec_false fact7UULJYJDGHEB) (dec_false factGJW3KKCQID56) (dec_false factI5EMKVUXXUIK) (dec_true factGC3ZD5WP6UAM) (dec_false factLIWRUAJJHO6F) (dec_false fact4SZ5732NT556) (dec_false factRPI3B3OPFMAH) (dec_false factW7X4NE3DCXDJ) (dec_false factP6YSR5P7NDIH) (dec_true factI4YZCMM2UBAU) (dec_false fact6QLELLPX46RH) (dec_true factGNFAP4Y2ZUXP) (dec_false factG67IC352KJAR) (dec_false factJEK74D27M262) (dec_false factWOQ4INS7RBGW) (dec_false factG73QCM66MMSZ) (dec_false fact4M6MX7WQZMMN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5259264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨factUTFJV6QCJWO6, fact62IAX6QWKZP4⟩, realises75⟩
-- 0011000011111100110000000110: sum(circle, compact-uncountable-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(Finite ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)), @OrderTopology ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) ∧ (TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)))) := ⟨factLMVLRCLUGYLZ, factBIT3A4PVRP2W, factWQ27UAFU72RE, factK5UOCWJSA2GJ, factRFOHQ6R2A3QY, factLRQ7IJID5OA4, factHOBF5CNSJMXA, fact4PWZLPEL63HI, factRZHLDNUUH75A, factXW5FGVY2P7WL, factL5O6DNSPDQD2, factKIZV34UDUNUL, factMVTD2CJ2SC3J, factSUUUTGE3AVKF, factE5TFEOYMX5FH, factJV62OIPERS5M, factQC2TVKGW5CMC, factXUSIEJW6P4WH, factHXNCFFGBSIYO, factKIDNGBZHFU2Q, factUMI6PJDLVCBP, factWCHUT7YB7F7K, factOWZKCORZEO6P, factZPCJDHXULKCI, factRQFP2KAQWTUB, factIBACKAWRKCJB, factXEKIZ53ZRXST, factCLG5534INMCU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((Circle) ⊕ (TopologyByExample.CompactUncountableStar)) = (fun i ↦ (100876044 : Nat).testBit i.val) :=
  Core.mk_realises 100876044 (dec_false factLMVLRCLUGYLZ) (dec_false factBIT3A4PVRP2W) (dec_true factWQ27UAFU72RE) (dec_true factK5UOCWJSA2GJ) (dec_false factRFOHQ6R2A3QY) (dec_false factLRQ7IJID5OA4) (dec_false factHOBF5CNSJMXA) (dec_false fact4PWZLPEL63HI) (dec_true factRZHLDNUUH75A) (dec_true factXW5FGVY2P7WL) (dec_true factL5O6DNSPDQD2) (dec_true factKIZV34UDUNUL) (dec_true factMVTD2CJ2SC3J) (dec_true factSUUUTGE3AVKF) (dec_false factE5TFEOYMX5FH) (dec_false factJV62OIPERS5M) (dec_true factQC2TVKGW5CMC) (dec_true factXUSIEJW6P4WH) (dec_false factHXNCFFGBSIYO) (dec_false factKIDNGBZHFU2Q) (dec_false factUMI6PJDLVCBP) (dec_false factWCHUT7YB7F7K) (dec_false factOWZKCORZEO6P) (dec_false factZPCJDHXULKCI) (dec_false factRQFP2KAQWTUB) (dec_true factIBACKAWRKCJB) (dec_true factXEKIZ53ZRXST) (dec_false factCLG5534INMCU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876044 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.CompactUncountableStar)), inferInstance, ⟨fact4JCKITV7WZYU, fact7R72A57FW35K⟩, realises113⟩
-- 0000000000000110000000000001: uniform-cone(stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) := ⟨factFU4HKCXE2EQL, factE3ZJNN6AL3QO, factMFSJHHGWZFDE, factZFIE2DHC2XFI, factFOVQLWZJMM2A, factGBHB6UUT7PVH, factM3YRTCEA3KST, factCVEQWRX6VRXG, factIBFUBFAZNMQF, fact5ERKVNIYLHEL, factFOQAU3OWWHRR, factADZB7X55JMR5, factAQJFUG62KIYC, factYC4LOKRJZ6ZK, fact7EJYSVVAOSUA, factWMMYGZXZPSUP, factOFUSEE4VXMZN, factB7WAL6R2GTUK, factGFSWSHMZB3NS, factFSA5Y56APAZV, factRGCYKMASX6MK, factOASYLOPAQ4C4, factOA6TAYJFW5KE, factHX5JRCQU374T, fact7DEFTOKJ2MON, factXS3T3MJREY25, fact26DQNWZYEJCZ, factGUJIQ3VMBSTR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (134242304 : Nat).testBit i.val) :=
  Core.mk_realises 134242304 (dec_false factFU4HKCXE2EQL) (dec_false factE3ZJNN6AL3QO) (dec_false factMFSJHHGWZFDE) (dec_false factZFIE2DHC2XFI) (dec_false factFOVQLWZJMM2A) (dec_false factGBHB6UUT7PVH) (dec_false factM3YRTCEA3KST) (dec_false factCVEQWRX6VRXG) (dec_false factIBFUBFAZNMQF) (dec_false fact5ERKVNIYLHEL) (dec_false factFOQAU3OWWHRR) (dec_false factADZB7X55JMR5) (dec_false factAQJFUG62KIYC) (dec_true factYC4LOKRJZ6ZK) (dec_true fact7EJYSVVAOSUA) (dec_false factWMMYGZXZPSUP) (dec_false factOFUSEE4VXMZN) (dec_false factB7WAL6R2GTUK) (dec_false factGFSWSHMZB3NS) (dec_false factFSA5Y56APAZV) (dec_false factRGCYKMASX6MK) (dec_false factOASYLOPAQ4C4) (dec_false factOA6TAYJFW5KE) (dec_false factHX5JRCQU374T) (dec_false fact7DEFTOKJ2MON) (dec_false factXS3T3MJREY25) (dec_false fact26DQNWZYEJCZ) (dec_true factGUJIQ3VMBSTR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242304 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact6HOSVUI3LJRF, factOP7TNKLTAPM6⟩, realises147⟩
-- 0001000000000010000000100001: beta-half-line-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(Finite TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(Countable TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) ∧ (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) := ⟨Shared01.factYWONGS2XB46K, Shared01.factOPYQ2XGUG6CU, Shared01.factLDUFAPAM3I5C, Shared01.factSYSANJY3JUSN, Shared01.factIGFKL4OGMKC7, Shared01.factIYOHYGBCZFT5, Shared01.fact2WZK6DDREPIE, Shared01.factWN2IHFMOCTEK, Shared01.factRYLNODNVMK5S, Shared01.fact3CZKVQJ7OKOS, Shared01.factFUQF6AI3A2ZV, Shared01.fact2I3JZDNPGHU3, Shared01.factT3APC5R6AON6, Shared01.factIJ2FEDPIVLHX, Shared01.factQM7LJYLPAXTZ, Shared01.factUO7JYCBHTNE3, Shared01.factTHN6RTHGBCSD, Shared01.factV3XHENGWA7VN, Shared01.factINYKB3ILBRZE, Shared01.factHPQOSYN2RFFD, Shared01.factK7I6FMAOFC6K, Shared01.factAR45UHK7ASQW, Shared01.factFK2J7KDB7GYP, Shared01.fact4UPFUTRIQ7EK, Shared01.factXXXMNXU2HVAV, Shared01.factDJVDXO3VBQBF, Shared01.factPD7DTRLL22QM, Shared01.factCRYOUV424E5M⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow (TopologyByExample.BetaHalfLineRemainder.Space) = (fun i ↦ (138428424 : Nat).testBit i.val) :=
  Core.mk_realises 138428424 (dec_false Shared01.factYWONGS2XB46K) (dec_false Shared01.factOPYQ2XGUG6CU) (dec_false Shared01.factLDUFAPAM3I5C) (dec_true Shared01.factSYSANJY3JUSN) (dec_false Shared01.factIGFKL4OGMKC7) (dec_false Shared01.factIYOHYGBCZFT5) (dec_false Shared01.fact2WZK6DDREPIE) (dec_false Shared01.factWN2IHFMOCTEK) (dec_false Shared01.factRYLNODNVMK5S) (dec_false Shared01.fact3CZKVQJ7OKOS) (dec_false Shared01.factFUQF6AI3A2ZV) (dec_false Shared01.fact2I3JZDNPGHU3) (dec_false Shared01.factT3APC5R6AON6) (dec_false Shared01.factIJ2FEDPIVLHX) (dec_true Shared01.factQM7LJYLPAXTZ) (dec_false Shared01.factUO7JYCBHTNE3) (dec_false Shared01.factTHN6RTHGBCSD) (dec_false Shared01.factV3XHENGWA7VN) (dec_false Shared01.factINYKB3ILBRZE) (dec_false Shared01.factHPQOSYN2RFFD) (dec_false Shared01.factK7I6FMAOFC6K) (dec_false Shared01.factAR45UHK7ASQW) (dec_true Shared01.factFK2J7KDB7GYP) (dec_false Shared01.fact4UPFUTRIQ7EK) (dec_false Shared01.factXXXMNXU2HVAV) (dec_false Shared01.factDJVDXO3VBQBF) (dec_false Shared01.factPD7DTRLL22QM) (dec_true Shared01.factCRYOUV424E5M)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (138428424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaHalfLineRemainder.Space), inferInstance, ⟨Shared01.factYF3QPFF3ZK36, Shared01.factBST56MIXOPDZ⟩, realises160⟩
-- 0011000011111100110000000111: compact-uncountable-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(Finite TopologyByExample.CompactUncountableStar)) ∧ (¬(Countable TopologyByExample.CompactUncountableStar)) ∧ (Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.CompactUncountableStar)) ∧ (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) ∧ (SequentialSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar) ∧ (SeqCompactSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) ∧ (CompletelyNormalSpace TopologyByExample.CompactUncountableStar) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(ExtremallyDisconnected TopologyByExample.CompactUncountableStar)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CompactUncountableStar)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactUncountableStar, @OrderTopology TopologyByExample.CompactUncountableStar _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.CompactUncountableStar)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactUncountableStar) ∧ (PreconnectedSpace TopologyByExample.CompactUncountableStar) := ⟨Shared01.factSB4JKP3GMOZ7, Shared01.fact4SK4IFARULU3, Shared01.fact3OGWXK7UZYFB, Shared01.factP5JNZK6PNGCC, Shared01.factKWRMVFIHS4TL, Shared01.fact44KEY54SEEUM, Shared01.factRKK3KT7ZCLPV, Shared01.factSKH4VOVNCPJ6, Shared01.factNVVAFW3PQ733, Shared01.factUWJXSEPDCOPW, Shared01.factZNO5RORIWHNK, Shared01.factAZNUW7NH3TQC, Shared01.factIDTJYUKK6EFA, Shared01.fact2C5KM7FNG662, Shared01.factKW5IQ5Y355AG, Shared01.factBYQNVQCHXNCG, Shared01.factPNE3XBZZVBLZ, Shared01.factRTBRELEV4TKA, Shared01.factNO3ORHT66NGP, Shared01.factJX34WYCF53ZC, Shared01.factUAL6KRQK2ZJW, factPXFNOM7NVB4P, Shared01.factCXRNJOREPHGM, factAHPAGILWSDZF, factVWG7HOEH4DYD, factMQKSGUXKBPDM, factZYZZCWLPRKM3, Shared01.factQFPAA4GTPKVC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.CompactUncountableStar) = (fun i ↦ (235093772 : Nat).testBit i.val) :=
  Core.mk_realises 235093772 (dec_false Shared01.factSB4JKP3GMOZ7) (dec_false Shared01.fact4SK4IFARULU3) (dec_true Shared01.fact3OGWXK7UZYFB) (dec_true Shared01.factP5JNZK6PNGCC) (dec_false Shared01.factKWRMVFIHS4TL) (dec_false Shared01.fact44KEY54SEEUM) (dec_false Shared01.factRKK3KT7ZCLPV) (dec_false Shared01.factSKH4VOVNCPJ6) (dec_true Shared01.factNVVAFW3PQ733) (dec_true Shared01.factUWJXSEPDCOPW) (dec_true Shared01.factZNO5RORIWHNK) (dec_true Shared01.factAZNUW7NH3TQC) (dec_true Shared01.factIDTJYUKK6EFA) (dec_true Shared01.fact2C5KM7FNG662) (dec_false Shared01.factKW5IQ5Y355AG) (dec_false Shared01.factBYQNVQCHXNCG) (dec_true Shared01.factPNE3XBZZVBLZ) (dec_true Shared01.factRTBRELEV4TKA) (dec_false Shared01.factNO3ORHT66NGP) (dec_false Shared01.factJX34WYCF53ZC) (dec_false Shared01.factUAL6KRQK2ZJW) (dec_false factPXFNOM7NVB4P) (dec_false Shared01.factCXRNJOREPHGM) (dec_false factAHPAGILWSDZF) (dec_false factVWG7HOEH4DYD) (dec_true factMQKSGUXKBPDM) (dec_true factZYZZCWLPRKM3) (dec_true Shared01.factQFPAA4GTPKVC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093772 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactUncountableStar), inferInstance, ⟨Shared01.factEWQRZQBN7PUB, Shared01.factJ7GO4QUMDJW6⟩, realises174⟩
-- 0011111111111101111000001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(Finite Circle)) ∧ (¬(Countable Circle)) ∧ (Cardinal.mk Circle ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (TopologicalSpace.SeparableSpace Circle) ∧ (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Circle) ∧ (FrechetUrysohnSpace Circle) ∧ (SequentialSpace Circle) ∧ (TopologyByExample.CountablyTightSpace Circle) ∧ (TopologyByExample.RadialSpace Circle) ∧ (SeqCompactSpace Circle) ∧ (TopologyByExample.HasNontrivialConvergentSequence Circle) ∧ (¬(TopologyByExample.ContainsBetaNat Circle)) ∧ (PerfectlyNormalSpace Circle) ∧ (TopologyByExample.HereditarilyParacompactSpace Circle) ∧ (CompletelyNormalSpace Circle) ∧ (TopologyByExample.HereditarilySeparableSpace Circle) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(ExtremallyDisconnected Circle)) ∧ (¬(TopologyByExample.FSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace Circle) ∧ (TopologyByExample.EberleinCompactSpace Circle) ∧ (TopologyByExample.CorsonCompactSpace Circle) ∧ (PreconnectedSpace Circle) := ⟨Shared01.factJETZUMMSPDJB, fact2PKR7OFCGQRC, Shared01.fact4OMJWGQB52JK, Shared01.factUKNK7ELM27IC, Shared01.factIY3QLZ5QH3WA, Shared01.factTGINRJEPPBZW, factRKWHQSXF4YAU, Shared01.factKYHRFZJUFH7A, factA7247NBVPTEW, Shared01.factWTZG65JWWGJQ, Shared01.factBCSK4AP5S37X, factICC7UWVIMQXP, Shared01.factYQ4BY4LAWPVG, Shared01.factP4RYFTBNYFES, factMDYOI4WLEVRY, Shared01.fact3PQXF2TLSPZ4, fact4AIOL22SDVZ7, factSBD3ZWPS66YB, Shared01.factQDQZJ7COMZLJ, Shared01.factS7TSYJ6LNJIU, Shared01.factQXCBVKXH47MD, Shared01.factPOWGB4AUKFSZ, Shared01.factBJWUOZIXA3HI, Shared01.factHX7DJF3KQS3K, Shared01.factWSKYWD4CNVIJ, Shared01.fact5IR7TU5H3NMR, Shared01.factDGVY4QSE4H6D, fact7IOEVKABKI3D⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow (Circle) = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  Core.mk_realises 252166140 (dec_false Shared01.factJETZUMMSPDJB) (dec_false fact2PKR7OFCGQRC) (dec_true Shared01.fact4OMJWGQB52JK) (dec_true Shared01.factUKNK7ELM27IC) (dec_true Shared01.factIY3QLZ5QH3WA) (dec_true Shared01.factTGINRJEPPBZW) (dec_true factRKWHQSXF4YAU) (dec_true Shared01.factKYHRFZJUFH7A) (dec_true factA7247NBVPTEW) (dec_true Shared01.factWTZG65JWWGJQ) (dec_true Shared01.factBCSK4AP5S37X) (dec_true factICC7UWVIMQXP) (dec_true Shared01.factYQ4BY4LAWPVG) (dec_true Shared01.factP4RYFTBNYFES) (dec_false factMDYOI4WLEVRY) (dec_true Shared01.fact3PQXF2TLSPZ4) (dec_true fact4AIOL22SDVZ7) (dec_true factSBD3ZWPS66YB) (dec_true Shared01.factQDQZJ7COMZLJ) (dec_false Shared01.factS7TSYJ6LNJIU) (dec_false Shared01.factQXCBVKXH47MD) (dec_false Shared01.factPOWGB4AUKFSZ) (dec_false Shared01.factBJWUOZIXA3HI) (dec_false Shared01.factHX7DJF3KQS3K) (dec_true Shared01.factWSKYWD4CNVIJ) (dec_true Shared01.fact5IR7TU5H3NMR) (dec_true Shared01.factDGVY4QSE4H6D) (dec_true fact7IOEVKABKI3D)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨Shared01.factZDGZINGKFVX6, Shared01.factWAWTMTDH57HF⟩, realises176⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
