/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.WeakSeparation.WitnessCore
import TopologyByExample.Slices.WeakSeparation.WitnessShared01
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Cardinals.Bases
import TopologyByExample.Cardinals.StandardExamples
import TopologyByExample.Cardinals.StandardMoreOrdinals
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
import TopologyByExample.Spaces.DoubleEndpointUS
public import TopologyByExample.Spaces.DoubleNovak
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.InjectiveMADCompact
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.TsabanDSpace
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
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
import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryMainClosures
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FamilyMainClosures
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.MediumCluster3MainClosures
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
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.SampleTrivialResolutions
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
public import TopologyByExample.Theorems.SmallClasses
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
private noncomputable abbrev sp4TUZK3IO2V33 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev spY5NXF2PGUJAC := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)
private noncomputable abbrev spMZ2DBCVSM4EO := (TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev spUMS5FOJIX7YK := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev spL277TU3WUATC := TopologyByExample.ClosedExtension TopologyByExample.OmegaOne
private noncomputable abbrev spU65CBXRJ4N65 := (TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)
private noncomputable abbrev spEQNSUITTPQ3T := (TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)
private noncomputable abbrev spBAHDQL6EBZXT := (TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)
private theorem factIIAFAB7TBNI2 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
private theorem factQ5S6R6RD32EF : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogicBTI3WTX5LYSO _ _ factIIAFAB7TBNI2 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact4DTNB6KCGW6N : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogicBTI3WTX5LYSO _ _ factQ5S6R6RD32EF (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem factB46OXM2HIPSI : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
private theorem factYF25JFTHSMDT : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogicHXGCY2TARWSJ _ _ _ factB46OXM2HIPSI factIIAFAB7TBNI2 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact6QQX7EKXSRIC : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogicHSOW4744KAQM _ _ factYF25JFTHSMDT (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact6AIDYOMCHKFQ : ¬(TopologyByExample.KCSquare TopologyByExample.HofmannLawsonSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact6QQX7EKXSRIC (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem factMJDQU5STL57C : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogicBTI3WTX5LYSO _ _ factQ5S6R6RD32EF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact3F2QRVIXPHI6 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
private theorem factEDGU4EPC3PRB : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.hofmannLawsonSpace_not_countablyMetacompactSpace
private theorem factXKU7SYGW6R74 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogicBTI3WTX5LYSO _ _ factEDGU4EPC3PRB (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem factXBUZWPNXEV3P : ¬(CountablyCompactSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogicHSOW4744KAQM _ _ factXKU7SYGW6R74 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem factP3PKLNNERG7Z : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HofmannLawsonSpace :=
  propLogicX473YDSLEZCU _ _ _ factB46OXM2HIPSI factIIAFAB7TBNI2 (fun _ h2 ↦ «conditional_rule.t0-not-has-nontrivial-convergent-sequence-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)) (h2 := h2))
private theorem factSZ7OLN3XBHTJ : ¬(TopologyByExample.AnticompactSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic2LID34P6SCUI _ _ factP3PKLNNERG7Z (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem factO2FHKD4AA63Y : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
private theorem factSEK7DCHYZQN3 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
private theorem factA2AVGJ2EFSNW : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
private theorem fact6BN2BQ6FRNNX : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factA2AVGJ2EFSNW (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact4V4QCFHHWY6H : FrechetUrysohnSpace TopologyByExample.HofmannLawsonSpace :=
  propLogic2ONNXVYZFURY _ _ fact6BN2BQ6FRNNX (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem factHVTWN3R3ZYLC : SequentialSpace TopologyByExample.HofmannLawsonSpace :=
  propLogic2ONNXVYZFURY _ _ fact4V4QCFHHWY6H (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem factOCGCXVPAHXOQ : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogicMWKKQGY7A2YT _ _ factP3PKLNNERG7Z (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem factV7E5BA2BDJEQ : TopologyByExample.HereditarilySeparableSpace TopologyByExample.HofmannLawsonSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factA2AVGJ2EFSNW (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem factEUV5GCLF22MW : TopologyByExample.CountablyTightSpace TopologyByExample.HofmannLawsonSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factV7E5BA2BDJEQ (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem factTNIUWRUOTNLS : ¬(T1Space (spY5NXF2PGUJAC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDO5G524BZ4VD («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factTLFKTXWNAZP2 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spY5NXF2PGUJAC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIKS5MV7HVZDO («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factWN45MZU5RLO6 : ¬(TopologyByExample.KCSpace (spY5NXF2PGUJAC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTMNDRSSQHIMN («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factMUVP6UVWR5MU : ¬(TopologyByExample.KCSquare (spY5NXF2PGUJAC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3E6TB4AAGXST («conditional_rule.sum-kc-square» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factKPOMXTYUFELY : ¬(T2Space (spY5NXF2PGUJAC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUNAOKARXPV7A («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factGWMNTMJ4LSQI : ¬(CompactSpace (spY5NXF2PGUJAC)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7DEGA3BRQ3NN («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factUNK52N7ZWND2 : CountablyCompactSpace (spY5NXF2PGUJAC) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUNHH6USWRCSQ Shared01.factRSHESHJG2S35 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factAWKFNUH4P7ND : ¬(TopologyByExample.AnticompactSpace (spY5NXF2PGUJAC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factRZ5MTFH6UWSC («conditional_rule.sum-anticompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factSNVPVIO4QWYY : LocallyCompactSpace (spY5NXF2PGUJAC) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factATETZAZUYSY6 Shared01.fact3MYQSE7MGCP2 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factP5OTSZQKVHN5 : TopologyByExample.CoherentSpace (spY5NXF2PGUJAC) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRUUOG2ZQSKRU Shared01.factU3NLG4FL45GI («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factP73QPDFETM3F : SequentialSpace (spY5NXF2PGUJAC) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDCC4QNC222MC Shared01.factI2FH2C232DET («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factCEEVAAK4FYTD : FrechetUrysohnSpace (spL277TU3WUATC) :=
  propLogicQM2ZADIZB74N _ _ Shared01.factYZBFWDCTUUWD («conditional_rule.closed-extension-frechet-urysohn» (X := (TopologyByExample.OmegaOne)))
private theorem fact44ANGRCQLISE : FrechetUrysohnSpace (spY5NXF2PGUJAC) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact2F43EBUMJVVB factCEEVAAK4FYTD («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factRLFA5RXMFTJA : ¬(FirstCountableTopology (spY5NXF2PGUJAC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factWQHRL7TWIEI6 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spY5NXF2PGUJAC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact44XH3O3ZOPJ4 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factLX3XS52J6C4Q : TopologyByExample.CountablyTightSpace (spY5NXF2PGUJAC) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factB5EROFDRKRVN Shared01.factOQB4GJUDLABA («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (spL277TU3WUATC)))
private theorem factGY6QZNWZHYL5 : ¬(TopologyByExample.AnticompactSpace (spL277TU3WUATC)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factL6UKNMGI5V2P («conditional_rule.closed-extension-anticompact» (X := (TopologyByExample.OmegaOne)))
private theorem factKXXBP4UJCMTP : FirstCountableTopology (spL277TU3WUATC) :=
  propLogicKYWSBY647C7G _ _ Shared01.factPFVCTJAWE3TN («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionCXVJ5ZM27YQC : Nonempty TopologyByExample.OmegaOne := by
  have h70 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h70
private theorem factTTB3NHTFQSBI : ¬(TopologyByExample.SequentiallyDiscreteSpace (spL277TU3WUATC)) :=
  have _h71 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-sequentially-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem fact4W5LQPJFZEWF : ¬(T1Space (sp4TUZK3IO2V33)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factJQOGZQMO3YGH : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp4TUZK3IO2V33)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact64ZEVVSTLOJK («conditional_rule.sum-unique-sequential-limits» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factAYIODAIQVDU6 : ¬(TopologyByExample.KCSpace (sp4TUZK3IO2V33)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3G4KMMNQTDSU : ¬(TopologyByExample.KCSquare (sp4TUZK3IO2V33)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKAZ5PXFJ76WG («conditional_rule.sum-kc-square» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5QRR6KEOHCOX : ¬(T2Space (sp4TUZK3IO2V33)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factKBPX6GZDBBWK : CompactSpace (sp4TUZK3IO2V33) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCWQN66X35RGP Shared01.fact4WJLSJXGPYTC («conditional_rule.sum-compact» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factO4PRE43MEP2B : CountablyCompactSpace (sp4TUZK3IO2V33) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5BE3QQSJYVQQ Shared01.factUNHH6USWRCSQ («conditional_rule.sum-countably-compact» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2N4IYJ5GHAEO : ¬(TopologyByExample.AnticompactSpace (sp4TUZK3IO2V33)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZNUEUXGT7P3M («conditional_rule.sum-anticompact» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factDPXBS35TX4SS : LocallyCompactSpace (sp4TUZK3IO2V33) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBZMFL7VBRMKF Shared01.factATETZAZUYSY6 («conditional_rule.sum-locally-compact» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factIB6OEJASV55F : TopologyByExample.CoherentSpace (sp4TUZK3IO2V33) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFH7UPCXXE4IB Shared01.factRUUOG2ZQSKRU («conditional_rule.sum-coherent» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factXALJ3UCS54XK : SequentialSpace (spUMS5FOJIX7YK) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared01.factACYFRL2FQWXT Shared01.factAOF6QT7SNXS6 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem factZ2655Z7AILJQ : SequentialSpace (sp4TUZK3IO2V33) :=
  propLogicWZFWVUAVDWQS _ _ _ factXALJ3UCS54XK Shared01.factDCC4QNC222MC («conditional_rule.sum-sequential» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5CYEVUA4MEYJ : FrechetUrysohnSpace (spUMS5FOJIX7YK) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared01.factVVKY466BORV7 Shared01.factRV5FZAXZ52YJ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem factXIVOJG24G2LC : FrechetUrysohnSpace (sp4TUZK3IO2V33) :=
  propLogicWZFWVUAVDWQS _ _ _ fact5CYEVUA4MEYJ Shared01.fact2F43EBUMJVVB («conditional_rule.sum-frechet-urysohn» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factMXDUWUSG3PLI : ¬(FirstCountableTopology (sp4TUZK3IO2V33)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factUX5CD6FWCM2T : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4TUZK3IO2V33)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMJ55B2HGRV27 («conditional_rule.sum-sequentially-discrete» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factBZD3GGTYGVES : TopologyByExample.CountablyTightSpace (sp4TUZK3IO2V33) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4MXIWDIUEE4V Shared01.factB5EROFDRKRVN («conditional_rule.sum-countable-tightness» (X := (spUMS5FOJIX7YK)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factO6DBYFBTQIVR : FirstCountableTopology (spUMS5FOJIX7YK) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared01.factG7FXEVAEKDH4 Shared01.factFTT4A2X52POO («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem factJXX6YKTFWBHU : T1Space (spMZ2DBCVSM4EO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKHL7KR6KH3NS Shared01.factFQRKGSYNHZJO («conditional_rule.sum-t1» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factDXL74GHQCFX4 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (spMZ2DBCVSM4EO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAKGXPRAXDWCG («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7XQL7DCRYG7A : ¬(TopologyByExample.KCSpace (spMZ2DBCVSM4EO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW2OBOCUGCZ37 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact47HYME7UHNOD : ¬(TopologyByExample.KCSquare (spMZ2DBCVSM4EO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFSVCNR6TH5C4 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factSDLADSX4Q73Z : ¬(T2Space (spMZ2DBCVSM4EO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJ3BKGGOMDT6E («conditional_rule.sum-t2» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factQS6WK2S4UTRD : CompactSpace (spMZ2DBCVSM4EO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact64GUNWZ5QLYI Shared01.fact4WJLSJXGPYTC («conditional_rule.sum-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factKQLV2R3TMXTX : CountablyCompactSpace (spMZ2DBCVSM4EO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factMBCZSGOIIIFH Shared01.factUNHH6USWRCSQ («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factQBC7GUTL7VWR : ¬(TopologyByExample.AnticompactSpace (spMZ2DBCVSM4EO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factLURCMJL3IGL5 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factFJPDVYVYM654 : ¬(LocallyCompactSpace (spMZ2DBCVSM4EO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact7QEVOXDSKFCP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factHJ3TOT2XRVPU : TopologyByExample.CoherentSpace (spMZ2DBCVSM4EO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDBFPBHBWNY2Z Shared01.factRUUOG2ZQSKRU («conditional_rule.sum-coherent» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factA2YYKT3353GD : SequentialSpace (spMZ2DBCVSM4EO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact42QTYMPYIJMW Shared01.factDCC4QNC222MC («conditional_rule.sum-sequential» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact6D3QK3NOHDLZ : FrechetUrysohnSpace (spMZ2DBCVSM4EO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factA7V66IHYQSDG Shared01.fact2F43EBUMJVVB («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factVH7N6NXSO3QV : ¬(FirstCountableTopology (spMZ2DBCVSM4EO)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factJHPXLTRZY5Z7 : ¬(TopologyByExample.SequentiallyDiscreteSpace (spMZ2DBCVSM4EO)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factYC2BHW4DENLD («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factW5VYGTHVTD7G : TopologyByExample.CountablyTightSpace (spMZ2DBCVSM4EO) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSO5ZIGTEFCC2 Shared01.factB5EROFDRKRVN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CoherentFan)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factL35JJAM4HYCP : T1Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.t1Space
private theorem fact4GREVELIVCW6 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.uniqueSequentialLimitsSpace
private theorem factVCX63XY7RWDH : ¬(TopologyByExample.CoherentSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_coherentSpace
private theorem factBRUQDL2CIDLI : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogicBTI3WTX5LYSO _ _ factVCX63XY7RWDH (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem factYDFQKV6HBC3H : ¬(TopologyByExample.KCSquare TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogicBTI3WTX5LYSO _ _ factBRUQDL2CIDLI (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem factDCKVRQSPMDGI : ¬(TopologyByExample.ClosedRetracts TopologyByExample.OmegaOnePlusOneDoubledEndpoint) := TopologyByExample.WithOrigins.not_closedRetracts
private theorem factTUNY76634KLG : ¬(T2Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogicBTI3WTX5LYSO _ _ factDCKVRQSPMDGI (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact3E263IWKZRAY : CompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.compactSpace
private theorem factXVIIU56OKHO6 : CountablyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
  propLogic2ONNXVYZFURY _ _ fact3E263IWKZRAY (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem factM6WGMPPH65MR : ¬(TopologyByExample.AnticompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogicHSOW4744KAQM _ _ factVCX63XY7RWDH (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem factEF2ZRY3UVZFD : LocallyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.locallyCompactSpace
private theorem fact4ZH25WFSDC5X : ¬(SequentialSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_sequentialSpace
private theorem factPHH7N63HJQWA : ¬(FrechetUrysohnSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogicHSOW4744KAQM _ _ fact4ZH25WFSDC5X (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem factVYP2TU3XVQX2 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOnePlusOneDoubledEndpoint) := mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_doubledEndpoint))
private theorem factTPW23OEYPWKF : ¬(FirstCountableTopology TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogicBTI3WTX5LYSO _ _ factVYP2TU3XVQX2 (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem factS5LGFHWTG7GN : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.scatteredSpace
private theorem factS4AJRIXSGFJG : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factS5LGFHWTG7GN factM6WGMPPH65MR (fun _ _ ↦ «conditional_rule.sequentially-discrete-scattered-implies-anticompact» (X := (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)))
private theorem fact3JZWC4A2R5DE : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) := TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_countablyTightSpace
private theorem factGYLOVBVNPJJO : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InjectiveMAD.Compactification := TopologyByExample.MediumCluster3MainClosures.injectiveMAD_totallyPathDisconnectedSpace
private theorem factCBS7RXPM2FMD : T1Space TopologyByExample.InjectiveMAD.Compactification :=
  propLogicOVQ5B3QYRHE2 _ _ factGYLOVBVNPJJO (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem factWIK7QA4JNICR : TopologyByExample.KCSpace TopologyByExample.InjectiveMAD.Compactification := TopologyByExample.InjectiveMAD.kcSpace
private theorem factOAJ55SRWUYT7 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.InjectiveMAD.Compactification :=
  propLogic2ONNXVYZFURY _ _ factWIK7QA4JNICR (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem factQCZWQTSUGCKP : CompactSpace TopologyByExample.InjectiveMAD.Compactification := TopologyByExample.InjectiveMAD.compactSpace
private theorem factQOXMBCN3JVDW : ¬(T2Space TopologyByExample.InjectiveMAD.Compactification) := TopologyByExample.InjectiveMAD.not_t2Space
private theorem factCKWEKWVKDCRA : ¬(TopologyByExample.KCSquare TopologyByExample.InjectiveMAD.Compactification) :=
  propLogicZZGHTQPGM6GV _ _ _ factQCZWQTSUGCKP factQOXMBCN3JVDW (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem fact5HWGQLTZ6BEX : CountablyCompactSpace TopologyByExample.InjectiveMAD.Compactification :=
  propLogic2ONNXVYZFURY _ _ factQCZWQTSUGCKP (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem factTX2PFVHBUDCX : ¬(TopologyByExample.AnticompactSpace TopologyByExample.InjectiveMAD.Compactification) :=
  propLogicNDFIW4KYMVYV _ _ _ factCBS7RXPM2FMD factCKWEKWVKDCRA (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem factUAKI5HHRFNCO : TopologyByExample.WellFilteredSpace TopologyByExample.InjectiveMAD.Compactification :=
  propLogic2ONNXVYZFURY _ _ factWIK7QA4JNICR (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem factA35AHPLCIVKR : TopologyByExample.CoherentSpace TopologyByExample.InjectiveMAD.Compactification :=
  propLogicOVQ5B3QYRHE2 _ _ factWIK7QA4JNICR (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem factHLNBGYZQI6AC : ¬(LocallyCompactSpace TopologyByExample.InjectiveMAD.Compactification) :=
  propLogic6HZANLTP7APJ _ _ _ _ _ factCBS7RXPM2FMD factUAKI5HHRFNCO factA35AHPLCIVKR factQOXMBCN3JVDW (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem factJZBMDWGJE5FV : ¬(SequentialSpace TopologyByExample.InjectiveMAD.Compactification) := TopologyByExample.InjectiveMAD.not_sequentialSpace
private theorem factWKSW6G72X4RF : ¬(FrechetUrysohnSpace TopologyByExample.InjectiveMAD.Compactification) :=
  propLogicHSOW4744KAQM _ _ factJZBMDWGJE5FV (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem factCW7DBNYN7DC4 : ¬(FirstCountableTopology TopologyByExample.InjectiveMAD.Compactification) :=
  propLogicHSOW4744KAQM _ _ factWKSW6G72X4RF (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.InjectiveMAD.Compactification)))
private theorem factJ5D6S47NLZDZ : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.InjectiveMAD.Compactification) := TopologyByExample.InjectiveMAD.not_sequentiallyDiscreteSpace
private theorem factLJ3VMJFYBT67 : TopologyByExample.CountablyTightSpace TopologyByExample.InjectiveMAD.Compactification := TopologyByExample.InjectiveMAD.countablyTightSpace
private theorem factSLNXFEIEW5TO : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem factXJQMUFUPMMA3 : T1Space (spU65CBXRJ4N65) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSLNXFEIEW5TO Shared01.factX2WFOQR5ELSD («conditional_rule.sum-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factS2ZYD3JQYMCW : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact52J4VPPLCTZ6 : TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogicB6XQEAJICZUX _ _ _ factS2ZYD3JQYMCW factSLNXFEIEW5TO (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem factRSNXYQXMG2ST : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact52J4VPPLCTZ6 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem factUUTPA7XNNEES : TopologyByExample.UniqueSequentialLimitsSpace (spU65CBXRJ4N65) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factRSNXYQXMG2ST Shared01.factPZ7GMFCQFJTM («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factTQTBQH4Z4OVM : TopologyByExample.KCSpace (spU65CBXRJ4N65) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact52J4VPPLCTZ6 Shared01.fact57GCC743HJQ2 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact24YHBVSELDXB : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ) :=
  propLogicILAKSUV5ZV37 _ _ _ factSLNXFEIEW5TO factS2ZYD3JQYMCW (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem factIO5JSZTRKCV3 : TopologyByExample.KCSquare (spU65CBXRJ4N65) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact24YHBVSELDXB Shared01.fact2BH6GXJHCAF3 («conditional_rule.sum-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factQPFG2XZNSRYZ : ¬(TopologyByExample.ClosedRetracts (TopologyByExample.CocountableTopology ℝ)) :=
  have h194 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h194
  (by
    let X := ℝ
    let h_uncountable := h194
    exact (TopologyByExample.CocountableTopology.not_closedRetracts))
private theorem fact5UOXRVU5EYUJ : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factQPFG2XZNSRYZ (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem factRHEGQ4VLI7HJ : ¬(T2Space (spU65CBXRJ4N65)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5UOXRVU5EYUJ («conditional_rule.sum-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factGCGCAKY2SAHU : ¬(TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.CocountableTopology ℝ)) :=
  have h201 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h201
  (by
    let X := ℝ
    let h_uncountable := h201
    exact (TopologyByExample.CoverGames.not_sigma_cocountable))
private theorem factFY2PW5VHG3HH : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factGCGCAKY2SAHU (fun _ ↦ «conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact3OMUMSVLVNQ6 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factFY2PW5VHG3HH (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem factFYOEJ3PLGDDN : ¬(CompactSpace (spU65CBXRJ4N65)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3OMUMSVLVNQ6 («conditional_rule.sum-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact2CNDQHD2RQF5 : TopologyByExample.PSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.SampleTrivialResolutions.cocountableTopology_pSpace))
private theorem factZJ3KCVIMI5A5 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem factA2EJOJKMBCYB : ¬(Finite (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factZJ3KCVIMI5A5 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact4MLMLQG7GJDV : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicDYFBLI66A5FD _ _ _ _ fact2CNDQHD2RQF5 factSLNXFEIEW5TO factA2EJOJKMBCYB (fun _ _ _ ↦ «conditional_rule.p-space-countably-compact-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem factIADFNA4ZUQU5 : ¬(CountablyCompactSpace (spU65CBXRJ4N65)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact4MLMLQG7GJDV («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factRONXHIBWZ2L3 : ¬(TopologyByExample.AnticompactSpace (spU65CBXRJ4N65)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCPQ72SXFAZY2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factVGEHWAY5Z7LA : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
private theorem factKMHKCSVCZNM5 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicPO62FX7M2V75 _ _ _ factVGEHWAY5Z7LA factGCGCAKY2SAHU (fun _ _ ↦ «conditional_rule.core-compact-lindelof-implies-sigma-relatively-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem factUCCCVOKGH3GO : ¬(LocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factKMHKCSVCZNM5 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem factRWHE7J73UOPW : ¬(LocallyCompactSpace (spU65CBXRJ4N65)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUCCCVOKGH3GO («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factVJNTBZ3P3KTQ : TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factS2ZYD3JQYMCW (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem factBR6CCZXE3YNR : TopologyByExample.CoherentSpace (spU65CBXRJ4N65) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factVJNTBZ3P3KTQ Shared01.fact625UULXUUVFE («conditional_rule.sum-coherent» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factSVZUFPVECQCQ : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h228 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h228
  (by
    let X := ℝ
    let h_uncountable := h228
    exact (TopologyByExample.FamilyMainClosures.cocountable_not_countablyTightSpace))
private theorem factTNO4H6BDXV4U : ¬(SequentialSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factSVZUFPVECQCQ (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem factXIOEKXW7IJYB : ¬(SequentialSpace (spU65CBXRJ4N65)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factTNO4H6BDXV4U («conditional_rule.sum-sequential» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factLOTP52DXOPQA : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factTNO4H6BDXV4U (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem factXMOKBTIBF3LG : ¬(FrechetUrysohnSpace (spU65CBXRJ4N65)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factLOTP52DXOPQA («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factZEBFWR24PF3A : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.CocountableTopology ℝ)) := mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cocountable_piCharacter))
private theorem factJBO5YAE3NGI6 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factZEBFWR24PF3A (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem factM364NEUGNDQK : ¬(FirstCountableTopology (spU65CBXRJ4N65)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJBO5YAE3NGI6 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factXYGZHQDQWHHX : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogicB6XQEAJICZUX _ _ _ factS2ZYD3JQYMCW factSLNXFEIEW5TO (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem factI4YNMQ2EBIPE : TopologyByExample.SequentiallyDiscreteSpace (spU65CBXRJ4N65) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factXYGZHQDQWHHX Shared01.fact5TZXO4HW4DPB («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem fact4D7QAXIION5H : ¬(TopologyByExample.CountablyTightSpace (spU65CBXRJ4N65)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSVZUFPVECQCQ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (Ultrafilter ℕ)))
private theorem factFJ454PYP4TA5 : T1Space (spEQNSUITTPQ3T) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGHJ35AVB2T26 Shared01.factX2WFOQR5ELSD («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem factRAGXEPMITTGF : TopologyByExample.UniqueSequentialLimitsSpace (spEQNSUITTPQ3T) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPIQO4636ZW4P Shared01.factPZ7GMFCQFJTM («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact4PPXINBEKGNV : TopologyByExample.KCSpace (spEQNSUITTPQ3T) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factNL3GGITARWCD Shared01.fact57GCC743HJQ2 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem factGPUQDA25DLGQ : TopologyByExample.KCSquare (spEQNSUITTPQ3T) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factUZUPQGS4L77P Shared01.fact2BH6GXJHCAF3 («conditional_rule.sum-kc-square» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem factGEZQ3KSIOLIP : ¬(T2Space (spEQNSUITTPQ3T)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAUNEO7H5X6DT («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem factGP7TOPRGSUUY : ¬(CompactSpace (spEQNSUITTPQ3T)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDIJYPGFYCIOQ («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem factSITJSLRAVVPF : CountablyCompactSpace TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.countablyCompactSpace
private theorem factEAO6A2T7Y3OF : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factXWL4VDCORLLL (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
private theorem factJCXXI3NIT7UE : CountablyCompactSpace (spEQNSUITTPQ3T) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSITJSLRAVVPF factEAO6A2T7Y3OF («conditional_rule.sum-countably-compact» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem fact5ZNBHJSJEMVJ : ¬(TopologyByExample.AnticompactSpace (spEQNSUITTPQ3T)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCPQ72SXFAZY2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem factMN3SIADT27RA : ¬(LocallyCompactSpace (spEQNSUITTPQ3T)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFFLK5HHDBS4O («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem factXYPSP7I5HUNY : TopologyByExample.CoherentSpace (spEQNSUITTPQ3T) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factRSZ3PSVCYPRG Shared01.fact625UULXUUVFE («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem factK2BI65EEUKRD : ¬(SequentialSpace (spEQNSUITTPQ3T)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factE47HW5CI64XI («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem factONSOIDKJHHLV : ¬(FrechetUrysohnSpace (spEQNSUITTPQ3T)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact27EM4EJ52ASY («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem factQPU7DEESRYC7 : ¬(FirstCountableTopology (spEQNSUITTPQ3T)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factP526IPBTSXMQ («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem factZNMZBVN2IQ2J : TopologyByExample.SequentiallyDiscreteSpace (spEQNSUITTPQ3T) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factNCJO5O2CU4US Shared01.fact5TZXO4HW4DPB («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem factPFIRTJ6AUJRY : ¬(TopologyByExample.CountablyTightSpace (spEQNSUITTPQ3T)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEXZYSPJ6T2TG («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleNovak.Space)) (Y := (Ultrafilter ℕ)))
private theorem factNLJVUWBVCADI : T1Space (spBAHDQL6EBZXT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKCYQ4WTUEYT4 Shared01.factX2WFOQR5ELSD («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact7L7XEBLYA6P3 : TopologyByExample.UniqueSequentialLimitsSpace (spBAHDQL6EBZXT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAEYMOCXPFME2 Shared01.factPZ7GMFCQFJTM («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact357A27JKRQRA : TopologyByExample.KCSpace (spBAHDQL6EBZXT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVK3MIINR3FXC Shared01.fact57GCC743HJQ2 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact3PVCX2CCNVUD : TopologyByExample.KCSquare (spBAHDQL6EBZXT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factH62Z5X4K22PA Shared01.fact2BH6GXJHCAF3 («conditional_rule.sum-kc-square» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem factDUK2GI7RCGOS : T2Space (spBAHDQL6EBZXT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factK2ZAVYZX2ZNH Shared01.factTDGYNQBOV3Q7 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem factHGT7OALUVIFU : ¬(CompactSpace (spBAHDQL6EBZXT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factB3NRUSPI5VWI («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem factCHTNC2CZACPT : ¬(CountablyCompactSpace (spBAHDQL6EBZXT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factOWQSMVHRJSY4 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem factOGBMT3NDZCRI : ¬(TopologyByExample.AnticompactSpace (spBAHDQL6EBZXT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCPQ72SXFAZY2 («conditional_rule.sum-anticompact» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem fact665JYPHJGO32 : ¬(LocallyCompactSpace (spBAHDQL6EBZXT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factR2S2EH7QEQIL («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem factK7DIVBGCTLI3 : TopologyByExample.CoherentSpace (spBAHDQL6EBZXT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVHXH2DADU2UA Shared01.fact625UULXUUVFE («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem factMJHKB4BESRJQ : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factFGLCU23ZVHX6 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
private theorem factCR55KR2CPQPJ : ¬(DiscreteTopology TopologyByExample.MisraE0) :=
  propLogicHSOW4744KAQM _ _ factMJHKB4BESRJQ (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MisraE0)))
private theorem fact4TPGPNCHPNAV : ¬(SequentialSpace TopologyByExample.MisraE0) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared01.factTTBLEUH3HN7G factCR55KR2CPQPJ (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MisraE0)))
private theorem factRM5SWVCPQHJV : ¬(SequentialSpace (spBAHDQL6EBZXT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact4TPGPNCHPNAV («conditional_rule.sum-sequential» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem factSIKUXF63L4KE : ¬(FrechetUrysohnSpace TopologyByExample.MisraE0) :=
  propLogic7P4VMALEVM6E _ _ _ Shared01.factTTBLEUH3HN7G factCR55KR2CPQPJ (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact5OS2YJCTINO4 : ¬(FrechetUrysohnSpace (spBAHDQL6EBZXT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSIKUXF63L4KE («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem factMZKAN66ZIP57 : ¬(FirstCountableTopology TopologyByExample.MisraE0) :=
  propLogic2I2ZZXXGPT5M _ _ _ _ Shared01.factPFYMA7LE35VW Shared01.factKCYQ4WTUEYT4 factCR55KR2CPQPJ (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraE0)))
private theorem factTOLMWGNQS543 : ¬(FirstCountableTopology (spBAHDQL6EBZXT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factMZKAN66ZIP57 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem factFXZDWX2PSS3F : TopologyByExample.SequentiallyDiscreteSpace (spBAHDQL6EBZXT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTTBLEUH3HN7G Shared01.fact5TZXO4HW4DPB («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
private theorem factCIDZT3NMUJY4 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MisraE0) :=
  propLogicWPS4JJWWGAEQ _ _ _ _ Shared01.factKCYQ4WTUEYT4 Shared01.factPFYMA7LE35VW factCR55KR2CPQPJ (fun _ _ _ ↦ «conditional_rule.countable-tightness-t1-p-space-implies-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact2SP7FM7G3TLL : ¬(TopologyByExample.CountablyTightSpace (spBAHDQL6EBZXT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCIDZT3NMUJY4 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.MisraE0)) (Y := (Ultrafilter ℕ)))
-- 000000000111101: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(CountablyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (SequentialSpace TopologyByExample.HofmannLawsonSpace) ∧ (FrechetUrysohnSpace TopologyByExample.HofmannLawsonSpace) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.HofmannLawsonSpace) := ⟨factQ5S6R6RD32EF, fact4DTNB6KCGW6N, fact6QQX7EKXSRIC, fact6AIDYOMCHKFQ, factMJDQU5STL57C, fact3F2QRVIXPHI6, factXBUZWPNXEV3P, factSZ7OLN3XBHTJ, factO2FHKD4AA63Y, factSEK7DCHYZQN3, factHVTWN3R3ZYLC, fact4V4QCFHHWY6H, fact6BN2BQ6FRNNX, factOCGCXVPAHXOQ, factEUV5GCLF22MW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (24064 : Nat).testBit i.val) :=
  Core.mk_realises 24064 (dec_false factQ5S6R6RD32EF) (dec_false fact4DTNB6KCGW6N) (dec_false fact6QQX7EKXSRIC) (dec_false fact6AIDYOMCHKFQ) (dec_false factMJDQU5STL57C) (dec_false fact3F2QRVIXPHI6) (dec_false factXBUZWPNXEV3P) (dec_false factSZ7OLN3XBHTJ) (dec_false factO2FHKD4AA63Y) (dec_true factSEK7DCHYZQN3) (dec_true factHVTWN3R3ZYLC) (dec_true fact4V4QCFHHWY6H) (dec_true fact6BN2BQ6FRNNX) (dec_false factOCGCXVPAHXOQ) (dec_true factEUV5GCLF22MW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24064 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, realises9⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.HofmannLawsonSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.HofmannLawsonSpace), inferInstance, ?_⟩
    exact Core.mk_realises 24064 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factQ5S6R6RD32EF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr fact4DTNB6KCGW6N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact6QQX7EKXSRIC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact6AIDYOMCHKFQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factMJDQU5STL57C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr fact3F2QRVIXPHI6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factXBUZWPNXEV3P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factSZ7OLN3XBHTJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factO2FHKD4AA63Y)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factSEK7DCHYZQN3)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factHVTWN3R3ZYLC)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact4V4QCFHHWY6H)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr fact6BN2BQ6FRNNX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factOCGCXVPAHXOQ)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factEUV5GCLF22MW))
-- 000000101111001: sum(fort-two-to-c, omega-one-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (CountablyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) := ⟨factTNIUWRUOTNLS, factTLFKTXWNAZP2, factWN45MZU5RLO6, factMUVP6UVWR5MU, factKPOMXTYUFELY, factGWMNTMJ4LSQI, factUNK52N7ZWND2, factAWKFNUH4P7ND, factSNVPVIO4QWYY, factP5OTSZQKVHN5, factP73QPDFETM3F, fact44ANGRCQLISE, factRLFA5RXMFTJA, factWQHRL7TWIEI6, factLX3XS52J6C4Q⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) = (fun i ↦ (20288 : Nat).testBit i.val) :=
  Core.mk_realises 20288 (dec_false factTNIUWRUOTNLS) (dec_false factTLFKTXWNAZP2) (dec_false factWN45MZU5RLO6) (dec_false factMUVP6UVWR5MU) (dec_false factKPOMXTYUFELY) (dec_false factGWMNTMJ4LSQI) (dec_true factUNK52N7ZWND2) (dec_false factAWKFNUH4P7ND) (dec_true factSNVPVIO4QWYY) (dec_true factP5OTSZQKVHN5) (dec_true factP73QPDFETM3F) (dec_true fact44ANGRCQLISE) (dec_false factRLFA5RXMFTJA) (dec_false factWQHRL7TWIEI6) (dec_true factLX3XS52J6C4Q)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20288 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, realises41⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)), inferInstance, ?_⟩
    exact Core.mk_realises 20288 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr factTNIUWRUOTNLS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factTLFKTXWNAZP2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factWN45MZU5RLO6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factMUVP6UVWR5MU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factKPOMXTYUFELY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factGWMNTMJ4LSQI)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factUNK52N7ZWND2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factAWKFNUH4P7ND)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factSNVPVIO4QWYY)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factP5OTSZQKVHN5)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factP73QPDFETM3F)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact44ANGRCQLISE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factRLFA5RXMFTJA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factWQHRL7TWIEI6)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factLX3XS52J6C4Q))
-- 000000101111101: omega-one-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (CountablyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (SequentialSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) := ⟨Shared01.factDO5G524BZ4VD, Shared01.factIKS5MV7HVZDO, Shared01.factTMNDRSSQHIMN, Shared01.fact3E6TB4AAGXST, Shared01.factUNAOKARXPV7A, Shared01.fact7DEGA3BRQ3NN, Shared01.factRSHESHJG2S35, factGY6QZNWZHYL5, Shared01.fact3MYQSE7MGCP2, Shared01.factU3NLG4FL45GI, Shared01.factI2FH2C232DET, factCEEVAAK4FYTD, factKXXBP4UJCMTP, factTTB3NHTFQSBI, Shared01.factOQB4GJUDLABA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = (fun i ↦ (24384 : Nat).testBit i.val) :=
  Core.mk_realises 24384 (dec_false Shared01.factDO5G524BZ4VD) (dec_false Shared01.factIKS5MV7HVZDO) (dec_false Shared01.factTMNDRSSQHIMN) (dec_false Shared01.fact3E6TB4AAGXST) (dec_false Shared01.factUNAOKARXPV7A) (dec_false Shared01.fact7DEGA3BRQ3NN) (dec_true Shared01.factRSHESHJG2S35) (dec_false factGY6QZNWZHYL5) (dec_true Shared01.fact3MYQSE7MGCP2) (dec_true Shared01.factU3NLG4FL45GI) (dec_true Shared01.factI2FH2C232DET) (dec_true factCEEVAAK4FYTD) (dec_true factKXXBP4UJCMTP) (dec_false factTTB3NHTFQSBI) (dec_true Shared01.factOQB4GJUDLABA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24384 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ClosedExtension TopologyByExample.OmegaOne), inferInstance, realises42⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne), inferInstance, ?_⟩
    exact Core.mk_realises 24384 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared01.factDO5G524BZ4VD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.factIKS5MV7HVZDO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.factTMNDRSSQHIMN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.fact3E6TB4AAGXST)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.factUNAOKARXPV7A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact7DEGA3BRQ3NN)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factRSHESHJG2S35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factGY6QZNWZHYL5)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact3MYQSE7MGCP2)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factU3NLG4FL45GI)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.factI2FH2C232DET)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factCEEVAAK4FYTD)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factKXXBP4UJCMTP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factTTB3NHTFQSBI)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.factOQB4GJUDLABA))
-- 000001101111001: sum(either-or, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) := ⟨fact4W5LQPJFZEWF, factJQOGZQMO3YGH, factAYIODAIQVDU6, fact3G4KMMNQTDSU, fact5QRR6KEOHCOX, factKBPX6GZDBBWK, factO4PRE43MEP2B, fact2N4IYJ5GHAEO, factDPXBS35TX4SS, factIB6OEJASV55F, factZ2655Z7AILJQ, factXIVOJG24G2LC, factMXDUWUSG3PLI, factUX5CD6FWCM2T, factBZD3GGTYGVES⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (20320 : Nat).testBit i.val) :=
  Core.mk_realises 20320 (dec_false fact4W5LQPJFZEWF) (dec_false factJQOGZQMO3YGH) (dec_false factAYIODAIQVDU6) (dec_false fact3G4KMMNQTDSU) (dec_false fact5QRR6KEOHCOX) (dec_true factKBPX6GZDBBWK) (dec_true factO4PRE43MEP2B) (dec_false fact2N4IYJ5GHAEO) (dec_true factDPXBS35TX4SS) (dec_true factIB6OEJASV55F) (dec_true factZ2655Z7AILJQ) (dec_true factXIVOJG24G2LC) (dec_false factMXDUWUSG3PLI) (dec_false factUX5CD6FWCM2T) (dec_true factBZD3GGTYGVES)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20320 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, realises63⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 20320 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr fact4W5LQPJFZEWF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factJQOGZQMO3YGH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factAYIODAIQVDU6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact3G4KMMNQTDSU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr fact5QRR6KEOHCOX)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factKBPX6GZDBBWK)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factO4PRE43MEP2B)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact2N4IYJ5GHAEO)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factDPXBS35TX4SS)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factIB6OEJASV55F)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factZ2655Z7AILJQ)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr factXIVOJG24G2LC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factMXDUWUSG3PLI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factUX5CD6FWCM2T)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factBZD3GGTYGVES))
-- 000001101111101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSquare (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologyByExample.AnticompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared01.factBHNYYG5N7UCP, Shared01.fact64ZEVVSTLOJK, Shared01.factURANLNUFDOJQ, Shared01.factKAZ5PXFJ76WG, Shared01.factQU4HUOPJXPIE, Shared01.factCWQN66X35RGP, Shared01.fact5BE3QQSJYVQQ, Shared01.factZNUEUXGT7P3M, Shared01.factBZMFL7VBRMKF, Shared01.factFH7UPCXXE4IB, factXALJ3UCS54XK, fact5CYEVUA4MEYJ, factO6DBYFBTQIVR, Shared01.factMJ55B2HGRV27, Shared01.fact4MXIWDIUEE4V⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (24416 : Nat).testBit i.val) :=
  Core.mk_realises 24416 (dec_false Shared01.factBHNYYG5N7UCP) (dec_false Shared01.fact64ZEVVSTLOJK) (dec_false Shared01.factURANLNUFDOJQ) (dec_false Shared01.factKAZ5PXFJ76WG) (dec_false Shared01.factQU4HUOPJXPIE) (dec_true Shared01.factCWQN66X35RGP) (dec_true Shared01.fact5BE3QQSJYVQQ) (dec_false Shared01.factZNUEUXGT7P3M) (dec_true Shared01.factBZMFL7VBRMKF) (dec_true Shared01.factFH7UPCXXE4IB) (dec_true factXALJ3UCS54XK) (dec_true fact5CYEVUA4MEYJ) (dec_true factO6DBYFBTQIVR) (dec_false Shared01.factMJ55B2HGRV27) (dec_true Shared01.fact4MXIWDIUEE4V)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24416 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, realises64⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, ?_⟩
    exact Core.mk_realises 24416 (dec_false ((not_congr (TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph)).mpr Shared01.factBHNYYG5N7UCP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact64ZEVVSTLOJK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.factURANLNUFDOJQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.factKAZ5PXFJ76WG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.factQU4HUOPJXPIE)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.factCWQN66X35RGP)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact5BE3QQSJYVQQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factZNUEUXGT7P3M)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factBZMFL7VBRMKF)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factFH7UPCXXE4IB)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factXALJ3UCS54XK)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact5CYEVUA4MEYJ)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr factO6DBYFBTQIVR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.factMJ55B2HGRV27)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.fact4MXIWDIUEE4V))
-- 100001100111001: sum(coherent-fan, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (T1Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CountablyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (FrechetUrysohnSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))) := ⟨factJXX6YKTFWBHU, factDXL74GHQCFX4, fact7XQL7DCRYG7A, fact47HYME7UHNOD, factSDLADSX4Q73Z, factQS6WK2S4UTRD, factKQLV2R3TMXTX, factQBC7GUTL7VWR, factFJPDVYVYM654, factHJ3TOT2XRVPU, factA2YYKT3353GD, fact6D3QK3NOHDLZ, factVH7N6NXSO3QV, factJHPXLTRZY5Z7, factW5VYGTHVTD7G⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (20065 : Nat).testBit i.val) :=
  Core.mk_realises 20065 (dec_true factJXX6YKTFWBHU) (dec_false factDXL74GHQCFX4) (dec_false fact7XQL7DCRYG7A) (dec_false fact47HYME7UHNOD) (dec_false factSDLADSX4Q73Z) (dec_true factQS6WK2S4UTRD) (dec_true factKQLV2R3TMXTX) (dec_false factQBC7GUTL7VWR) (dec_false factFJPDVYVYM654) (dec_true factHJ3TOT2XRVPU) (dec_true factA2YYKT3353GD) (dec_true fact6D3QK3NOHDLZ) (dec_false factVH7N6NXSO3QV) (dec_false factJHPXLTRZY5Z7) (dec_true factW5VYGTHVTD7G)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (20065 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, realises114⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CoherentFan) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ?_⟩
    exact Core.mk_realises 20065 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factJXX6YKTFWBHU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr factDXL74GHQCFX4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr fact7XQL7DCRYG7A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr fact47HYME7UHNOD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factSDLADSX4Q73Z)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factQS6WK2S4UTRD)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factKQLV2R3TMXTX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factQBC7GUTL7VWR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factFJPDVYVYM654)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factHJ3TOT2XRVPU)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr factA2YYKT3353GD)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr fact6D3QK3NOHDLZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factVH7N6NXSO3QV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factJHPXLTRZY5Z7)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factW5VYGTHVTD7G))
-- 100001100111101: coherent-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (T1Space TopologyByExample.CoherentFan) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CoherentFan)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.CoherentFan)) ∧ (¬(T2Space TopologyByExample.CoherentFan)) ∧ (CompactSpace TopologyByExample.CoherentFan) ∧ (CountablyCompactSpace TopologyByExample.CoherentFan) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.CoherentFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.CoherentFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CoherentFan) ∧ (SequentialSpace TopologyByExample.CoherentFan) ∧ (FrechetUrysohnSpace TopologyByExample.CoherentFan) ∧ (FirstCountableTopology TopologyByExample.CoherentFan) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoherentFan)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CoherentFan) := ⟨Shared01.factKHL7KR6KH3NS, Shared01.factAKGXPRAXDWCG, Shared01.factW2OBOCUGCZ37, Shared01.factFSVCNR6TH5C4, Shared01.factJ3BKGGOMDT6E, Shared01.fact64GUNWZ5QLYI, Shared01.factMBCZSGOIIIFH, Shared01.factLURCMJL3IGL5, Shared01.fact7QEVOXDSKFCP, Shared01.factDBFPBHBWNY2Z, Shared01.fact42QTYMPYIJMW, Shared01.factA7V66IHYQSDG, Shared01.factPAF2CRPVSRU4, Shared01.factYC2BHW4DENLD, Shared01.factSO5ZIGTEFCC2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow (TopologyByExample.CoherentFan) = (fun i ↦ (24161 : Nat).testBit i.val) :=
  Core.mk_realises 24161 (dec_true Shared01.factKHL7KR6KH3NS) (dec_false Shared01.factAKGXPRAXDWCG) (dec_false Shared01.factW2OBOCUGCZ37) (dec_false Shared01.factFSVCNR6TH5C4) (dec_false Shared01.factJ3BKGGOMDT6E) (dec_true Shared01.fact64GUNWZ5QLYI) (dec_true Shared01.factMBCZSGOIIIFH) (dec_false Shared01.factLURCMJL3IGL5) (dec_false Shared01.fact7QEVOXDSKFCP) (dec_true Shared01.factDBFPBHBWNY2Z) (dec_true Shared01.fact42QTYMPYIJMW) (dec_true Shared01.factA7V66IHYQSDG) (dec_true Shared01.factPAF2CRPVSRU4) (dec_false Shared01.factYC2BHW4DENLD) (dec_true Shared01.factSO5ZIGTEFCC2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (24161 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CoherentFan), inferInstance, realises115⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CoherentFan)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CoherentFan), inferInstance, ?_⟩
    exact Core.mk_realises 24161 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.factKHL7KR6KH3NS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph)).mpr Shared01.factAKGXPRAXDWCG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr Shared01.factW2OBOCUGCZ37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr Shared01.factFSVCNR6TH5C4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.factJ3BKGGOMDT6E)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact64GUNWZ5QLYI)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factMBCZSGOIIIFH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factLURCMJL3IGL5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact7QEVOXDSKFCP)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factDBFPBHBWNY2Z)) (dec_true ((TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph).mpr Shared01.fact42QTYMPYIJMW)) (dec_true ((TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph).mpr Shared01.factA7V66IHYQSDG)) (dec_true ((TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph).mpr Shared01.factPAF2CRPVSRU4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr Shared01.factYC2BHW4DENLD)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr Shared01.factSO5ZIGTEFCC2))
-- 110001101000000: omega-one-plus-one-doubled-endpoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (T1Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(T2Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (CompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (CountablyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (LocallyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(SequentialSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(FirstCountableTopology TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint)) := ⟨factL35JJAM4HYCP, fact4GREVELIVCW6, factBRUQDL2CIDLI, factYDFQKV6HBC3H, factTUNY76634KLG, fact3E263IWKZRAY, factXVIIU56OKHO6, factM6WGMPPH65MR, factEF2ZRY3UVZFD, factVCX63XY7RWDH, fact4ZH25WFSDC5X, factPHH7N63HJQWA, factTPW23OEYPWKF, factS4AJRIXSGFJG, fact3JZWC4A2R5DE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow (TopologyByExample.OmegaOnePlusOneDoubledEndpoint) = (fun i ↦ (355 : Nat).testBit i.val) :=
  Core.mk_realises 355 (dec_true factL35JJAM4HYCP) (dec_true fact4GREVELIVCW6) (dec_false factBRUQDL2CIDLI) (dec_false factYDFQKV6HBC3H) (dec_false factTUNY76634KLG) (dec_true fact3E263IWKZRAY) (dec_true factXVIIU56OKHO6) (dec_false factM6WGMPPH65MR) (dec_true factEF2ZRY3UVZFD) (dec_false factVCX63XY7RWDH) (dec_false fact4ZH25WFSDC5X) (dec_false factPHH7N63HJQWA) (dec_false factTPW23OEYPWKF) (dec_false factS4AJRIXSGFJG) (dec_false fact3JZWC4A2R5DE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (355 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OmegaOnePlusOneDoubledEndpoint), inferInstance, realises152⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OmegaOnePlusOneDoubledEndpoint)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OmegaOnePlusOneDoubledEndpoint), inferInstance, ?_⟩
    exact Core.mk_realises 355 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factL35JJAM4HYCP)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact4GREVELIVCW6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph)).mpr factBRUQDL2CIDLI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factYDFQKV6HBC3H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factTUNY76634KLG)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact3E263IWKZRAY)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factXVIIU56OKHO6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factM6WGMPPH65MR)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr factEF2ZRY3UVZFD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph)).mpr factVCX63XY7RWDH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr fact4ZH25WFSDC5X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factPHH7N63HJQWA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factTPW23OEYPWKF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factS4AJRIXSGFJG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact3JZWC4A2R5DE))
-- 111001100100001: compact-injective-mad
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (T1Space TopologyByExample.InjectiveMAD.Compactification) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.InjectiveMAD.Compactification) ∧ (TopologyByExample.KCSpace TopologyByExample.InjectiveMAD.Compactification) ∧ (¬(TopologyByExample.KCSquare TopologyByExample.InjectiveMAD.Compactification)) ∧ (¬(T2Space TopologyByExample.InjectiveMAD.Compactification)) ∧ (CompactSpace TopologyByExample.InjectiveMAD.Compactification) ∧ (CountablyCompactSpace TopologyByExample.InjectiveMAD.Compactification) ∧ (¬(TopologyByExample.AnticompactSpace TopologyByExample.InjectiveMAD.Compactification)) ∧ (¬(LocallyCompactSpace TopologyByExample.InjectiveMAD.Compactification)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.InjectiveMAD.Compactification) ∧ (¬(SequentialSpace TopologyByExample.InjectiveMAD.Compactification)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.InjectiveMAD.Compactification)) ∧ (¬(FirstCountableTopology TopologyByExample.InjectiveMAD.Compactification)) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.InjectiveMAD.Compactification)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.InjectiveMAD.Compactification) := ⟨factCBS7RXPM2FMD, factOAJ55SRWUYT7, factWIK7QA4JNICR, factCKWEKWVKDCRA, factQOXMBCN3JVDW, factQCZWQTSUGCKP, fact5HWGQLTZ6BEX, factTX2PFVHBUDCX, factHLNBGYZQI6AC, factA35AHPLCIVKR, factJZBMDWGJE5FV, factWKSW6G72X4RF, factCW7DBNYN7DC4, factJ5D6S47NLZDZ, factLJ3VMJFYBT67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (TopologyByExample.InjectiveMAD.Compactification) = (fun i ↦ (16999 : Nat).testBit i.val) :=
  Core.mk_realises 16999 (dec_true factCBS7RXPM2FMD) (dec_true factOAJ55SRWUYT7) (dec_true factWIK7QA4JNICR) (dec_false factCKWEKWVKDCRA) (dec_false factQOXMBCN3JVDW) (dec_true factQCZWQTSUGCKP) (dec_true fact5HWGQLTZ6BEX) (dec_false factTX2PFVHBUDCX) (dec_false factHLNBGYZQI6AC) (dec_true factA35AHPLCIVKR) (dec_false factJZBMDWGJE5FV) (dec_false factWKSW6G72X4RF) (dec_false factCW7DBNYN7DC4) (dec_false factJ5D6S47NLZDZ) (dec_true factLJ3VMJFYBT67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (16999 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.InjectiveMAD.Compactification), inferInstance, realises167⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.InjectiveMAD.Compactification)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.InjectiveMAD.Compactification), inferInstance, ?_⟩
    exact Core.mk_realises 16999 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factCBS7RXPM2FMD)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factOAJ55SRWUYT7)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factWIK7QA4JNICR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph)).mpr factCKWEKWVKDCRA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factQOXMBCN3JVDW)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factQCZWQTSUGCKP)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr fact5HWGQLTZ6BEX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factTX2PFVHBUDCX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factHLNBGYZQI6AC)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factA35AHPLCIVKR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factJZBMDWGJE5FV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factWKSW6G72X4RF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factCW7DBNYN7DC4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph)).mpr factJ5D6S47NLZDZ)) (dec_true ((TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph).mpr factLJ3VMJFYBT67))
-- 111100000100010: sum(cocountable-reals, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)))) := ⟨factXJQMUFUPMMA3, factUUTPA7XNNEES, factTQTBQH4Z4OVM, factIO5JSZTRKCV3, factRHEGQ4VLI7HJ, factFYOEJ3PLGDDN, factIADFNA4ZUQU5, factRONXHIBWZ2L3, factRWHE7J73UOPW, factBR6CCZXE3YNR, factXIOEKXW7IJYB, factXMOKBTIBF3LG, factM364NEUGNDQK, factI4YNMQ2EBIPE, fact4D7QAXIION5H⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8719 : Nat).testBit i.val) :=
  Core.mk_realises 8719 (dec_true factXJQMUFUPMMA3) (dec_true factUUTPA7XNNEES) (dec_true factTQTBQH4Z4OVM) (dec_true factIO5JSZTRKCV3) (dec_false factRHEGQ4VLI7HJ) (dec_false factFYOEJ3PLGDDN) (dec_false factIADFNA4ZUQU5) (dec_false factRONXHIBWZ2L3) (dec_false factRWHE7J73UOPW) (dec_true factBR6CCZXE3YNR) (dec_false factXIOEKXW7IJYB) (dec_false factXMOKBTIBF3LG) (dec_false factM364NEUGNDQK) (dec_true factI4YNMQ2EBIPE) (dec_false fact4D7QAXIION5H)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8719 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, realises173⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CocountableTopology ℝ) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8719 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factXJQMUFUPMMA3)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factUUTPA7XNNEES)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr factTQTBQH4Z4OVM)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factIO5JSZTRKCV3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factRHEGQ4VLI7HJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factFYOEJ3PLGDDN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factIADFNA4ZUQU5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factRONXHIBWZ2L3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factRWHE7J73UOPW)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factBR6CCZXE3YNR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factXIOEKXW7IJYB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factXMOKBTIBF3LG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factM364NEUGNDQK)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factI4YNMQ2EBIPE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact4D7QAXIION5H))
-- 111100100100010: sum(double-novak, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (T1Space ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (¬(T2Space ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (CountablyCompactSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)))) := ⟨factFJ454PYP4TA5, factRAGXEPMITTGF, fact4PPXINBEKGNV, factGPUQDA25DLGQ, factGEZQ3KSIOLIP, factGP7TOPRGSUUY, factJCXXI3NIT7UE, fact5ZNBHJSJEMVJ, factMN3SIADT27RA, factXYPSP7I5HUNY, factK2BI65EEUKRD, factONSOIDKJHHLV, factQPU7DEESRYC7, factZNMZBVN2IQ2J, factPFIRTJ6AUJRY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8783 : Nat).testBit i.val) :=
  Core.mk_realises 8783 (dec_true factFJ454PYP4TA5) (dec_true factRAGXEPMITTGF) (dec_true fact4PPXINBEKGNV) (dec_true factGPUQDA25DLGQ) (dec_false factGEZQ3KSIOLIP) (dec_false factGP7TOPRGSUUY) (dec_true factJCXXI3NIT7UE) (dec_false fact5ZNBHJSJEMVJ) (dec_false factMN3SIADT27RA) (dec_true factXYPSP7I5HUNY) (dec_false factK2BI65EEUKRD) (dec_false factONSOIDKJHHLV) (dec_false factQPU7DEESRYC7) (dec_true factZNMZBVN2IQ2J) (dec_false factPFIRTJ6AUJRY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8783 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)), inferInstance, realises180⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.DoubleNovak.Space) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8783 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factFJ454PYP4TA5)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr factRAGXEPMITTGF)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact4PPXINBEKGNV)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr factGPUQDA25DLGQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr factGEZQ3KSIOLIP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factGP7TOPRGSUUY)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factJCXXI3NIT7UE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr fact5ZNBHJSJEMVJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr factMN3SIADT27RA)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factXYPSP7I5HUNY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factK2BI65EEUKRD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr factONSOIDKJHHLV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factQPU7DEESRYC7)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factZNMZBVN2IQ2J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr factPFIRTJ6AUJRY))
-- 111100110100010: double-novak
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (T1Space TopologyByExample.DoubleNovak.Space) ∧ (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleNovak.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleNovak.Space) ∧ (TopologyByExample.KCSquare TopologyByExample.DoubleNovak.Space) ∧ (¬(T2Space TopologyByExample.DoubleNovak.Space)) ∧ (¬(CompactSpace TopologyByExample.DoubleNovak.Space)) ∧ (CountablyCompactSpace TopologyByExample.DoubleNovak.Space) ∧ (TopologyByExample.AnticompactSpace TopologyByExample.DoubleNovak.Space) ∧ (¬(LocallyCompactSpace TopologyByExample.DoubleNovak.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleNovak.Space) ∧ (¬(SequentialSpace TopologyByExample.DoubleNovak.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.DoubleNovak.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.DoubleNovak.Space)) ∧ (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleNovak.Space) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleNovak.Space)) := ⟨Shared01.factGHJ35AVB2T26, Shared01.factPIQO4636ZW4P, Shared01.factNL3GGITARWCD, Shared01.factUZUPQGS4L77P, Shared01.factAUNEO7H5X6DT, Shared01.factDIJYPGFYCIOQ, factSITJSLRAVVPF, Shared01.factBXZOLCVQPEGA, Shared01.factFFLK5HHDBS4O, Shared01.factRSZ3PSVCYPRG, Shared01.factE47HW5CI64XI, Shared01.fact27EM4EJ52ASY, Shared01.factP526IPBTSXMQ, Shared01.factNCJO5O2CU4US, Shared01.factEXZYSPJ6T2TG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow (TopologyByExample.DoubleNovak.Space) = (fun i ↦ (8911 : Nat).testBit i.val) :=
  Core.mk_realises 8911 (dec_true Shared01.factGHJ35AVB2T26) (dec_true Shared01.factPIQO4636ZW4P) (dec_true Shared01.factNL3GGITARWCD) (dec_true Shared01.factUZUPQGS4L77P) (dec_false Shared01.factAUNEO7H5X6DT) (dec_false Shared01.factDIJYPGFYCIOQ) (dec_true factSITJSLRAVVPF) (dec_true Shared01.factBXZOLCVQPEGA) (dec_false Shared01.factFFLK5HHDBS4O) (dec_true Shared01.factRSZ3PSVCYPRG) (dec_false Shared01.factE47HW5CI64XI) (dec_false Shared01.fact27EM4EJ52ASY) (dec_false Shared01.factP526IPBTSXMQ) (dec_true Shared01.factNCJO5O2CU4US) (dec_false Shared01.factEXZYSPJ6T2TG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8911 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.DoubleNovak.Space), inferInstance, realises183⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.DoubleNovak.Space)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.DoubleNovak.Space), inferInstance, ?_⟩
    exact Core.mk_realises 8911 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.factGHJ35AVB2T26)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.factPIQO4636ZW4P)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.factNL3GGITARWCD)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared01.factUZUPQGS4L77P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph)).mpr Shared01.factAUNEO7H5X6DT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factDIJYPGFYCIOQ)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factSITJSLRAVVPF)) (dec_true ((TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factBXZOLCVQPEGA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factFFLK5HHDBS4O)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.factRSZ3PSVCYPRG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared01.factE47HW5CI64XI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact27EM4EJ52ASY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.factP526IPBTSXMQ)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared01.factNCJO5O2CU4US)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared01.factEXZYSPJ6T2TG))
-- 111110000100010: sum(misra-e0, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (T1Space ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.KCSquare ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (T2Space ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (¬(SequentialSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)))) := ⟨factNLJVUWBVCADI, fact7L7XEBLYA6P3, fact357A27JKRQRA, fact3PVCX2CCNVUD, factDUK2GI7RCGOS, factHGT7OALUVIFU, factCHTNC2CZACPT, factOGBMT3NDZCRI, fact665JYPHJGO32, factK7DIVBGCTLI3, factRM5SWVCPQHJV, fact5OS2YJCTINO4, factTOLMWGNQS543, factFXZDWX2PSS3F, fact2SP7FM7G3TLL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (8735 : Nat).testBit i.val) :=
  Core.mk_realises 8735 (dec_true factNLJVUWBVCADI) (dec_true fact7L7XEBLYA6P3) (dec_true fact357A27JKRQRA) (dec_true fact3PVCX2CCNVUD) (dec_true factDUK2GI7RCGOS) (dec_false factHGT7OALUVIFU) (dec_false factCHTNC2CZACPT) (dec_false factOGBMT3NDZCRI) (dec_false fact665JYPHJGO32) (dec_true factK7DIVBGCTLI3) (dec_false factRM5SWVCPQHJV) (dec_false fact5OS2YJCTINO4) (dec_false factTOLMWGNQS543) (dec_true factFXZDWX2PSS3F) (dec_false fact2SP7FM7G3TLL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (8735 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)), inferInstance, realises187⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ))).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.MisraE0) ⊕ (Ultrafilter ℕ)), inferInstance, ?_⟩
    exact Core.mk_realises 8735 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr factNLJVUWBVCADI)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr fact7L7XEBLYA6P3)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr fact357A27JKRQRA)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr fact3PVCX2CCNVUD)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr factDUK2GI7RCGOS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph)).mpr factHGT7OALUVIFU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph)).mpr factCHTNC2CZACPT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr factOGBMT3NDZCRI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph)).mpr fact665JYPHJGO32)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr factK7DIVBGCTLI3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr factRM5SWVCPQHJV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr fact5OS2YJCTINO4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr factTOLMWGNQS543)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr factFXZDWX2PSS3F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr fact2SP7FM7G3TLL))
-- 111111101100010: stone-cech-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (T1Space (Ultrafilter ℕ)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace (Ultrafilter ℕ)) ∧ (TopologyByExample.KCSpace (Ultrafilter ℕ)) ∧ (TopologyByExample.KCSquare (Ultrafilter ℕ)) ∧ (T2Space (Ultrafilter ℕ)) ∧ (CompactSpace (Ultrafilter ℕ)) ∧ (CountablyCompactSpace (Ultrafilter ℕ)) ∧ (¬(TopologyByExample.AnticompactSpace (Ultrafilter ℕ))) ∧ (LocallyCompactSpace (Ultrafilter ℕ)) ∧ (TopologyByExample.CoherentSpace (Ultrafilter ℕ)) ∧ (¬(SequentialSpace (Ultrafilter ℕ))) ∧ (¬(FrechetUrysohnSpace (Ultrafilter ℕ))) ∧ (¬(FirstCountableTopology (Ultrafilter ℕ))) ∧ (TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ)) ∧ (¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) := ⟨Shared01.factX2WFOQR5ELSD, Shared01.factPZ7GMFCQFJTM, Shared01.fact57GCC743HJQ2, Shared01.fact2BH6GXJHCAF3, Shared01.factTDGYNQBOV3Q7, Shared01.factXWL4VDCORLLL, factEAO6A2T7Y3OF, Shared01.factCPQ72SXFAZY2, Shared01.factK2OB2TUCKQN7, Shared01.fact625UULXUUVFE, Shared01.factWFVOYKMJBGJ4, Shared01.fact3M5UMUXYE27A, Shared01.factHIL5WOU5KOZK, Shared01.fact5TZXO4HW4DPB, Shared01.factWGMODQAWHN36⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (Ultrafilter ℕ) = (fun i ↦ (9087 : Nat).testBit i.val) :=
  Core.mk_realises 9087 (dec_true Shared01.factX2WFOQR5ELSD) (dec_true Shared01.factPZ7GMFCQFJTM) (dec_true Shared01.fact57GCC743HJQ2) (dec_true Shared01.fact2BH6GXJHCAF3) (dec_true Shared01.factTDGYNQBOV3Q7) (dec_true Shared01.factXWL4VDCORLLL) (dec_true factEAO6A2T7Y3OF) (dec_false Shared01.factCPQ72SXFAZY2) (dec_true Shared01.factK2OB2TUCKQN7) (dec_true Shared01.fact625UULXUUVFE) (dec_false Shared01.factWFVOYKMJBGJ4) (dec_false Shared01.fact3M5UMUXYE27A) (dec_false Shared01.factHIL5WOU5KOZK) (dec_true Shared01.fact5TZXO4HW4DPB) (dec_false Shared01.factWGMODQAWHN36)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = (fun i ↦ (9087 : Nat).testBit i.val) := by
  first
  | exact ⟨(Ultrafilter ℕ), inferInstance, realises213⟩
  | let smallEquiv := (equivShrink.{0} (Ultrafilter ℕ)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Ultrafilter ℕ), inferInstance, ?_⟩
    exact Core.mk_realises 9087 (dec_true ((TopologyByExample.Homeomorph.t1Space_iff smallEquiv.homeomorph).mpr Shared01.factX2WFOQR5ELSD)) (dec_true ((TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff smallEquiv.homeomorph).mpr Shared01.factPZ7GMFCQFJTM)) (dec_true ((TopologyByExample.Homeomorph.kcSpace_iff smallEquiv.homeomorph).mpr Shared01.fact57GCC743HJQ2)) (dec_true ((TopologyByExample.Homeomorph.kcSquare_iff smallEquiv.homeomorph).mpr Shared01.fact2BH6GXJHCAF3)) (dec_true ((TopologyByExample.Homeomorph.t2Space_iff smallEquiv.homeomorph).mpr Shared01.factTDGYNQBOV3Q7)) (dec_true ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.factXWL4VDCORLLL)) (dec_true ((TopologyByExample.Homeomorph.countablyCompactSpace_iff smallEquiv.homeomorph).mpr factEAO6A2T7Y3OF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.anticompactSpace_iff smallEquiv.homeomorph)).mpr Shared01.factCPQ72SXFAZY2)) (dec_true ((TopologyByExample.Homeomorph.locallyCompactSpace_iff smallEquiv.homeomorph).mpr Shared01.factK2OB2TUCKQN7)) (dec_true ((TopologyByExample.Homeomorph.coherentSpace_iff smallEquiv.homeomorph).mpr Shared01.fact625UULXUUVFE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.sequentialSpace_iff smallEquiv.homeomorph)).mpr Shared01.factWFVOYKMJBGJ4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact3M5UMUXYE27A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.firstCountableTopology_iff smallEquiv.homeomorph)).mpr Shared01.factHIL5WOU5KOZK)) (dec_true ((TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff smallEquiv.homeomorph).mpr Shared01.fact5TZXO4HW4DPB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.countablyTightSpace_iff smallEquiv.homeomorph)).mpr Shared01.factWGMODQAWHN36))
end TopologyByExample.Slices.WeakSeparation.Witnesses
