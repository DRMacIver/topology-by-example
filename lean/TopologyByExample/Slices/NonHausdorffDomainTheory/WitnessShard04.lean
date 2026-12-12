/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessCore
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared00
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared01
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared02
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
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
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.Helly
import TopologyByExample.Spaces.LambdaConnectedness
import TopologyByExample.Spaces.LambdaCovering
import TopologyByExample.Spaces.LambdaLargeSubspace
public import TopologyByExample.Spaces.LambdaMetacompactness
import TopologyByExample.Spaces.LambdaPaths
public import TopologyByExample.Spaces.LambdaProfile
public import TopologyByExample.Spaces.LambdaPseudocompact
public import TopologyByExample.Spaces.LambdaRemainder
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CoordinateCardinalities
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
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
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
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
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp11 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp14 := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp15 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp22 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp30 := (TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp34 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp35 := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp38 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp39 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp40 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp41 := (TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp44 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp46 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp47 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp48 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp49 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp50 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp51 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp52 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := (TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp56 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp58 := (TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp59 := (TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp60 := (TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp61 := (TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp62 := TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)
private noncomputable abbrev sp63 := (TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp64 := (TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp65 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp66 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp67 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp68 := TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp69 := TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp70 := (TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp71 := (TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic29 _ _ _ Shared00.fact972 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp22)) :=
  propLogic29 _ _ _ Shared00.fact976 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic29 _ _ _ Shared00.fact969 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp22)) :=
  propLogic28 _ _ _ Shared00.fact386 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp22) :=
  propLogic31 _ _ _ Shared03.fact350 Shared00.fact966 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic31 _ _ _ Shared03.fact341 Shared00.fact980 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact374 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic28 _ _ _ Shared03.fact322 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact368 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact327 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact326 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact353 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact325 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic29 _ _ _ Shared00.fact961 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic28 _ _ _ Shared03.fact364 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic28 _ _ _ Shared00.fact388 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp22)) :=
  propLogic28 _ _ _ Shared03.fact354 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp22)) :=
  propLogic29 _ _ _ Shared00.fact963 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp22)) :=
  propLogic28 _ _ _ Shared03.fact359 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp22)) :=
  propLogic28 _ _ _ Shared03.fact371 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp22)) :=
  propLogic28 _ _ _ Shared01.fact447 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp22) :=
  propLogic31 _ _ _ Shared03.fact383 Shared00.fact974 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp51) :=
  propLogic49 _ _ _ Shared03.fact1360 Shared03.fact367 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact25 : T1Space (sp51) :=
  propLogic49 _ _ _ Shared03.fact1359 Shared03.fact319 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic14 _ _ _ Shared03.fact1373 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact27 : ¬(T2Space (sp51)) :=
  propLogic26 _ _ _ Shared00.fact386 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact28 : TopologyByExample.DSpace (sp51) :=
  propLogic49 _ _ _ Shared03.fact1370 Shared03.fact350 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic49 _ _ _ Shared03.fact1379 Shared03.fact341 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact374 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic26 _ _ _ Shared03.fact322 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact368 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact327 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact326 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact36 : ¬(CompactSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact353 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact37 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact325 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact38 : ¬(PrespectralSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic14 _ _ _ Shared03.fact1362 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact364 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic26 _ _ _ Shared00.fact388 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact42 : ¬(Finite (sp51)) :=
  propLogic26 _ _ _ Shared03.fact354 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact43 : ¬(Countable (sp51)) :=
  propLogic14 _ _ _ Shared03.fact1369 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact44 : ¬(FirstCountableTopology (sp51)) :=
  propLogic26 _ _ _ Shared03.fact359 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact45 : ¬(SecondCountableTopology (sp51)) :=
  propLogic26 _ _ _ Shared03.fact371 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact46 : ¬(BaireSpace (sp51)) :=
  propLogic26 _ _ _ Shared01.fact447 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact47 : T0Space (sp51) :=
  propLogic49 _ _ _ Shared03.fact1377 Shared03.fact383 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic17 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp22)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition49 : Nonempty TopologyByExample.Telophase := by
  have h102 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty TopologyByExample.SpecRealSpace := by
  have h104 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := by
  have h103 : Nonempty TopologyByExample.Telophase := condition49
  let : Nonempty TopologyByExample.Telophase := h103
  have h105 : Nonempty TopologyByExample.SpecRealSpace := condition50
  let : Nonempty TopologyByExample.SpecRealSpace := h105
  have h101 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := inferInstance
  exact h101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty (sp22) := by
  have h106 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := condition51
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := h106
  have h100 : Nonempty (sp22) := inferInstance
  exact h100
private theorem fact53 : ¬(T1Space (sp9)) :=
  have _h107 : Nonempty (sp22) := condition52
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp22)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h110 : Nonempty (sp22) := condition52
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp22)))
private theorem fact55 : ¬(T2Space (sp9)) :=
  have _h113 : Nonempty (sp22) := condition52
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp22)))
private theorem fact56 : TopologyByExample.DSpace (sp9) :=
  propLogic7 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp22)))
private theorem fact57 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic7 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp22)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic17 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp22)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic17 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp22)))
private theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic17 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp22)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic17 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp22)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic17 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp22)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic17 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp22)))
private theorem fact64 : CompactSpace (sp9) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp22)))
private theorem fact65 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic17 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp22)))
private theorem fact66 : ¬(PrespectralSpace (sp9)) :=
  propLogic17 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp22)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic17 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp22)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic17 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp22)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h142 : Nonempty (sp22) := condition52
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact70 : ¬(Finite (sp9)) :=
  propLogic17 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp22)))
private theorem fact71 : ¬(Countable (sp9)) :=
  propLogic17 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp22)))
private theorem fact72 : ¬(FirstCountableTopology (sp9)) :=
  propLogic17 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp22)))
private theorem fact73 : ¬(SecondCountableTopology (sp9)) :=
  propLogic17 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp22)))
private theorem fact74 : ¬(BaireSpace (sp9)) :=
  propLogic17 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp22)))
private theorem fact75 : T0Space (sp9) :=
  propLogic7 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp22)))
private theorem fact76 : TopologyByExample.TDSpace (sp29) :=
  propLogic7 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty (sp51) := by
  have h160 : Nonempty TopologyByExample.Telophase := condition49
  let : Nonempty TopologyByExample.Telophase := h160
  have h159 : Nonempty (sp51) := inferInstance
  exact h159
private theorem fact78 : ¬(T1Space (sp29)) :=
  have _h161 : Nonempty (sp51) := condition77
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h164 : Nonempty (sp51) := condition77
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact80 : ¬(T2Space (sp29)) :=
  have _h167 : Nonempty (sp51) := condition77
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact81 : TopologyByExample.DSpace (sp29) :=
  propLogic7 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact82 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic7 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact83 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic17 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact84 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic17 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact85 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic17 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact86 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic17 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact87 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic17 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact88 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic17 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact89 : CompactSpace (sp29) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact90 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic17 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact91 : ¬(PrespectralSpace (sp29)) :=
  propLogic17 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact92 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic17 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact93 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic17 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact94 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h196 : Nonempty (sp51) := condition77
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact95 : ¬(Finite (sp29)) :=
  propLogic17 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact96 : ¬(Countable (sp29)) :=
  propLogic17 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact97 : ¬(FirstCountableTopology (sp29)) :=
  propLogic17 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact98 : ¬(SecondCountableTopology (sp29)) :=
  propLogic17 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact99 : ¬(BaireSpace (sp29)) :=
  propLogic17 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact100 : T0Space (sp29) :=
  propLogic7 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact101 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic14 _ _ _ Shared03.fact634 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact102 : ¬(T1Space (sp48)) :=
  propLogic14 _ _ _ Shared03.fact1275 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic14 _ _ _ Shared01.fact933 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact104 : ¬(T2Space (sp48)) :=
  propLogic26 _ _ _ Shared00.fact386 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact105 : TopologyByExample.DSpace (sp48) :=
  propLogic49 _ _ _ Shared03.fact1266 Shared03.fact350 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact106 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic49 _ _ _ Shared03.fact611 Shared03.fact341 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact107 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic26 _ _ _ Shared03.fact374 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact108 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic26 _ _ _ Shared03.fact322 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact109 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic26 _ _ _ Shared03.fact368 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact110 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic26 _ _ _ Shared03.fact327 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact111 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic26 _ _ _ Shared03.fact326 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic26 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact113 : ¬(CompactSpace (sp48)) :=
  propLogic26 _ _ _ Shared03.fact353 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact114 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic26 _ _ _ Shared03.fact325 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact115 : ¬(PrespectralSpace (sp48)) :=
  propLogic26 _ _ _ Shared03.fact336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact116 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic49 _ _ _ Shared01.fact930 Shared01.fact452 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic26 _ _ _ Shared03.fact364 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic26 _ _ _ Shared00.fact388 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact119 : ¬(Finite (sp48)) :=
  propLogic26 _ _ _ Shared03.fact354 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact120 : ¬(Countable (sp48)) :=
  propLogic14 _ _ _ Shared03.fact842 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact121 : ¬(FirstCountableTopology (sp48)) :=
  propLogic26 _ _ _ Shared03.fact359 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact122 : ¬(SecondCountableTopology (sp48)) :=
  propLogic26 _ _ _ Shared03.fact371 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact123 : ¬(BaireSpace (sp48)) :=
  propLogic26 _ _ _ Shared01.fact447 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact124 : T0Space (sp48) :=
  propLogic49 _ _ _ Shared03.fact636 Shared03.fact383 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact125 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic17 _ _ fact101 («conditional_rule.open-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition126 : Nonempty (sp48) := by
  have h262 : Nonempty TopologyByExample.SpecRealSpace := condition50
  let : Nonempty TopologyByExample.SpecRealSpace := h262
  have h261 : Nonempty (sp48) := inferInstance
  exact h261
private theorem fact127 : ¬(T1Space (sp25)) :=
  have _h263 : Nonempty (sp48) := condition126
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact128 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h266 : Nonempty (sp48) := condition126
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact129 : ¬(T2Space (sp25)) :=
  have _h269 : Nonempty (sp48) := condition126
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact130 : TopologyByExample.DSpace (sp25) :=
  propLogic7 _ _ fact105 («conditional_rule.open-extension-d-space» (X := (sp48)))
private theorem fact131 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic7 _ _ fact106 («conditional_rule.open-extension-well-filtered» (X := (sp48)))
private theorem fact132 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic17 _ _ fact107 («conditional_rule.open-extension-sober» (X := (sp48)))
private theorem fact133 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic17 _ _ fact108 («conditional_rule.open-extension-alexandrov» (X := (sp48)))
private theorem fact134 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic17 _ _ fact109 («conditional_rule.open-extension-scott» (X := (sp48)))
private theorem fact135 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic17 _ _ fact110 («conditional_rule.open-extension-b-space» (X := (sp48)))
private theorem fact136 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic17 _ _ fact111 («conditional_rule.open-extension-c-space» (X := (sp48)))
private theorem fact137 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic17 _ _ fact112 («conditional_rule.open-extension-core-compact» (X := (sp48)))
private theorem fact138 : CompactSpace (sp25) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp48)))
private theorem fact139 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic17 _ _ fact114 («conditional_rule.open-extension-locally-compact» (X := (sp48)))
private theorem fact140 : ¬(PrespectralSpace (sp25)) :=
  propLogic17 _ _ fact115 («conditional_rule.open-extension-compact-open-basis» (X := (sp48)))
private theorem fact141 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic7 _ _ fact116 («conditional_rule.open-extension-coherent» (X := (sp48)))
private theorem fact142 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic17 _ _ fact117 («conditional_rule.open-extension-noetherian» (X := (sp48)))
private theorem fact143 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h298 : Nonempty (sp48) := condition126
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact144 : ¬(Finite (sp25)) :=
  propLogic17 _ _ fact119 («conditional_rule.open-extension-finite» (X := (sp48)))
private theorem fact145 : ¬(Countable (sp25)) :=
  propLogic17 _ _ fact120 («conditional_rule.open-extension-countable» (X := (sp48)))
private theorem fact146 : ¬(FirstCountableTopology (sp25)) :=
  propLogic17 _ _ fact121 («conditional_rule.open-extension-first-countable» (X := (sp48)))
private theorem fact147 : ¬(SecondCountableTopology (sp25)) :=
  propLogic17 _ _ fact122 («conditional_rule.open-extension-second-countable» (X := (sp48)))
private theorem fact148 : ¬(BaireSpace (sp25)) :=
  propLogic17 _ _ fact123 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact149 : T0Space (sp25) :=
  propLogic7 _ _ fact124 («conditional_rule.open-extension-t0» (X := (sp48)))
private theorem fact150 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic29 _ _ _ Shared02.fact1308 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact151 : ¬(T1Space (sp15)) :=
  propLogic29 _ _ _ Shared00.fact918 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact152 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic29 _ _ _ Shared00.fact907 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact153 : ¬(T2Space (sp15)) :=
  propLogic28 _ _ _ Shared00.fact386 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact154 : TopologyByExample.DSpace (sp15) :=
  propLogic31 _ _ _ Shared03.fact350 Shared01.fact1154 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact155 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic31 _ _ _ Shared03.fact341 Shared00.fact922 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact156 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact374 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact157 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic28 _ _ _ Shared03.fact322 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact158 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact368 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact159 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact327 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact160 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact326 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact161 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact162 : ¬(CompactSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact353 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact163 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact325 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact164 : ¬(PrespectralSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact165 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic29 _ _ _ Shared02.fact1288 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact166 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact364 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact167 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic28 _ _ _ Shared00.fact388 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact168 : ¬(Finite (sp15)) :=
  propLogic28 _ _ _ Shared03.fact354 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact169 : Countable (sp15) :=
  propLogic31 _ _ _ Shared03.fact346 Shared02.fact1295 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact170 : ¬(FirstCountableTopology (sp15)) :=
  propLogic28 _ _ _ Shared03.fact359 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact171 : ¬(SecondCountableTopology (sp15)) :=
  propLogic28 _ _ _ Shared03.fact371 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact172 : ¬(BaireSpace (sp15)) :=
  propLogic28 _ _ _ Shared01.fact447 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact173 : T0Space (sp15) :=
  propLogic31 _ _ _ Shared03.fact383 Shared02.fact1310 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact174 : ¬(T1Space (sp47)) :=
  propLogic14 _ _ _ Shared02.fact977 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact175 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic14 _ _ _ Shared02.fact960 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact176 : ¬(T2Space (sp47)) :=
  propLogic26 _ _ _ Shared00.fact386 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact177 : ¬(CompactSpace (sp47)) :=
  propLogic26 _ _ _ Shared03.fact353 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact178 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic26 _ _ _ Shared00.fact388 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact179 : ¬(BaireSpace (sp47)) :=
  propLogic26 _ _ _ Shared01.fact447 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact180 : TopologyByExample.TDSpace (sp41) :=
  propLogic49 _ _ _ Shared03.fact891 Shared03.fact367 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact181 : T1Space (sp41) :=
  propLogic49 _ _ _ Shared03.fact878 Shared03.fact319 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact182 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic14 _ _ _ Shared02.fact1057 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact183 : ¬(T2Space (sp41)) :=
  propLogic26 _ _ _ Shared00.fact386 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact184 : TopologyByExample.DSpace (sp41) :=
  propLogic49 _ _ _ Shared03.fact879 Shared03.fact350 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact185 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic49 _ _ _ Shared02.fact1071 Shared03.fact341 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact186 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic26 _ _ _ Shared03.fact374 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact187 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic26 _ _ _ Shared03.fact322 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact188 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic26 _ _ _ Shared03.fact368 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact189 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic26 _ _ _ Shared03.fact327 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact190 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic26 _ _ _ Shared03.fact326 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact191 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic26 _ _ _ Shared03.fact342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact192 : ¬(CompactSpace (sp41)) :=
  propLogic26 _ _ _ Shared03.fact353 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact193 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic26 _ _ _ Shared03.fact325 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact194 : ¬(PrespectralSpace (sp41)) :=
  propLogic26 _ _ _ Shared03.fact336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact195 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic14 _ _ _ Shared03.fact865 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact196 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic26 _ _ _ Shared03.fact364 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact197 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic26 _ _ _ Shared00.fact388 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact198 : ¬(Finite (sp41)) :=
  propLogic26 _ _ _ Shared03.fact354 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact199 : Countable (sp41) :=
  propLogic49 _ _ _ Shared03.fact876 Shared03.fact346 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact200 : ¬(FirstCountableTopology (sp41)) :=
  propLogic26 _ _ _ Shared03.fact359 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact201 : ¬(SecondCountableTopology (sp41)) :=
  propLogic26 _ _ _ Shared03.fact371 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact202 : ¬(BaireSpace (sp41)) :=
  propLogic26 _ _ _ Shared01.fact447 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact203 : T0Space (sp41) :=
  propLogic49 _ _ _ Shared03.fact893 Shared03.fact383 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact204 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic17 _ _ fact150 («conditional_rule.open-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition205 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h425 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition206 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h427 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition207 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h426 : Nonempty TopologyByExample.PosetTwoZeros := condition205
  let : Nonempty TopologyByExample.PosetTwoZeros := h426
  have h428 : Nonempty TopologyByExample.NatTopScottSpace := condition206
  let : Nonempty TopologyByExample.NatTopScottSpace := h428
  have h424 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition208 : Nonempty (sp15) := by
  have h429 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition207
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h429
  have h423 : Nonempty (sp15) := inferInstance
  exact h423
private theorem fact209 : ¬(T1Space (sp6)) :=
  have _h430 : Nonempty (sp15) := condition208
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp15)))
private theorem fact210 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h433 : Nonempty (sp15) := condition208
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp15)))
private theorem fact211 : ¬(T2Space (sp6)) :=
  have _h436 : Nonempty (sp15) := condition208
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp15)))
private theorem fact212 : TopologyByExample.DSpace (sp6) :=
  propLogic7 _ _ fact154 («conditional_rule.open-extension-d-space» (X := (sp15)))
private theorem fact213 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic7 _ _ fact155 («conditional_rule.open-extension-well-filtered» (X := (sp15)))
private theorem fact214 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic17 _ _ fact156 («conditional_rule.open-extension-sober» (X := (sp15)))
private theorem fact215 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic17 _ _ fact157 («conditional_rule.open-extension-alexandrov» (X := (sp15)))
private theorem fact216 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic17 _ _ fact158 («conditional_rule.open-extension-scott» (X := (sp15)))
private theorem fact217 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic17 _ _ fact159 («conditional_rule.open-extension-b-space» (X := (sp15)))
private theorem fact218 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic17 _ _ fact160 («conditional_rule.open-extension-c-space» (X := (sp15)))
private theorem fact219 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic17 _ _ fact161 («conditional_rule.open-extension-core-compact» (X := (sp15)))
private theorem fact220 : CompactSpace (sp6) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp15)))
private theorem fact221 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic17 _ _ fact163 («conditional_rule.open-extension-locally-compact» (X := (sp15)))
private theorem fact222 : ¬(PrespectralSpace (sp6)) :=
  propLogic17 _ _ fact164 («conditional_rule.open-extension-compact-open-basis» (X := (sp15)))
private theorem fact223 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic17 _ _ fact165 («conditional_rule.open-extension-coherent» (X := (sp15)))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic17 _ _ fact166 («conditional_rule.open-extension-noetherian» (X := (sp15)))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h465 : Nonempty (sp15) := condition208
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact226 : ¬(Finite (sp6)) :=
  propLogic17 _ _ fact168 («conditional_rule.open-extension-finite» (X := (sp15)))
private theorem fact227 : Countable (sp6) :=
  propLogic7 _ _ fact169 («conditional_rule.open-extension-countable» (X := (sp15)))
private theorem fact228 : ¬(FirstCountableTopology (sp6)) :=
  propLogic17 _ _ fact170 («conditional_rule.open-extension-first-countable» (X := (sp15)))
private theorem fact229 : ¬(SecondCountableTopology (sp6)) :=
  propLogic17 _ _ fact171 («conditional_rule.open-extension-second-countable» (X := (sp15)))
private theorem fact230 : ¬(BaireSpace (sp6)) :=
  propLogic17 _ _ fact172 («conditional_rule.open-extension-baire» (X := (sp15)))
private theorem fact231 : T0Space (sp6) :=
  propLogic7 _ _ fact173 («conditional_rule.open-extension-t0» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition232 : Nonempty (sp47) := by
  have h481 : Nonempty TopologyByExample.PosetTwoZeros := condition205
  let : Nonempty TopologyByExample.PosetTwoZeros := h481
  have h480 : Nonempty (sp47) := inferInstance
  exact h480
private theorem fact233 : ¬(T1Space (sp24)) :=
  have _h482 : Nonempty (sp47) := condition232
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact234 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h485 : Nonempty (sp47) := condition232
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact235 : ¬(T2Space (sp24)) :=
  have _h488 : Nonempty (sp47) := condition232
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h491 : Nonempty (sp47) := condition232
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact237 : ¬(BaireSpace (sp24)) :=
  propLogic17 _ _ fact179 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact238 : TopologyByExample.TDSpace (sp39) :=
  propLogic19 _ _ _ Shared02.fact1063 Shared01.fact497 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact239 : ¬(T1Space (sp39)) :=
  propLogic15 _ _ _ Shared01.fact476 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact240 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic15 _ _ _ Shared01.fact478 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact241 : ¬(T2Space (sp39)) :=
  propLogic15 _ _ _ Shared01.fact499 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact242 : TopologyByExample.DSpace (sp39) :=
  propLogic19 _ _ _ Shared02.fact1055 Shared01.fact467 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact243 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic19 _ _ _ Shared02.fact1073 Shared01.fact500 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact244 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic15 _ _ _ Shared01.fact496 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact245 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic15 _ _ _ Shared01.fact433 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact246 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic15 _ _ _ Shared01.fact493 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact247 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic15 _ _ _ Shared01.fact437 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact248 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic15 _ _ _ Shared01.fact449 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact249 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic15 _ _ _ Shared01.fact464 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact250 : ¬(CompactSpace (sp39)) :=
  propLogic21 _ _ _ Shared01.fact880 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact251 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic15 _ _ _ Shared01.fact479 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact252 : ¬(PrespectralSpace (sp39)) :=
  propLogic15 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact253 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic19 _ _ _ Shared01.fact879 Shared01.fact453 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact254 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic15 _ _ _ Shared01.fact486 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact255 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic15 _ _ _ Shared01.fact501 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact256 : ¬(Finite (sp39)) :=
  propLogic15 _ _ _ Shared01.fact469 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact257 : Countable (sp39) :=
  propLogic19 _ _ _ Shared03.fact933 Shared01.fact465 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact258 : ¬(FirstCountableTopology (sp39)) :=
  propLogic15 _ _ _ Shared01.fact473 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact259 : ¬(SecondCountableTopology (sp39)) :=
  propLogic15 _ _ _ Shared01.fact495 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact260 : ¬(BaireSpace (sp39)) :=
  propLogic15 _ _ _ Shared01.fact448 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact261 : T0Space (sp39) :=
  propLogic19 _ _ _ Shared02.fact1066 Shared01.fact498 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact262 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic15 _ _ _ Shared02.fact571 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact263 : ¬(T1Space (sp34)) :=
  propLogic15 _ _ _ Shared01.fact813 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact264 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic15 _ _ _ Shared01.fact804 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact265 : ¬(T2Space (sp34)) :=
  propLogic15 _ _ _ Shared01.fact815 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact266 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic15 _ _ _ Shared02.fact539 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact267 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic15 _ _ _ Shared02.fact578 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact268 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic15 _ _ _ Shared02.fact567 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact269 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
private theorem fact270 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact271 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
private theorem fact272 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact271 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact273 : ¬(TopologyByExample.PSpace TopologyByExample.HalfDisc) :=
  propLogic42 _ _ _ fact270 fact272 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact274 : ¬(AlexandrovDiscrete TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact275 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic21 _ _ _ fact274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact276 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
private theorem fact277 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact278 : T25Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact277 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
private theorem fact279 : T2Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact280 : T1Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact281 : TopologyByExample.TDSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact282 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc) :=
  propLogic8 _ _ _ fact281 fact274 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact283 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic21 _ _ _ fact282 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact284 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HalfDisc)))
private theorem fact285 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
private theorem fact286 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
private theorem fact287 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact286 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact288 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact289 : ¬(PrespectralSpace TopologyByExample.HalfDisc) :=
  propLogic5 _ _ _ fact284 fact288 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact290 : ¬(TopologyByExample.BSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact289 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact291 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic21 _ _ _ fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact292 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic25 _ _ _ fact279 fact286 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact293 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact292 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact294 : ¬(TopologyByExample.CSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact293 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact295 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic21 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact296 : TopologyByExample.SoberSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact297 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc) :=
  propLogic27 _ _ _ fact296 fact293 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact298 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic21 _ _ _ fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact299 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact271 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact300 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact299 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact301 : ¬(CompactSpace (sp34)) :=
  propLogic21 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact302 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic21 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact303 : ¬(PrespectralSpace (sp34)) :=
  propLogic21 _ _ _ fact289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact304 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic15 _ _ _ Shared02.fact514 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact305 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact306 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic21 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact307 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic21 _ _ _ fact288 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact308 : ¬(Finite TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact309 : ¬(Finite (sp34)) :=
  propLogic21 _ _ _ fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact310 : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.halfDisc
private theorem fact311 : ¬(Cardinal.mk TopologyByExample.HalfDisc < Cardinal.continuum) :=
  propLogic80 _ _ fact310 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact312 : ¬(Countable TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)))
private theorem fact313 : ¬(Countable (sp34)) :=
  propLogic21 _ _ _ fact312 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact314 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
private theorem fact315 : FirstCountableTopology (sp34) :=
  propLogic19 _ _ _ fact314 Shared02.fact549 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact316 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
private theorem fact317 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic80 _ _ fact316 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact318 : ¬(LindelofSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact317 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.HalfDisc)))
private theorem fact319 : ¬(SecondCountableTopology TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact318 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact320 : ¬(SecondCountableTopology (sp34)) :=
  propLogic21 _ _ _ fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact321 : ¬(BaireSpace (sp34)) :=
  propLogic15 _ _ _ Shared01.fact789 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact322 : T0Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact323 : T0Space (sp34) :=
  propLogic19 _ _ _ fact322 Shared02.fact575 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact324 : TopologyByExample.TDSpace (sp46) :=
  propLogic19 _ _ _ fact281 Shared02.fact1026 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact325 : ¬(T1Space (sp46)) :=
  propLogic15 _ _ _ Shared02.fact1029 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact326 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic15 _ _ _ Shared02.fact1018 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact327 : ¬(T2Space (sp46)) :=
  propLogic15 _ _ _ Shared02.fact1031 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact328 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic15 _ _ _ Shared02.fact1011 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact329 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic15 _ _ _ Shared02.fact1032 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact330 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic15 _ _ _ Shared02.fact1025 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact331 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic21 _ _ _ fact274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact332 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic21 _ _ _ fact282 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact333 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic21 _ _ _ fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact334 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic21 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact335 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic21 _ _ _ fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact336 : ¬(CompactSpace (sp46)) :=
  propLogic21 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact337 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic21 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact338 : ¬(PrespectralSpace (sp46)) :=
  propLogic21 _ _ _ fact289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact339 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic15 _ _ _ Shared02.fact999 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact340 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic21 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact341 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic21 _ _ _ fact288 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact342 : ¬(Finite (sp46)) :=
  propLogic21 _ _ _ fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact343 : ¬(Countable (sp46)) :=
  propLogic21 _ _ _ fact312 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact344 : FirstCountableTopology (sp46) :=
  propLogic19 _ _ _ fact314 Shared02.fact1016 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact345 : ¬(SecondCountableTopology (sp46)) :=
  propLogic21 _ _ _ fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact346 : ¬(BaireSpace (sp46)) :=
  propLogic15 _ _ _ Shared02.fact993 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact347 : T0Space (sp46) :=
  propLogic19 _ _ _ fact322 Shared02.fact1028 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact348 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic15 _ _ _ Shared01.fact636 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact349 : ¬(T1Space (sp16)) :=
  propLogic15 _ _ _ Shared01.fact638 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact350 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic15 _ _ _ Shared01.fact631 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact351 : ¬(T2Space (sp16)) :=
  propLogic15 _ _ _ Shared01.fact640 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact352 : TopologyByExample.DSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact353 : TopologyByExample.DSpace (sp63) :=
  propLogic11 _ _ _ fact352 Shared03.fact752 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact354 : TopologyByExample.DSpace (sp16) :=
  propLogic19 _ _ _ fact353 Shared01.fact627 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact355 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic15 _ _ _ Shared01.fact641 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact356 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic15 _ _ _ Shared01.fact635 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact357 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic15 _ _ _ Shared01.fact616 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact358 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic15 _ _ _ Shared01.fact633 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact359 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic15 _ _ _ Shared01.fact617 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact360 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic15 _ _ _ Shared01.fact619 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition361 : Nonempty TopologyByExample.HalfDisc := by
  have h729 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition362 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h731 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h731
private theorem fact363 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h730 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h732 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic21 _ _ _ fact297 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact364 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic21 _ _ _ fact363 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact365 : ¬(CompactSpace (sp63)) :=
  have _h737 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h738 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic21 _ _ _ fact300 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact366 : ¬(CompactSpace (sp16)) :=
  propLogic21 _ _ _ fact365 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact367 : ¬(LocallyCompactSpace (sp63)) :=
  have _h743 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h744 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic101 _ _ _ fact293 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact368 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic21 _ _ _ fact367 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact369 : ¬(PrespectralSpace (sp63)) :=
  have _h749 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h750 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic21 _ _ _ fact289 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact370 : ¬(PrespectralSpace (sp16)) :=
  propLogic21 _ _ _ fact369 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact371 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h755 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h756 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic62 _ _ _ _ _ Shared03.fact552 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact372 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic21 _ _ _ fact371 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact373 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h761 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h762 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact578 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact374 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic21 _ _ _ fact373 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact375 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic15 _ _ _ Shared01.fact644 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact376 : ¬(Finite (sp16)) :=
  propLogic15 _ _ _ Shared01.fact628 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact377 : ¬(Countable (sp63)) :=
  have _h771 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h772 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact565 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact378 : ¬(Countable (sp16)) :=
  propLogic21 _ _ _ fact377 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact379 : FirstCountableTopology (sp63) :=
  propLogic11 _ _ _ fact314 Shared03.fact573 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact380 : FirstCountableTopology (sp16) :=
  propLogic19 _ _ _ fact379 Shared01.fact629 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact381 : ¬(SecondCountableTopology (sp63)) :=
  have _h781 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic22 _ _ fact319 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact382 : ¬(SecondCountableTopology (sp16)) :=
  propLogic21 _ _ _ fact381 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact383 : ¬(BaireSpace (sp16)) :=
  propLogic15 _ _ _ Shared01.fact618 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact384 : T0Space (sp63) :=
  propLogic11 _ _ _ fact322 Shared03.fact592 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact385 : T0Space (sp16) :=
  propLogic19 _ _ _ fact384 Shared01.fact637 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact386 : TopologyByExample.TDSpace (sp38) :=
  propLogic31 _ _ _ fact281 Shared03.fact724 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact387 : ¬(T1Space (sp38)) :=
  propLogic29 _ _ _ Shared03.fact727 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact388 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic29 _ _ _ Shared03.fact716 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact389 : ¬(T2Space (sp38)) :=
  propLogic29 _ _ _ Shared03.fact729 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact390 : TopologyByExample.DSpace (sp38) :=
  propLogic31 _ _ _ fact352 Shared03.fact707 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact391 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic29 _ _ _ Shared03.fact730 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact392 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic29 _ _ _ Shared03.fact723 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact393 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic28 _ _ _ fact274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact394 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic28 _ _ _ fact282 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact395 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic28 _ _ _ fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact396 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic28 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact397 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic28 _ _ _ fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact398 : ¬(CompactSpace (sp38)) :=
  propLogic28 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact399 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic28 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact400 : ¬(PrespectralSpace (sp38)) :=
  propLogic28 _ _ _ fact289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact401 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic29 _ _ _ Shared03.fact698 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact402 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic28 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact403 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic28 _ _ _ fact288 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact404 : ¬(Finite (sp38)) :=
  propLogic28 _ _ _ fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact405 : ¬(Countable (sp38)) :=
  propLogic28 _ _ _ fact312 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact406 : FirstCountableTopology (sp38) :=
  propLogic31 _ _ _ fact314 Shared03.fact714 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact407 : ¬(SecondCountableTopology (sp38)) :=
  propLogic28 _ _ _ fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact408 : ¬(BaireSpace (sp38)) :=
  propLogic29 _ _ _ Shared03.fact696 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact409 : T0Space (sp38) :=
  propLogic31 _ _ _ fact322 Shared03.fact726 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact410 : TopologyByExample.TDSpace (sp49) :=
  propLogic31 _ _ _ fact281 Shared02.fact481 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact411 : T1Space (sp49) :=
  propLogic31 _ _ _ fact280 Shared00.fact699 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact412 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic29 _ _ _ Shared00.fact687 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact413 : ¬(T2Space (sp49)) :=
  propLogic29 _ _ _ Shared00.fact700 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact414 : TopologyByExample.DSpace (sp49) :=
  propLogic31 _ _ _ fact352 Shared02.fact459 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact415 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic29 _ _ _ Shared02.fact488 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact416 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic29 _ _ _ Shared02.fact478 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact417 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic28 _ _ _ fact274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact418 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic28 _ _ _ fact282 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact419 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic28 _ _ _ fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact420 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic28 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact421 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic28 _ _ _ fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact422 : ¬(CompactSpace (sp49)) :=
  propLogic28 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact423 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic28 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact424 : ¬(PrespectralSpace (sp49)) :=
  propLogic28 _ _ _ fact289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact425 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic29 _ _ _ Shared02.fact453 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact426 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic28 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact427 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic28 _ _ _ fact288 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact428 : ¬(Finite (sp49)) :=
  propLogic28 _ _ _ fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact429 : ¬(Countable (sp49)) :=
  propLogic28 _ _ _ fact312 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact430 : FirstCountableTopology (sp49) :=
  propLogic31 _ _ _ fact314 Shared02.fact466 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact431 : ¬(SecondCountableTopology (sp49)) :=
  propLogic28 _ _ _ fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact432 : ¬(BaireSpace (sp49)) :=
  propLogic29 _ _ _ Shared02.fact448 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact433 : T0Space (sp49) :=
  propLogic31 _ _ _ fact322 Shared02.fact484 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact434 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic17 _ _ fact262 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition435 : Nonempty (sp34) := by
  have h890 : Nonempty TopologyByExample.HalfDisc := condition361
  let : Nonempty TopologyByExample.HalfDisc := h890
  have h889 : Nonempty (sp34) := inferInstance
  exact h889
private theorem fact436 : ¬(T1Space (sp13)) :=
  have _h891 : Nonempty (sp34) := condition435
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact437 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h894 : Nonempty (sp34) := condition435
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact438 : ¬(T2Space (sp13)) :=
  have _h897 : Nonempty (sp34) := condition435
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact439 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic17 _ _ fact266 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact440 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic17 _ _ fact267 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact441 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic17 _ _ fact268 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact442 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic17 _ _ fact275 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact443 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic17 _ _ fact283 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact444 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic17 _ _ fact291 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact445 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic17 _ _ fact295 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact446 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic17 _ _ fact298 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact447 : CompactSpace (sp13) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact448 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic17 _ _ fact302 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact449 : ¬(PrespectralSpace (sp13)) :=
  propLogic17 _ _ fact303 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact450 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic17 _ _ fact304 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact451 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic17 _ _ fact306 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact452 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h926 : Nonempty (sp34) := condition435
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact453 : ¬(Finite (sp13)) :=
  propLogic17 _ _ fact309 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact454 : ¬(Countable (sp13)) :=
  propLogic17 _ _ fact313 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact455 : FirstCountableTopology (sp13) :=
  propLogic7 _ _ fact315 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact456 : ¬(SecondCountableTopology (sp13)) :=
  propLogic17 _ _ fact320 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact457 : ¬(BaireSpace (sp13)) :=
  propLogic17 _ _ fact321 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact458 : T0Space (sp13) :=
  propLogic7 _ _ fact323 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact459 : TopologyByExample.TDSpace (sp23) :=
  propLogic7 _ _ fact324 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition460 : Nonempty (sp46) := by
  have h944 : Nonempty TopologyByExample.HalfDisc := condition361
  let : Nonempty TopologyByExample.HalfDisc := h944
  have h943 : Nonempty (sp46) := inferInstance
  exact h943
private theorem fact461 : ¬(T1Space (sp23)) :=
  have _h945 : Nonempty (sp46) := condition460
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact462 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h948 : Nonempty (sp46) := condition460
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact463 : ¬(T2Space (sp23)) :=
  have _h951 : Nonempty (sp46) := condition460
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact464 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic17 _ _ fact328 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact465 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic17 _ _ fact329 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact466 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic17 _ _ fact330 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact467 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic17 _ _ fact331 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact468 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic17 _ _ fact332 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact469 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic17 _ _ fact333 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact470 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic17 _ _ fact334 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact471 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic17 _ _ fact335 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact472 : CompactSpace (sp23) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact473 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic17 _ _ fact337 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact474 : ¬(PrespectralSpace (sp23)) :=
  propLogic17 _ _ fact338 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact475 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic17 _ _ fact339 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact476 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic17 _ _ fact340 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact477 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h980 : Nonempty (sp46) := condition460
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact478 : ¬(Finite (sp23)) :=
  propLogic17 _ _ fact342 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact479 : ¬(Countable (sp23)) :=
  propLogic17 _ _ fact343 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact480 : FirstCountableTopology (sp23) :=
  propLogic7 _ _ fact344 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact481 : ¬(SecondCountableTopology (sp23)) :=
  propLogic17 _ _ fact345 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact482 : ¬(BaireSpace (sp23)) :=
  propLogic17 _ _ fact346 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact483 : T0Space (sp23) :=
  propLogic7 _ _ fact347 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact484 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic17 _ _ fact348 («conditional_rule.open-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition485 : Nonempty (sp63) := by
  have h999 : Nonempty TopologyByExample.HalfDisc := condition361
  let : Nonempty TopologyByExample.HalfDisc := h999
  have h1000 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1000
  have h998 : Nonempty (sp63) := inferInstance
  exact h998
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition486 : Nonempty (sp16) := by
  have h1001 : Nonempty (sp63) := condition485
  let : Nonempty (sp63) := h1001
  have h997 : Nonempty (sp16) := inferInstance
  exact h997
private theorem fact487 : ¬(T1Space (sp7)) :=
  have _h1002 : Nonempty (sp16) := condition486
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact488 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1005 : Nonempty (sp16) := condition486
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact489 : ¬(T2Space (sp7)) :=
  have _h1008 : Nonempty (sp16) := condition486
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact490 : TopologyByExample.DSpace (sp7) :=
  propLogic7 _ _ fact354 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact491 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic17 _ _ fact355 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact492 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic17 _ _ fact356 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact493 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic17 _ _ fact357 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact494 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic17 _ _ fact358 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact495 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic17 _ _ fact359 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact496 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic17 _ _ fact360 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact497 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic17 _ _ fact364 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact498 : CompactSpace (sp7) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact499 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic17 _ _ fact368 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact500 : ¬(PrespectralSpace (sp7)) :=
  propLogic17 _ _ fact370 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact501 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic17 _ _ fact372 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact502 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic17 _ _ fact374 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact503 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1037 : Nonempty (sp16) := condition486
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact504 : ¬(Finite (sp7)) :=
  propLogic17 _ _ fact376 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact505 : ¬(Countable (sp7)) :=
  propLogic17 _ _ fact378 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact506 : FirstCountableTopology (sp7) :=
  propLogic7 _ _ fact380 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact507 : ¬(SecondCountableTopology (sp7)) :=
  propLogic17 _ _ fact382 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact508 : ¬(BaireSpace (sp7)) :=
  propLogic17 _ _ fact383 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact509 : T0Space (sp7) :=
  propLogic7 _ _ fact385 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact510 : TopologyByExample.TDSpace (sp27) :=
  propLogic7 _ _ fact410 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition511 : Nonempty (sp49) := by
  have h1055 : Nonempty TopologyByExample.HalfDisc := condition361
  let : Nonempty TopologyByExample.HalfDisc := h1055
  have h1054 : Nonempty (sp49) := inferInstance
  exact h1054
private theorem fact512 : ¬(T1Space (sp27)) :=
  have _h1056 : Nonempty (sp49) := condition511
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact513 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h1059 : Nonempty (sp49) := condition511
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact514 : ¬(T2Space (sp27)) :=
  have _h1062 : Nonempty (sp49) := condition511
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact515 : TopologyByExample.DSpace (sp27) :=
  propLogic7 _ _ fact414 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact516 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic17 _ _ fact415 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact517 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic17 _ _ fact416 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact518 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic17 _ _ fact417 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact519 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic17 _ _ fact418 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact520 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic17 _ _ fact419 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact521 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic17 _ _ fact420 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact522 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic17 _ _ fact421 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact523 : CompactSpace (sp27) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact524 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic17 _ _ fact423 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact525 : ¬(PrespectralSpace (sp27)) :=
  propLogic17 _ _ fact424 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact526 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic17 _ _ fact425 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact527 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic17 _ _ fact426 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact528 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h1091 : Nonempty (sp49) := condition511
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact529 : ¬(Finite (sp27)) :=
  propLogic17 _ _ fact428 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact530 : ¬(Countable (sp27)) :=
  propLogic17 _ _ fact429 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact531 : FirstCountableTopology (sp27) :=
  propLogic7 _ _ fact430 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact532 : ¬(SecondCountableTopology (sp27)) :=
  propLogic17 _ _ fact431 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact533 : ¬(BaireSpace (sp27)) :=
  propLogic17 _ _ fact432 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact534 : T0Space (sp27) :=
  propLogic7 _ _ fact433 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact535 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic15 _ _ _ Shared01.fact636 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : ¬(T1Space (sp14)) :=
  propLogic15 _ _ _ Shared01.fact638 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic15 _ _ _ Shared01.fact631 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : ¬(T2Space (sp14)) :=
  propLogic15 _ _ _ Shared01.fact640 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : T2Space TopologyByExample.Helly.Space := inferInstance
private theorem fact540 : T1Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact539 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
private theorem fact541 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact540 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
private theorem fact542 : TopologyByExample.DSpace (sp61) :=
  propLogic11 _ _ _ fact541 Shared03.fact752 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact543 : TopologyByExample.DSpace (sp14) :=
  propLogic19 _ _ _ fact542 Shared01.fact627 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact544 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic15 _ _ _ Shared01.fact641 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact545 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic15 _ _ _ Shared01.fact635 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact546 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic15 _ _ _ Shared01.fact616 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact547 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic15 _ _ _ Shared01.fact633 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact548 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic15 _ _ _ Shared01.fact617 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic15 _ _ _ Shared01.fact619 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact550 : CompactSpace TopologyByExample.Helly.Space := inferInstance
private theorem fact551 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact550 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact552 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic10 _ _ _ fact539 fact551 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
private theorem fact553 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic10 _ _ _ fact552 fact551 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact554 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact553 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact555 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic11 _ _ _ fact554 Shared03.fact563 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact556 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic19 _ _ _ fact555 Shared01.fact625 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact557 : CompactSpace (sp61) :=
  propLogic11 _ _ _ fact550 Shared03.fact555 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact558 : CompactSpace (sp14) :=
  propLogic19 _ _ _ fact557 Shared01.fact623 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact559 : LocallyCompactSpace (sp61) :=
  propLogic11 _ _ _ fact553 Shared03.fact547 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact560 : LocallyCompactSpace (sp14) :=
  propLogic19 _ _ _ fact559 Shared01.fact632 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact561 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact539 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
private theorem fact562 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
private theorem fact563 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact562 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
private theorem fact564 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact563 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
private theorem fact565 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
private theorem fact566 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic2 _ _ fact565 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
private theorem fact567 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic33 _ _ _ fact564 fact566 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
private theorem fact568 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic5 _ _ _ fact561 fact567 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition569 : Nonempty TopologyByExample.Helly.Space := by
  have h1167 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1167
private theorem fact570 : ¬(PrespectralSpace (sp61)) :=
  have _h1168 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h1169 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic21 _ _ _ fact568 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact571 : ¬(PrespectralSpace (sp14)) :=
  propLogic21 _ _ _ fact570 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h1174 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h1175 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic62 _ _ _ _ _ Shared03.fact552 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact573 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic21 _ _ _ fact572 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact574 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1180 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h1181 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact578 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact575 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic21 _ _ _ fact574 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic15 _ _ _ Shared01.fact644 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : ¬(Finite (sp14)) :=
  propLogic15 _ _ _ Shared01.fact628 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : ¬(Countable (sp61)) :=
  have _h1190 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h1191 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact565 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact579 : ¬(Countable (sp14)) :=
  propLogic21 _ _ _ fact578 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
private theorem fact581 : FirstCountableTopology (sp61) :=
  propLogic11 _ _ _ fact580 Shared03.fact573 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact582 : FirstCountableTopology (sp14) :=
  propLogic19 _ _ _ fact581 Shared01.fact629 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact583 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
private theorem fact584 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic2 _ _ fact583 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
private theorem fact585 : ¬(SecondCountableTopology (sp61)) :=
  have _h1202 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic22 _ _ fact584 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact586 : ¬(SecondCountableTopology (sp14)) :=
  propLogic21 _ _ _ fact585 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact587 : ¬(BaireSpace (sp14)) :=
  propLogic15 _ _ _ Shared01.fact618 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact588 : T0Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact540 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
private theorem fact589 : T0Space (sp61) :=
  propLogic11 _ _ _ fact588 Shared03.fact592 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact590 : T0Space (sp14) :=
  propLogic19 _ _ _ fact589 Shared01.fact637 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact591 : TopologyByExample.TDSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact540 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Helly.Space)))
private theorem fact592 : TopologyByExample.TDSpace (sp37) :=
  propLogic31 _ _ _ fact591 Shared03.fact724 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact593 : ¬(T1Space (sp37)) :=
  propLogic29 _ _ _ Shared03.fact727 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact594 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic29 _ _ _ Shared03.fact716 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact595 : ¬(T2Space (sp37)) :=
  propLogic29 _ _ _ Shared03.fact729 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact596 : TopologyByExample.DSpace (sp37) :=
  propLogic31 _ _ _ fact541 Shared03.fact707 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact597 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic29 _ _ _ Shared03.fact730 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact598 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic29 _ _ _ Shared03.fact723 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact599 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
private theorem fact600 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact599 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
private theorem fact601 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact583 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
private theorem fact602 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic25 _ _ _ fact600 fact601 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
private theorem fact603 : ¬(AlexandrovDiscrete TopologyByExample.Helly.Space) :=
  propLogic13 _ _ _ fact540 fact602 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Helly.Space)))
private theorem fact604 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic28 _ _ _ fact603 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact605 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space) :=
  propLogic8 _ _ _ fact591 fact603 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
private theorem fact606 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic28 _ _ _ fact605 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact607 : ¬(TopologyByExample.CSpace TopologyByExample.Helly.Space) :=
  propLogic8 _ _ _ fact591 fact603 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
private theorem fact608 : ¬(TopologyByExample.BSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Helly.Space)))
private theorem fact609 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic28 _ _ _ fact608 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact610 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic28 _ _ _ fact607 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact611 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic31 _ _ _ fact554 Shared03.fact705 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact612 : CompactSpace (sp37) :=
  propLogic31 _ _ _ fact550 Shared03.fact700 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact613 : LocallyCompactSpace (sp37) :=
  propLogic31 _ _ _ fact553 Shared03.fact717 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact614 : ¬(PrespectralSpace (sp37)) :=
  propLogic28 _ _ _ fact568 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact615 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic29 _ _ _ Shared03.fact698 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact616 : TopologyByExample.SoberSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact539 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Helly.Space)))
private theorem fact617 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space) :=
  propLogic117 _ _ _ _ fact616 fact580 fact601 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)))
private theorem fact618 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic28 _ _ _ fact617 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact619 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic28 _ _ _ fact567 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact620 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact584 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
private theorem fact621 : ¬(Finite (sp37)) :=
  propLogic28 _ _ _ fact620 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact622 : ¬(Countable (sp37)) :=
  propLogic28 _ _ _ fact601 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact623 : FirstCountableTopology (sp37) :=
  propLogic31 _ _ _ fact580 Shared03.fact714 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact624 : ¬(SecondCountableTopology (sp37)) :=
  propLogic28 _ _ _ fact584 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact625 : ¬(BaireSpace (sp37)) :=
  propLogic29 _ _ _ Shared03.fact696 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact626 : T0Space (sp37) :=
  propLogic31 _ _ _ fact588 Shared03.fact726 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact627 : TopologyByExample.TDSpace (sp44) :=
  propLogic31 _ _ _ fact591 Shared02.fact481 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact628 : T1Space (sp44) :=
  propLogic31 _ _ _ fact540 Shared00.fact699 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact629 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic29 _ _ _ Shared00.fact687 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact630 : ¬(T2Space (sp44)) :=
  propLogic29 _ _ _ Shared00.fact700 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact631 : TopologyByExample.DSpace (sp44) :=
  propLogic31 _ _ _ fact541 Shared02.fact459 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact632 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic29 _ _ _ Shared02.fact488 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact633 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic29 _ _ _ Shared02.fact478 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact634 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic28 _ _ _ fact603 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact635 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic28 _ _ _ fact605 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact636 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic28 _ _ _ fact608 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact637 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic28 _ _ _ fact607 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact638 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic31 _ _ _ fact554 Shared00.fact679 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact639 : CompactSpace (sp44) :=
  propLogic31 _ _ _ fact550 Shared00.fact673 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact640 : LocallyCompactSpace (sp44) :=
  propLogic31 _ _ _ fact553 Shared00.fact688 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact641 : ¬(PrespectralSpace (sp44)) :=
  propLogic28 _ _ _ fact568 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact642 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic29 _ _ _ Shared02.fact453 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact643 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic28 _ _ _ fact617 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact644 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic28 _ _ _ fact567 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact645 : ¬(Finite (sp44)) :=
  propLogic28 _ _ _ fact620 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact646 : ¬(Countable (sp44)) :=
  propLogic28 _ _ _ fact601 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact647 : FirstCountableTopology (sp44) :=
  propLogic31 _ _ _ fact580 Shared02.fact466 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact648 : ¬(SecondCountableTopology (sp44)) :=
  propLogic28 _ _ _ fact584 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact649 : ¬(BaireSpace (sp44)) :=
  propLogic29 _ _ _ Shared02.fact448 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact650 : T0Space (sp44) :=
  propLogic31 _ _ _ fact588 Shared02.fact484 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact651 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic26 _ _ _ Shared02.fact570 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact652 : ¬(T1Space (sp66)) :=
  propLogic26 _ _ _ Shared01.fact812 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact653 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic26 _ _ _ Shared00.fact991 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact654 : ¬(T2Space (sp66)) :=
  propLogic26 _ _ _ Shared00.fact995 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact655 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic26 _ _ _ Shared03.fact397 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact656 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic26 _ _ _ Shared03.fact438 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact657 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic26 _ _ _ Shared03.fact439 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact658 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic14 _ _ _ fact274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact659 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic14 _ _ _ fact282 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact660 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic14 _ _ _ fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact661 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic14 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact662 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic14 _ _ _ fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact663 : ¬(CompactSpace (sp66)) :=
  propLogic14 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact664 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic14 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact665 : ¬(PrespectralSpace (sp66)) :=
  propLogic14 _ _ _ fact289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact666 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact667 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic49 _ _ _ fact666 Shared03.fact1016 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact668 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic14 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact669 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic14 _ _ _ fact288 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact670 : ¬(Finite (sp66)) :=
  propLogic14 _ _ _ fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact671 : ¬(Countable (sp66)) :=
  propLogic14 _ _ _ fact312 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact672 : FirstCountableTopology (sp66) :=
  propLogic49 _ _ _ fact314 Shared03.fact401 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact673 : ¬(SecondCountableTopology (sp66)) :=
  propLogic14 _ _ _ fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact674 : ¬(BaireSpace (sp66)) :=
  propLogic26 _ _ _ Shared02.fact1332 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact675 : T0Space (sp66) :=
  propLogic49 _ _ _ fact322 Shared03.fact437 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact676 : TopologyByExample.TDSpace (sp67) :=
  propLogic49 _ _ _ fact281 Shared03.fact184 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact677 : ¬(T1Space (sp67)) :=
  propLogic26 _ _ _ Shared03.fact185 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact678 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic26 _ _ _ Shared03.fact178 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact679 : ¬(T2Space (sp67)) :=
  propLogic26 _ _ _ Shared03.fact186 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact680 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic26 _ _ _ Shared03.fact175 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact681 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic26 _ _ _ Shared03.fact182 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact682 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic26 _ _ _ Shared03.fact183 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact683 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic14 _ _ _ fact274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact684 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic14 _ _ _ fact282 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact685 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic14 _ _ _ fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact686 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic14 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact687 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic14 _ _ _ fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact688 : ¬(CompactSpace (sp67)) :=
  propLogic14 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact689 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic14 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact690 : ¬(PrespectralSpace (sp67)) :=
  propLogic14 _ _ _ fact289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact691 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic49 _ _ _ fact666 Shared03.fact169 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact692 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic14 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact693 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic14 _ _ _ fact288 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact694 : ¬(Finite (sp67)) :=
  propLogic14 _ _ _ fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact695 : ¬(Countable (sp67)) :=
  propLogic14 _ _ _ fact312 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact696 : FirstCountableTopology (sp67) :=
  propLogic49 _ _ _ fact314 Shared03.fact177 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact697 : ¬(SecondCountableTopology (sp67)) :=
  propLogic14 _ _ _ fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact698 : ¬(BaireSpace (sp67)) :=
  propLogic26 _ _ _ Shared03.fact166 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact699 : T0Space (sp67) :=
  propLogic49 _ _ _ fact322 Shared03.fact181 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact700 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic29 _ _ _ Shared01.fact636 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact701 : ¬(T1Space (sp52)) :=
  propLogic29 _ _ _ Shared01.fact638 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact702 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic29 _ _ _ Shared01.fact631 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact703 : ¬(T2Space (sp52)) :=
  propLogic29 _ _ _ Shared01.fact640 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact704 : TopologyByExample.DSpace (sp52) :=
  propLogic31 _ _ _ fact352 Shared01.fact627 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact705 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic29 _ _ _ Shared01.fact641 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact706 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic29 _ _ _ Shared01.fact635 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact707 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic28 _ _ _ fact274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact708 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic28 _ _ _ fact282 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact709 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic28 _ _ _ fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact710 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic28 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact711 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic28 _ _ _ fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact712 : ¬(CompactSpace (sp52)) :=
  propLogic28 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact713 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic28 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact714 : ¬(PrespectralSpace (sp52)) :=
  propLogic28 _ _ _ fact289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact715 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic31 _ _ _ fact666 Shared01.fact621 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact716 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic28 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact717 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic28 _ _ _ fact288 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact718 : ¬(Finite (sp52)) :=
  propLogic28 _ _ _ fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact719 : ¬(Countable (sp52)) :=
  propLogic28 _ _ _ fact312 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact720 : FirstCountableTopology (sp52) :=
  propLogic31 _ _ _ fact314 Shared01.fact629 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact721 : ¬(SecondCountableTopology (sp52)) :=
  propLogic28 _ _ _ fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact722 : ¬(BaireSpace (sp52)) :=
  propLogic29 _ _ _ Shared01.fact618 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact723 : T0Space (sp52) :=
  propLogic31 _ _ _ fact322 Shared01.fact637 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact724 : TopologyByExample.TDSpace (sp56) :=
  propLogic49 _ _ _ fact281 Shared01.fact422 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact725 : ¬(T1Space (sp56)) :=
  propLogic26 _ _ _ Shared01.fact425 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact726 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic26 _ _ _ Shared01.fact415 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact727 : ¬(T2Space (sp56)) :=
  propLogic26 _ _ _ Shared01.fact426 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact728 : TopologyByExample.DSpace (sp56) :=
  propLogic49 _ _ _ fact352 Shared01.fact407 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact729 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic26 _ _ _ Shared01.fact427 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact730 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic26 _ _ _ Shared01.fact421 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact731 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic14 _ _ _ fact274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact732 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic14 _ _ _ fact282 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact733 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic14 _ _ _ fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact734 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic14 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact735 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic14 _ _ _ fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact736 : ¬(CompactSpace (sp56)) :=
  propLogic14 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact737 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic14 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact738 : ¬(PrespectralSpace (sp56)) :=
  propLogic14 _ _ _ fact289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact739 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic49 _ _ _ fact666 Shared01.fact400 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact740 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic14 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact741 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic14 _ _ _ fact288 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact742 : ¬(Finite (sp56)) :=
  propLogic14 _ _ _ fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact743 : ¬(Countable (sp56)) :=
  propLogic14 _ _ _ fact312 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact744 : FirstCountableTopology (sp56) :=
  propLogic49 _ _ _ fact314 Shared01.fact414 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact745 : ¬(SecondCountableTopology (sp56)) :=
  propLogic14 _ _ _ fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact746 : ¬(BaireSpace (sp56)) :=
  propLogic26 _ _ _ Shared01.fact396 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact747 : T0Space (sp56) :=
  propLogic49 _ _ _ fact322 Shared01.fact424 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact748 : TopologyByExample.TDSpace (sp71) :=
  propLogic19 _ _ _ fact281 Shared03.fact719 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact749 : T1Space (sp71) :=
  propLogic19 _ _ _ fact280 Shared03.fact685 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact750 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic15 _ _ _ Shared03.fact715 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact751 : ¬(T2Space (sp71)) :=
  propLogic15 _ _ _ Shared03.fact728 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact752 : TopologyByExample.DSpace (sp71) :=
  propLogic19 _ _ _ fact352 Shared03.fact686 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact753 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic15 _ _ _ Shared03.fact687 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact754 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic15 _ _ _ Shared03.fact688 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact755 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic15 _ _ _ Shared03.fact681 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact756 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic15 _ _ _ Shared03.fact720 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact757 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic15 _ _ _ Shared03.fact690 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact758 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic15 _ _ _ Shared03.fact689 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact759 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic21 _ _ _ fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact760 : ¬(CompactSpace (sp71)) :=
  propLogic21 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact761 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic21 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact762 : ¬(PrespectralSpace (sp71)) :=
  propLogic21 _ _ _ fact289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic19 _ _ _ fact666 Shared02.fact187 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact764 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic21 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact765 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic15 _ _ _ Shared03.fact732 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact766 : ¬(Finite (sp71)) :=
  propLogic15 _ _ _ Shared03.fact710 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : ¬(Countable (sp71)) :=
  propLogic21 _ _ _ fact312 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact768 : FirstCountableTopology (sp71) :=
  propLogic19 _ _ _ fact314 Shared03.fact713 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact769 : ¬(SecondCountableTopology (sp71)) :=
  propLogic21 _ _ _ fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact770 : ¬(BaireSpace (sp71)) :=
  propLogic15 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact771 : T0Space (sp71) :=
  propLogic19 _ _ _ fact322 Shared03.fact725 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact772 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic17 _ _ fact651 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition773 : Nonempty (sp66) := by
  have h1577 : Nonempty TopologyByExample.HalfDisc := condition361
  let : Nonempty TopologyByExample.HalfDisc := h1577
  have h1576 : Nonempty (sp66) := inferInstance
  exact h1576
private theorem fact774 : ¬(T1Space (sp45)) :=
  have _h1578 : Nonempty (sp66) := condition773
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact775 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1581 : Nonempty (sp66) := condition773
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact776 : ¬(T2Space (sp45)) :=
  have _h1584 : Nonempty (sp66) := condition773
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact777 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic17 _ _ fact655 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact778 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic17 _ _ fact656 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact779 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic17 _ _ fact657 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact780 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic17 _ _ fact658 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact781 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic17 _ _ fact659 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact782 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic17 _ _ fact660 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact783 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic17 _ _ fact661 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact784 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic17 _ _ fact662 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact785 : CompactSpace (sp45) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact786 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic17 _ _ fact664 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact787 : ¬(PrespectralSpace (sp45)) :=
  propLogic17 _ _ fact665 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact788 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic7 _ _ fact667 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact789 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic17 _ _ fact668 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact790 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1613 : Nonempty (sp66) := condition773
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact791 : ¬(Finite (sp45)) :=
  propLogic17 _ _ fact670 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact792 : ¬(Countable (sp45)) :=
  propLogic17 _ _ fact671 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact793 : FirstCountableTopology (sp45) :=
  propLogic7 _ _ fact672 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact794 : ¬(SecondCountableTopology (sp45)) :=
  propLogic17 _ _ fact673 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact795 : ¬(BaireSpace (sp45)) :=
  propLogic17 _ _ fact674 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact796 : T0Space (sp45) :=
  propLogic7 _ _ fact675 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact797 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic17 _ _ fact700 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition798 : Nonempty (sp52) := by
  have h1631 : Nonempty TopologyByExample.HalfDisc := condition361
  let : Nonempty TopologyByExample.HalfDisc := h1631
  have h1630 : Nonempty (sp52) := inferInstance
  exact h1630
private theorem fact799 : ¬(T1Space (sp31)) :=
  have _h1632 : Nonempty (sp52) := condition798
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact800 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1635 : Nonempty (sp52) := condition798
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact801 : ¬(T2Space (sp31)) :=
  have _h1638 : Nonempty (sp52) := condition798
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact802 : TopologyByExample.DSpace (sp31) :=
  propLogic7 _ _ fact704 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact803 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic17 _ _ fact705 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact804 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic17 _ _ fact706 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact805 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic17 _ _ fact707 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact806 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic17 _ _ fact708 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact807 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic17 _ _ fact709 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact808 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic17 _ _ fact710 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact809 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic17 _ _ fact711 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact810 : CompactSpace (sp31) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact811 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic17 _ _ fact713 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact812 : ¬(PrespectralSpace (sp31)) :=
  propLogic17 _ _ fact714 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact813 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic7 _ _ fact715 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact814 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic17 _ _ fact716 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact815 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1667 : Nonempty (sp52) := condition798
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact816 : ¬(Finite (sp31)) :=
  propLogic17 _ _ fact718 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact817 : ¬(Countable (sp31)) :=
  propLogic17 _ _ fact719 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact818 : FirstCountableTopology (sp31) :=
  propLogic7 _ _ fact720 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact819 : ¬(SecondCountableTopology (sp31)) :=
  propLogic17 _ _ fact721 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact820 : ¬(BaireSpace (sp31)) :=
  propLogic17 _ _ fact722 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact821 : T0Space (sp31) :=
  propLogic7 _ _ fact723 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact822 : TopologyByExample.TDSpace (sp57) :=
  propLogic7 _ _ fact748 («conditional_rule.open-extension-t-d» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition823 : Nonempty (sp71) := by
  have h1685 : Nonempty TopologyByExample.HalfDisc := condition361
  let : Nonempty TopologyByExample.HalfDisc := h1685
  have h1684 : Nonempty (sp71) := inferInstance
  exact h1684
private theorem fact824 : ¬(T1Space (sp57)) :=
  have _h1686 : Nonempty (sp71) := condition823
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp71)))
private theorem fact825 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1689 : Nonempty (sp71) := condition823
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp71)))
private theorem fact826 : ¬(T2Space (sp57)) :=
  have _h1692 : Nonempty (sp71) := condition823
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp71)))
private theorem fact827 : TopologyByExample.DSpace (sp57) :=
  propLogic7 _ _ fact752 («conditional_rule.open-extension-d-space» (X := (sp71)))
private theorem fact828 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic17 _ _ fact753 («conditional_rule.open-extension-well-filtered» (X := (sp71)))
private theorem fact829 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic17 _ _ fact754 («conditional_rule.open-extension-sober» (X := (sp71)))
private theorem fact830 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic17 _ _ fact755 («conditional_rule.open-extension-alexandrov» (X := (sp71)))
private theorem fact831 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic17 _ _ fact756 («conditional_rule.open-extension-scott» (X := (sp71)))
private theorem fact832 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic17 _ _ fact757 («conditional_rule.open-extension-b-space» (X := (sp71)))
private theorem fact833 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic17 _ _ fact758 («conditional_rule.open-extension-c-space» (X := (sp71)))
private theorem fact834 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic17 _ _ fact759 («conditional_rule.open-extension-core-compact» (X := (sp71)))
private theorem fact835 : CompactSpace (sp57) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp71)))
private theorem fact836 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic17 _ _ fact761 («conditional_rule.open-extension-locally-compact» (X := (sp71)))
private theorem fact837 : ¬(PrespectralSpace (sp57)) :=
  propLogic17 _ _ fact762 («conditional_rule.open-extension-compact-open-basis» (X := (sp71)))
private theorem fact838 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic7 _ _ fact763 («conditional_rule.open-extension-coherent» (X := (sp71)))
private theorem fact839 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic17 _ _ fact764 («conditional_rule.open-extension-noetherian» (X := (sp71)))
private theorem fact840 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1721 : Nonempty (sp71) := condition823
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact841 : ¬(Finite (sp57)) :=
  propLogic17 _ _ fact766 («conditional_rule.open-extension-finite» (X := (sp71)))
private theorem fact842 : ¬(Countable (sp57)) :=
  propLogic17 _ _ fact767 («conditional_rule.open-extension-countable» (X := (sp71)))
private theorem fact843 : FirstCountableTopology (sp57) :=
  propLogic7 _ _ fact768 («conditional_rule.open-extension-first-countable» (X := (sp71)))
private theorem fact844 : ¬(SecondCountableTopology (sp57)) :=
  propLogic17 _ _ fact769 («conditional_rule.open-extension-second-countable» (X := (sp71)))
private theorem fact845 : ¬(BaireSpace (sp57)) :=
  propLogic17 _ _ fact770 («conditional_rule.open-extension-baire» (X := (sp71)))
private theorem fact846 : T0Space (sp57) :=
  propLogic7 _ _ fact771 («conditional_rule.open-extension-t0» (X := (sp71)))
private theorem fact847 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic29 _ _ _ Shared01.fact636 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact848 : ¬(T1Space (sp50)) :=
  propLogic29 _ _ _ Shared01.fact638 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact849 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic29 _ _ _ Shared01.fact631 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact850 : ¬(T2Space (sp50)) :=
  propLogic29 _ _ _ Shared01.fact640 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact851 : TopologyByExample.DSpace (sp50) :=
  propLogic31 _ _ _ fact541 Shared01.fact627 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact852 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic29 _ _ _ Shared01.fact641 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact853 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic29 _ _ _ Shared01.fact635 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact854 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic28 _ _ _ fact603 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact855 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic28 _ _ _ fact605 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact856 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic28 _ _ _ fact608 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact857 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic28 _ _ _ fact607 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact858 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic31 _ _ _ fact554 Shared01.fact625 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact859 : CompactSpace (sp50) :=
  propLogic31 _ _ _ fact550 Shared01.fact623 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact860 : LocallyCompactSpace (sp50) :=
  propLogic31 _ _ _ fact553 Shared01.fact632 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact861 : ¬(PrespectralSpace (sp50)) :=
  propLogic28 _ _ _ fact568 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact862 : TopologyByExample.CoherentSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact561 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Helly.Space)))
private theorem fact863 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic31 _ _ _ fact862 Shared01.fact621 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact864 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic28 _ _ _ fact617 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact865 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic28 _ _ _ fact567 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact866 : ¬(Finite (sp50)) :=
  propLogic28 _ _ _ fact620 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact867 : ¬(Countable (sp50)) :=
  propLogic28 _ _ _ fact601 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact868 : FirstCountableTopology (sp50) :=
  propLogic31 _ _ _ fact580 Shared01.fact629 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact869 : ¬(SecondCountableTopology (sp50)) :=
  propLogic28 _ _ _ fact584 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact870 : ¬(BaireSpace (sp50)) :=
  propLogic29 _ _ _ Shared01.fact618 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact871 : T0Space (sp50) :=
  propLogic31 _ _ _ fact588 Shared01.fact637 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact872 : TopologyByExample.TDSpace (sp70) :=
  propLogic19 _ _ _ fact591 Shared03.fact719 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact873 : T1Space (sp70) :=
  propLogic19 _ _ _ fact540 Shared03.fact685 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact874 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact715 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact875 : ¬(T2Space (sp70)) :=
  propLogic15 _ _ _ Shared03.fact728 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact876 : TopologyByExample.DSpace (sp70) :=
  propLogic19 _ _ _ fact541 Shared03.fact686 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact877 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact687 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact878 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact688 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact879 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic15 _ _ _ Shared03.fact681 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact880 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact720 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact881 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact690 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact882 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact689 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact883 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic19 _ _ _ fact554 Shared03.fact704 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact884 : CompactSpace (sp70) :=
  propLogic19 _ _ _ fact550 Shared03.fact699 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact885 : LocallyCompactSpace (sp70) :=
  propLogic19 _ _ _ fact553 Shared03.fact703 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact886 : ¬(PrespectralSpace (sp70)) :=
  propLogic21 _ _ _ fact568 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact887 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic19 _ _ _ fact862 Shared02.fact187 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact888 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic21 _ _ _ fact617 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact889 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact732 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact890 : ¬(Finite (sp70)) :=
  propLogic15 _ _ _ Shared03.fact710 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact891 : ¬(Countable (sp70)) :=
  propLogic21 _ _ _ fact601 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact892 : FirstCountableTopology (sp70) :=
  propLogic19 _ _ _ fact580 Shared03.fact713 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact893 : ¬(SecondCountableTopology (sp70)) :=
  propLogic21 _ _ _ fact584 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact894 : ¬(BaireSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact895 : T0Space (sp70) :=
  propLogic19 _ _ _ fact588 Shared03.fact725 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact896 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact897 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact896 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact898 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact897 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact899 : TopologyByExample.TDSpace (sp54) :=
  propLogic10 _ _ _ fact898 Shared03.fact206 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition900 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1840 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1840
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition901 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1842 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1842
private theorem fact902 : ¬(T1Space (sp54)) :=
  have _h1841 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1843 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic26 _ _ _ Shared03.fact207 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact903 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1846 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1847 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic56 _ _ _ Shared03.fact201 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact904 : ¬(T2Space (sp54)) :=
  have _h1850 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1851 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic26 _ _ _ Shared03.fact208 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact905 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact897 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact906 : TopologyByExample.DSpace (sp54) :=
  propLogic10 _ _ _ fact905 Shared03.fact198 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact907 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact896 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact908 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact907 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact909 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic10 _ _ _ fact908 Shared03.fact210 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact910 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact896 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact911 : TopologyByExample.SoberSpace (sp54) :=
  propLogic10 _ _ _ fact910 Shared03.fact204 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact912 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact913 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact912 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact914 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h1870 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1871 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact913 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact915 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic8 _ _ _ fact898 fact913 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact916 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h1876 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1877 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic32 _ _ _ _ _ fact915 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact917 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic8 _ _ _ fact898 fact913 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact918 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact917 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact919 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h1884 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1885 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact918 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h1888 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1889 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact917 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact922 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact921 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact923 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic10 _ _ _ fact922 Shared03.fact196 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact924 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact925 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact924 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact926 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact925 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact927 : ¬(CompactSpace (sp54)) :=
  have _h1900 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1901 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact926 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact928 : LocallyCompactSpace (sp54) :=
  propLogic10 _ _ _ fact921 Shared03.fact195 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact929 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact930 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact931 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact930 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact932 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic33 _ _ _ fact929 fact931 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact933 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic5 _ _ _ fact907 fact932 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact934 : ¬(PrespectralSpace (sp54)) :=
  have _h1912 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1913 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact933 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact935 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h1916 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1917 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic30 _ _ _ _ _ Shared03.fact192 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact936 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact926 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact937 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h1922 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1923 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact936 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact938 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1926 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1927 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact932 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact939 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact912 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact940 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact939 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact941 : ¬(Finite (sp54)) :=
  have _h1934 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1935 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact940 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact942 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
private theorem fact943 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic40 _ _ _ fact897 fact942 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact944 : ¬(Countable (sp54)) :=
  have _h1940 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1941 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact943 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact945 : ¬(FirstCountableTopology (sp54)) :=
  have _h1944 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic22 _ _ fact912 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact946 : ¬(SecondCountableTopology (sp54)) :=
  have _h1947 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic22 _ _ fact939 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact947 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact921 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact948 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic10 _ _ _ fact896 fact947 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact949 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic10 _ _ _ fact948 fact947 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact950 : BaireSpace (sp54) :=
  have _h1956 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  have _h1957 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic50 _ _ _ _ _ _ _ fact949 Shared03.fact195 Shared03.fact210 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact951 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact897 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact952 : T0Space (sp54) :=
  propLogic10 _ _ _ fact951 Shared03.fact205 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact953 : TopologyByExample.TDSpace (sp62) :=
  propLogic46 _ _ fact898 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact954 : ¬(T1Space (sp62)) :=
  have _h1966 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact955 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1969 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact956 : ¬(T2Space (sp62)) :=
  have _h1972 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact957 : TopologyByExample.DSpace (sp62) :=
  propLogic46 _ _ fact905 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact958 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic46 _ _ fact908 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact959 : TopologyByExample.SoberSpace (sp62) :=
  propLogic46 _ _ fact910 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact960 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic22 _ _ fact913 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact961 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic99 _ _ _ fact915 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact962 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic44 _ _ fact918 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact963 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic44 _ _ fact917 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact964 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic46 _ _ fact922 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact965 : ¬(CompactSpace (sp62)) :=
  propLogic44 _ _ fact926 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact966 : LocallyCompactSpace (sp62) :=
  propLogic46 _ _ fact921 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact967 : ¬(PrespectralSpace (sp62)) :=
  propLogic44 _ _ fact933 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact968 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact907 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact969 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic46 _ _ fact968 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact970 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic44 _ _ fact936 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact971 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2003 : Nonempty TopologyByExample.GillmanJerisonLambda := condition900
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact972 : ¬(Finite (sp62)) :=
  propLogic44 _ _ fact940 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact973 : ¬(Countable (sp62)) :=
  propLogic44 _ _ fact943 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact974 : ¬(FirstCountableTopology (sp62)) :=
  propLogic44 _ _ fact912 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact975 : ¬(SecondCountableTopology (sp62)) :=
  propLogic44 _ _ fact939 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact976 : BaireSpace (sp62) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact977 : T0Space (sp62) :=
  propLogic46 _ _ fact951 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact978 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic17 _ _ fact150 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact979 : ¬(T1Space (sp4)) :=
  have _h2020 : Nonempty (sp15) := condition208
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact980 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2023 : Nonempty (sp15) := condition208
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact981 : ¬(T2Space (sp4)) :=
  have _h2026 : Nonempty (sp15) := condition208
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact982 : TopologyByExample.DSpace (sp4) :=
  propLogic7 _ _ fact154 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact983 : TopologyByExample.WellFilteredSpace (sp4) :=
  propLogic7 _ _ fact155 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact984 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic17 _ _ fact156 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact985 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic16 _ _ fact157 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact986 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic24 _ _ _ fact158 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact987 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic17 _ _ fact159 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact988 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic17 _ _ fact160 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact989 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic17 _ _ fact161 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact990 : ¬(CompactSpace (sp4)) :=
  propLogic17 _ _ fact162 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact991 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic17 _ _ fact163 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact992 : ¬(PrespectralSpace (sp4)) :=
  propLogic17 _ _ fact164 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact993 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic17 _ _ fact165 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact994 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic17 _ _ fact166 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact995 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2055 : Nonempty (sp15) := condition208
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact996 : ¬(Finite (sp4)) :=
  propLogic17 _ _ fact168 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact997 : Countable (sp4) :=
  propLogic7 _ _ fact169 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact998 : ¬(FirstCountableTopology (sp4)) :=
  propLogic17 _ _ fact170 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact999 : ¬(SecondCountableTopology (sp4)) :=
  propLogic17 _ _ fact171 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1000 : BaireSpace (sp4) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1001 : T0Space (sp4) :=
  propLogic7 _ _ fact173 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1002 : TopologyByExample.TDSpace (sp20) :=
  propLogic7 _ _ Shared03.fact381 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1003 : ¬(T1Space (sp20)) :=
  have _h2072 : Nonempty (sp47) := condition232
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1004 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2075 : Nonempty (sp47) := condition232
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1005 : ¬(T2Space (sp20)) :=
  have _h2078 : Nonempty (sp47) := condition232
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1006 : TopologyByExample.DSpace (sp20) :=
  propLogic7 _ _ Shared03.fact351 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1007 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic7 _ _ Shared03.fact388 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1008 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic17 _ _ Shared03.fact375 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1009 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic16 _ _ Shared03.fact323 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1010 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic24 _ _ _ Shared03.fact369 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1011 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic17 _ _ Shared03.fact328 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1012 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic17 _ _ Shared03.fact330 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1013 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic17 _ _ Shared03.fact343 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1014 : ¬(CompactSpace (sp20)) :=
  propLogic17 _ _ fact177 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1015 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic17 _ _ Shared03.fact362 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1016 : ¬(PrespectralSpace (sp20)) :=
  propLogic17 _ _ Shared03.fact337 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1017 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic17 _ _ Shared03.fact333 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1018 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic17 _ _ Shared03.fact365 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1019 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2107 : Nonempty (sp47) := condition232
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1020 : ¬(Finite (sp20)) :=
  propLogic17 _ _ Shared03.fact355 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1021 : Countable (sp20) :=
  propLogic7 _ _ Shared03.fact347 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1022 : ¬(FirstCountableTopology (sp20)) :=
  propLogic17 _ _ Shared03.fact360 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1023 : ¬(SecondCountableTopology (sp20)) :=
  propLogic17 _ _ Shared03.fact372 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1024 : BaireSpace (sp20) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1025 : T0Space (sp20) :=
  propLogic7 _ _ Shared03.fact384 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1026 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic44 _ _ fact204 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1027 : ¬(T1Space (sp0)) :=
  propLogic2 _ _ fact1026 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1028 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic44 _ _ fact223 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1029 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic2 _ _ fact1028 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1030 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1031 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h2134 : Nonempty (sp15) := condition208
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp15)))
private theorem fact1032 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic22 _ _ fact1031 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1033 : ¬(T2Space (sp0)) :=
  propLogic36 _ _ _ fact1030 fact1032 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1034 : TopologyByExample.DSpace (sp0) :=
  propLogic46 _ _ fact212 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1035 : TopologyByExample.WellFilteredSpace (sp0) :=
  propLogic46 _ _ fact213 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1036 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic44 _ _ fact214 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1037 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic22 _ _ fact215 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1038 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic99 _ _ _ fact216 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1039 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic44 _ _ fact217 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1040 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic44 _ _ fact218 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1041 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic44 _ _ fact219 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1042 : CompactSpace (sp0) :=
  propLogic46 _ _ fact220 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1043 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic44 _ _ fact221 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1044 : ¬(PrespectralSpace (sp0)) :=
  propLogic44 _ _ fact222 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1045 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic44 _ _ fact224 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1046 : LocallyPathConnectedSpace (sp0) :=
  propLogic18 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp6)))
private theorem fact1047 : LocallyConnectedSpace (sp0) :=
  propLogic0 _ _ fact1046 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact1048 : CountablyCompactSpace (sp6) :=
  propLogic18 _ («conditional_rule.open-extension-countably-compact» (X := (sp15)))
private theorem fact1049 : CountablyCompactSpace (sp0) :=
  propLogic46 _ _ fact1048 («conditional_rule.closed-extension-countably-compact» (X := (sp6)))
private theorem fact1050 : ¬(FirstCountableTopology (sp0)) :=
  propLogic44 _ _ fact228 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1051 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic33 _ _ _ fact1049 fact1050 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact1052 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic33 _ _ _ fact1047 fact1051 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact1053 : ¬(Finite (sp0)) :=
  propLogic44 _ _ fact226 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1054 : Countable (sp0) :=
  propLogic46 _ _ fact227 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1055 : ¬(SecondCountableTopology (sp0)) :=
  propLogic44 _ _ fact229 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1056 : BaireSpace (sp0) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1057 : T0Space (sp0) :=
  propLogic46 _ _ fact231 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1058 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic17 _ _ fact262 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact1059 : ¬(T1Space (sp12)) :=
  have _h2189 : Nonempty (sp34) := condition435
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1060 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2192 : Nonempty (sp34) := condition435
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1061 : ¬(T2Space (sp12)) :=
  have _h2195 : Nonempty (sp34) := condition435
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1062 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic17 _ _ fact266 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1063 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic17 _ _ fact267 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1064 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic17 _ _ fact268 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1065 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic16 _ _ fact275 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1066 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic24 _ _ _ fact283 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1067 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic17 _ _ fact291 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1068 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic17 _ _ fact295 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1069 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic17 _ _ fact298 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1070 : ¬(CompactSpace (sp12)) :=
  propLogic17 _ _ fact301 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1071 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic17 _ _ fact302 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1072 : ¬(PrespectralSpace (sp12)) :=
  propLogic17 _ _ fact303 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1073 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic17 _ _ fact304 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1074 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic17 _ _ fact306 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1075 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2224 : Nonempty (sp34) := condition435
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1076 : ¬(Finite (sp12)) :=
  propLogic17 _ _ fact309 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1077 : ¬(Countable (sp12)) :=
  propLogic17 _ _ fact313 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1078 : FirstCountableTopology (sp12) :=
  propLogic7 _ _ fact315 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1079 : ¬(SecondCountableTopology (sp12)) :=
  propLogic17 _ _ fact320 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1080 : BaireSpace (sp12) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1081 : T0Space (sp12) :=
  propLogic7 _ _ fact323 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1082 : TopologyByExample.TDSpace (sp30) :=
  propLogic31 _ _ _ fact281 Shared03.fact591 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1083 : ¬(T1Space (sp30)) :=
  propLogic29 _ _ _ Shared03.fact595 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1084 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic29 _ _ _ Shared03.fact576 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1085 : ¬(T2Space (sp30)) :=
  propLogic29 _ _ _ Shared03.fact597 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1086 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic29 _ _ _ Shared03.fact568 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1087 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic29 _ _ _ Shared03.fact598 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1088 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic29 _ _ _ Shared03.fact588 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1089 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic28 _ _ _ fact274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1090 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic28 _ _ _ fact282 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1091 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic28 _ _ _ fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1092 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic28 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1093 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic28 _ _ _ fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1094 : ¬(CompactSpace (sp30)) :=
  propLogic28 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1095 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic28 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1096 : ¬(PrespectralSpace (sp30)) :=
  propLogic28 _ _ _ fact289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1097 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic29 _ _ _ Shared03.fact553 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1098 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic28 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1099 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic28 _ _ _ fact288 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1100 : ¬(Finite (sp30)) :=
  propLogic28 _ _ _ fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1101 : ¬(Countable (sp30)) :=
  propLogic28 _ _ _ fact312 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1102 : FirstCountableTopology (sp30) :=
  propLogic31 _ _ _ fact314 Shared03.fact574 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1103 : ¬(SecondCountableTopology (sp30)) :=
  propLogic28 _ _ _ fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1104 : BaireSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.baireSpace
private theorem fact1105 : BaireSpace (sp30) :=
  propLogic31 _ _ _ fact1104 Shared03.fact550 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1106 : T0Space (sp30) :=
  propLogic31 _ _ _ fact322 Shared03.fact593 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1107 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic17 _ _ fact348 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1108 : ¬(T1Space (sp5)) :=
  have _h2289 : Nonempty (sp16) := condition486
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp16)))
private theorem fact1109 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2292 : Nonempty (sp16) := condition486
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp16)))
private theorem fact1110 : ¬(T2Space (sp5)) :=
  have _h2295 : Nonempty (sp16) := condition486
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp16)))
private theorem fact1111 : TopologyByExample.DSpace (sp5) :=
  propLogic7 _ _ fact354 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1112 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic17 _ _ fact355 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1113 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic17 _ _ fact356 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1114 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic16 _ _ fact357 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1115 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic24 _ _ _ fact358 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1116 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic17 _ _ fact359 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1117 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic17 _ _ fact360 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1118 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic17 _ _ fact364 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1119 : ¬(CompactSpace (sp5)) :=
  propLogic17 _ _ fact366 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1120 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic17 _ _ fact368 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1121 : ¬(PrespectralSpace (sp5)) :=
  propLogic17 _ _ fact370 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1122 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic17 _ _ fact372 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1123 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic17 _ _ fact374 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1124 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2324 : Nonempty (sp16) := condition486
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1125 : ¬(Finite (sp5)) :=
  propLogic17 _ _ fact376 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1126 : ¬(Countable (sp5)) :=
  propLogic17 _ _ fact378 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1127 : FirstCountableTopology (sp5) :=
  propLogic7 _ _ fact380 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1128 : ¬(SecondCountableTopology (sp5)) :=
  propLogic17 _ _ fact382 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1129 : BaireSpace (sp5) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1130 : T0Space (sp5) :=
  propLogic7 _ _ fact385 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1131 : TopologyByExample.TDSpace (sp21) :=
  propLogic7 _ _ fact410 («conditional_rule.closed-extension-t-d» (X := (sp49)))
private theorem fact1132 : ¬(T1Space (sp21)) :=
  have _h2341 : Nonempty (sp49) := condition511
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1133 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2344 : Nonempty (sp49) := condition511
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1134 : ¬(T2Space (sp21)) :=
  have _h2347 : Nonempty (sp49) := condition511
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1135 : TopologyByExample.DSpace (sp21) :=
  propLogic7 _ _ fact414 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1136 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic17 _ _ fact415 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1137 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic17 _ _ fact416 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1138 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic16 _ _ fact417 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1139 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic24 _ _ _ fact418 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1140 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic17 _ _ fact419 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1141 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic17 _ _ fact420 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1142 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic17 _ _ fact421 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1143 : ¬(CompactSpace (sp21)) :=
  propLogic17 _ _ fact422 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1144 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic17 _ _ fact423 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1145 : ¬(PrespectralSpace (sp21)) :=
  propLogic17 _ _ fact424 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1146 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic17 _ _ fact425 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1147 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic17 _ _ fact426 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1148 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2376 : Nonempty (sp49) := condition511
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1149 : ¬(Finite (sp21)) :=
  propLogic17 _ _ fact428 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1150 : ¬(Countable (sp21)) :=
  propLogic17 _ _ fact429 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1151 : FirstCountableTopology (sp21) :=
  propLogic7 _ _ fact430 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1152 : ¬(SecondCountableTopology (sp21)) :=
  propLogic17 _ _ fact431 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1153 : BaireSpace (sp21) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1154 : T0Space (sp21) :=
  propLogic7 _ _ fact433 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1155 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic15 _ _ _ Shared01.fact857 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1156 : ¬(T1Space (sp40)) :=
  propLogic15 _ _ _ Shared01.fact860 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1157 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic15 _ _ _ Shared01.fact848 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1158 : ¬(T2Space (sp40)) :=
  propLogic15 _ _ _ Shared01.fact861 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1159 : TopologyByExample.DSpace (sp40) :=
  propLogic19 _ _ _ fact352 Shared01.fact843 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1160 : TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1161 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic19 _ _ _ fact1160 Shared01.fact863 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1162 : TopologyByExample.SoberSpace (sp40) :=
  propLogic19 _ _ _ fact296 Shared01.fact856 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1163 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic21 _ _ _ fact274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1164 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic21 _ _ _ fact282 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1165 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic21 _ _ _ fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1166 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic21 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1167 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic21 _ _ _ fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1168 : ¬(CompactSpace (sp40)) :=
  propLogic21 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1169 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic21 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1170 : ¬(PrespectralSpace (sp40)) :=
  propLogic21 _ _ _ fact289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1171 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic15 _ _ _ Shared01.fact830 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1172 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic21 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1173 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic21 _ _ _ fact288 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1174 : ¬(Finite (sp40)) :=
  propLogic21 _ _ _ fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1175 : ¬(Countable (sp40)) :=
  propLogic21 _ _ _ fact312 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1176 : FirstCountableTopology (sp40) :=
  propLogic19 _ _ _ fact314 Shared01.fact847 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1177 : ¬(SecondCountableTopology (sp40)) :=
  propLogic21 _ _ _ fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1178 : BaireSpace (sp40) :=
  propLogic19 _ _ _ fact1104 Shared01.fact823 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1179 : T0Space (sp40) :=
  propLogic19 _ _ _ fact322 Shared01.fact859 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1180 : TopologyByExample.TDSpace (sp60) :=
  propLogic10 _ _ _ fact281 Shared03.fact206 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1181 : ¬(T1Space (sp60)) :=
  have _h2443 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2444 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic26 _ _ _ Shared03.fact207 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1182 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h2447 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2448 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic56 _ _ _ Shared03.fact201 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1183 : ¬(T2Space (sp60)) :=
  have _h2451 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2452 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic26 _ _ _ Shared03.fact208 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1184 : TopologyByExample.DSpace (sp60) :=
  propLogic10 _ _ _ fact352 Shared03.fact198 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1185 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic10 _ _ _ fact1160 Shared03.fact210 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1186 : TopologyByExample.SoberSpace (sp60) :=
  propLogic10 _ _ _ fact296 Shared03.fact204 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1187 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h2461 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2462 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact274 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1188 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h2465 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2466 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic32 _ _ _ _ _ fact282 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1189 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h2469 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2470 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact290 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1190 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h2473 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2474 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact294 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1191 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  have _h2477 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2478 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact297 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1192 : ¬(CompactSpace (sp60)) :=
  have _h2481 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2482 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact300 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1193 : ¬(LocallyCompactSpace (sp60)) :=
  have _h2485 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2486 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic53 _ _ _ fact293 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1194 : ¬(PrespectralSpace (sp60)) :=
  have _h2489 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2490 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact289 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1195 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h2493 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2494 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic30 _ _ _ _ _ Shared03.fact192 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1196 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h2497 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2498 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact305 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1197 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2501 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2502 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact288 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1198 : ¬(Finite (sp60)) :=
  have _h2505 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2506 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact308 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1199 : ¬(Countable (sp60)) :=
  have _h2509 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2510 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact312 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1200 : FirstCountableTopology (sp60) :=
  propLogic10 _ _ _ fact314 Shared03.fact200 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1201 : ¬(SecondCountableTopology (sp60)) :=
  have _h2515 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic22 _ _ fact319 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1202 : BaireSpace (sp60) :=
  have _h2518 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2519 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic50 _ _ _ _ _ _ _ fact1104 Shared03.fact195 Shared03.fact210 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1203 : T0Space (sp60) :=
  propLogic10 _ _ _ fact322 Shared03.fact205 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1204 : TopologyByExample.TDSpace (sp63) :=
  propLogic11 _ _ _ fact281 Shared03.fact590 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1205 : T1Space (sp63) :=
  propLogic11 _ _ _ fact280 Shared03.fact535 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1206 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2528 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2529 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic63 _ _ _ Shared03.fact575 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1207 : ¬(T2Space (sp63)) :=
  have _h2532 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2533 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact596 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1208 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic11 _ _ _ fact1160 Shared03.fact549 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1209 : TopologyByExample.SoberSpace (sp63) :=
  propLogic11 _ _ _ fact296 Shared03.fact548 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1210 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h2540 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2541 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact538 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1211 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h2544 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2545 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic67 _ _ _ _ _ Shared03.fact580 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1212 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h2548 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2549 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact543 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1213 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h2552 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2553 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact542 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1214 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2556 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2557 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact536 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1215 : ¬(Finite (sp63)) :=
  have _h2560 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2561 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact569 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1216 : BaireSpace (sp63) :=
  have _h2564 : Nonempty TopologyByExample.HalfDisc := condition361
  have _h2565 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic61 _ _ _ _ _ _ _ fact1104 Shared03.fact547 Shared03.fact549 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1217 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic44 _ _ fact434 («conditional_rule.closed-extension-t-d» (X := (sp13)))
private theorem fact1218 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic44 _ _ fact439 («conditional_rule.closed-extension-d-space» (X := (sp13)))
private theorem fact1219 : ¬(T1Space (sp2)) :=
  propLogic2 _ _ fact1218 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1220 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic44 _ _ fact450 («conditional_rule.closed-extension-coherent» (X := (sp13)))
private theorem fact1221 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic2 _ _ fact1220 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1222 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp13)))
private theorem fact1223 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp13)) :=
  have _h2582 : Nonempty (sp34) := condition435
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp34)))
private theorem fact1224 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic22 _ _ fact1223 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp13)))
private theorem fact1225 : ¬(T2Space (sp2)) :=
  propLogic36 _ _ _ fact1222 fact1224 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1226 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic44 _ _ fact440 («conditional_rule.closed-extension-well-filtered» (X := (sp13)))
private theorem fact1227 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic44 _ _ fact441 («conditional_rule.closed-extension-sober» (X := (sp13)))
private theorem fact1228 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic22 _ _ fact442 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp13)))
private theorem fact1229 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic99 _ _ _ fact443 («conditional_rule.closed-extension-scott» (X := (sp13)))
private theorem fact1230 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic44 _ _ fact444 («conditional_rule.closed-extension-b-space» (X := (sp13)))
private theorem fact1231 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic44 _ _ fact445 («conditional_rule.closed-extension-c-space» (X := (sp13)))
private theorem fact1232 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic44 _ _ fact446 («conditional_rule.closed-extension-core-compact» (X := (sp13)))
private theorem fact1233 : CompactSpace (sp2) :=
  propLogic46 _ _ fact447 («conditional_rule.closed-extension-compact» (X := (sp13)))
private theorem fact1234 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic44 _ _ fact448 («conditional_rule.closed-extension-locally-compact» (X := (sp13)))
private theorem fact1235 : ¬(PrespectralSpace (sp2)) :=
  propLogic44 _ _ fact449 («conditional_rule.closed-extension-compact-open-basis» (X := (sp13)))
private theorem fact1236 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic44 _ _ fact451 («conditional_rule.closed-extension-noetherian» (X := (sp13)))
private theorem fact1237 : PreconnectedSpace (sp2) :=
  propLogic0 _ _ fact1222 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1238 : ¬(SecondCountableTopology (sp2)) :=
  propLogic44 _ _ fact456 («conditional_rule.closed-extension-second-countable» (X := (sp13)))
private theorem fact1239 : ¬(IndiscreteTopology (sp2)) :=
  propLogic1 _ _ fact1238 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp2)))
private theorem fact1240 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic33 _ _ _ fact1237 fact1239 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1241 : ¬(Finite (sp2)) :=
  propLogic44 _ _ fact453 («conditional_rule.closed-extension-finite» (X := (sp13)))
private theorem fact1242 : ¬(Countable (sp2)) :=
  propLogic44 _ _ fact454 («conditional_rule.closed-extension-countable» (X := (sp13)))
private theorem fact1243 : FirstCountableTopology (sp2) :=
  propLogic46 _ _ fact455 («conditional_rule.closed-extension-first-countable» (X := (sp13)))
private theorem fact1244 : BaireSpace (sp2) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp13)))
private theorem fact1245 : T0Space (sp2) :=
  propLogic46 _ _ fact458 («conditional_rule.closed-extension-t0» (X := (sp13)))
private theorem fact1246 : TopologyByExample.TDSpace (sp11) :=
  propLogic7 _ _ fact1082 («conditional_rule.open-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1247 : Nonempty (sp30) := by
  have h2630 : Nonempty TopologyByExample.HalfDisc := condition361
  let : Nonempty TopologyByExample.HalfDisc := h2630
  have h2629 : Nonempty (sp30) := inferInstance
  exact h2629
private theorem fact1248 : ¬(T1Space (sp11)) :=
  have _h2631 : Nonempty (sp30) := condition1247
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact1249 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2634 : Nonempty (sp30) := condition1247
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact1250 : ¬(T2Space (sp11)) :=
  have _h2637 : Nonempty (sp30) := condition1247
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact1251 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic17 _ _ fact1086 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact1252 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic17 _ _ fact1087 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact1253 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic17 _ _ fact1088 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact1254 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic17 _ _ fact1089 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact1255 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic17 _ _ fact1090 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact1256 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic17 _ _ fact1091 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact1257 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic17 _ _ fact1092 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact1258 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic17 _ _ fact1093 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact1259 : CompactSpace (sp11) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact1260 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic17 _ _ fact1095 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact1261 : ¬(PrespectralSpace (sp11)) :=
  propLogic17 _ _ fact1096 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact1262 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic17 _ _ fact1097 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact1263 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic17 _ _ fact1098 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact1264 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2666 : Nonempty (sp30) := condition1247
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1265 : ¬(Finite (sp11)) :=
  propLogic17 _ _ fact1100 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact1266 : ¬(Countable (sp11)) :=
  propLogic17 _ _ fact1101 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact1267 : FirstCountableTopology (sp11) :=
  propLogic7 _ _ fact1102 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact1268 : ¬(SecondCountableTopology (sp11)) :=
  propLogic17 _ _ fact1103 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact1269 : BaireSpace (sp11) :=
  propLogic7 _ _ fact1105 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact1270 : T0Space (sp11) :=
  propLogic7 _ _ fact1106 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact1271 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic44 _ _ fact484 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact1272 : ¬(T1Space (sp1)) :=
  propLogic2 _ _ fact1271 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1273 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic44 _ _ fact501 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1274 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic2 _ _ fact1273 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1275 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact1276 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h2693 : Nonempty (sp16) := condition486
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp16)))
private theorem fact1277 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic22 _ _ fact1276 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp7)))
private theorem fact1278 : ¬(T2Space (sp1)) :=
  propLogic36 _ _ _ fact1275 fact1277 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1279 : TopologyByExample.DSpace (sp1) :=
  propLogic46 _ _ fact490 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1280 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic44 _ _ fact491 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1281 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic44 _ _ fact492 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1282 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic22 _ _ fact493 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1283 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic99 _ _ _ fact494 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1284 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic44 _ _ fact495 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1285 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic44 _ _ fact496 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1286 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic44 _ _ fact497 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1287 : CompactSpace (sp1) :=
  propLogic46 _ _ fact498 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1288 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic44 _ _ fact499 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1289 : ¬(PrespectralSpace (sp1)) :=
  propLogic44 _ _ fact500 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1290 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic44 _ _ fact502 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1291 : PreconnectedSpace (sp1) :=
  propLogic0 _ _ fact1275 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact1292 : ¬(SecondCountableTopology (sp1)) :=
  propLogic44 _ _ fact507 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1293 : ¬(IndiscreteTopology (sp1)) :=
  propLogic1 _ _ fact1292 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp1)))
private theorem fact1294 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic33 _ _ _ fact1291 fact1293 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp1)))
private theorem fact1295 : ¬(Finite (sp1)) :=
  propLogic44 _ _ fact504 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1296 : ¬(Countable (sp1)) :=
  propLogic44 _ _ fact505 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1297 : FirstCountableTopology (sp1) :=
  propLogic46 _ _ fact506 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1298 : BaireSpace (sp1) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1299 : T0Space (sp1) :=
  propLogic46 _ _ fact509 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1300 : TopologyByExample.TDSpace (sp8) :=
  propLogic46 _ _ fact510 («conditional_rule.closed-extension-t-d» (X := (sp27)))
private theorem fact1301 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp27)))
private theorem fact1302 : PreconnectedSpace (sp8) :=
  propLogic0 _ _ fact1301 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp8)))
private theorem fact1303 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic18 _ («conditional_rule.closed-extension-isolated-point» (X := (sp27)))
private theorem fact1304 : PreconnectedSpace (sp27) :=
  propLogic18 _ («conditional_rule.open-extension-connected» (X := (sp49)))
private theorem fact1305 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact286 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact1306 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact1305 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1307 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic33 _ _ _ fact270 fact1306 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
private theorem fact1308 : ¬(TotallyDisconnectedSpace (sp49)) :=
  propLogic28 _ _ _ fact1307 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1309 : ¬(TopologyByExample.HasDispersionPoint (sp27)) :=
  propLogic120 _ _ fact1308 («conditional_rule.open-extension-dispersion-point» (X := (sp49)))
private theorem fact1310 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1311 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic121 _ _ _ fact1310 fact316 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1312 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact1311 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1313 : ¬(CompletelyNormalSpace (sp49)) :=
  propLogic28 _ _ _ fact1312 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1314 : ¬(CompletelyNormalSpace (sp27)) :=
  propLogic17 _ _ fact1313 («conditional_rule.open-extension-completely-normal» (X := (sp49)))
private theorem fact1315 : ¬(TopologyByExample.BiconnectedSpace (sp27)) :=
  propLogic122 _ _ _ _ fact512 fact1309 fact1314 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp27)) (h1 := h1) (h3 := h3))
private theorem fact1316 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic123 _ _ _ fact1304 fact1315 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp27)))
private theorem fact1317 : ¬(Subsingleton (sp8)) :=
  propLogic2 _ _ fact1316 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp8)))
private theorem fact1318 : ¬(T1Space (sp8)) :=
  propLogic68 _ _ _ _ fact1302 fact1303 fact1317 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp8)))
private theorem fact1319 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic44 _ _ fact526 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact1320 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic2 _ _ fact1319 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp8)))
private theorem fact1321 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp27)) :=
  have _h2782 : Nonempty (sp49) := condition511
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp49)))
private theorem fact1322 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic22 _ _ fact1321 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp27)))
private theorem fact1323 : ¬(T2Space (sp8)) :=
  propLogic36 _ _ _ fact1301 fact1322 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1324 : TopologyByExample.DSpace (sp8) :=
  propLogic46 _ _ fact515 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact1325 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic44 _ _ fact516 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact1326 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic44 _ _ fact517 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact1327 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic22 _ _ fact518 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact1328 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic99 _ _ _ fact519 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact1329 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic44 _ _ fact520 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact1330 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic44 _ _ fact521 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact1331 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic44 _ _ fact522 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact1332 : CompactSpace (sp8) :=
  propLogic46 _ _ fact523 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact1333 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic44 _ _ fact524 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact1334 : ¬(PrespectralSpace (sp8)) :=
  propLogic44 _ _ fact525 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact1335 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic44 _ _ fact527 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact1336 : ¬(SecondCountableTopology (sp8)) :=
  propLogic44 _ _ fact532 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact1337 : ¬(IndiscreteTopology (sp8)) :=
  propLogic1 _ _ fact1336 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp8)))
private theorem fact1338 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic33 _ _ _ fact1302 fact1337 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp8)))
private theorem fact1339 : ¬(Finite (sp8)) :=
  propLogic44 _ _ fact529 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact1340 : ¬(Countable (sp8)) :=
  propLogic44 _ _ fact530 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact1341 : FirstCountableTopology (sp8) :=
  propLogic46 _ _ fact531 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact1342 : BaireSpace (sp8) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact1343 : T0Space (sp8) :=
  propLogic46 _ _ fact534 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact1344 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic17 _ _ fact1155 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1345 : Nonempty (sp40) := by
  have h2830 : Nonempty TopologyByExample.HalfDisc := condition361
  let : Nonempty TopologyByExample.HalfDisc := h2830
  have h2829 : Nonempty (sp40) := inferInstance
  exact h2829
private theorem fact1346 : ¬(T1Space (sp19)) :=
  have _h2831 : Nonempty (sp40) := condition1345
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact1347 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2834 : Nonempty (sp40) := condition1345
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact1348 : ¬(T2Space (sp19)) :=
  have _h2837 : Nonempty (sp40) := condition1345
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact1349 : TopologyByExample.DSpace (sp19) :=
  propLogic7 _ _ fact1159 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact1350 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic7 _ _ fact1161 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact1351 : TopologyByExample.SoberSpace (sp19) :=
  propLogic7 _ _ fact1162 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact1352 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic17 _ _ fact1163 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact1353 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic17 _ _ fact1164 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact1354 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic17 _ _ fact1165 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact1355 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic17 _ _ fact1166 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact1356 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic17 _ _ fact1167 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact1357 : CompactSpace (sp19) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact1358 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic17 _ _ fact1169 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact1359 : ¬(PrespectralSpace (sp19)) :=
  propLogic17 _ _ fact1170 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact1360 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic17 _ _ fact1171 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact1361 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic17 _ _ fact1172 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact1362 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2866 : Nonempty (sp40) := condition1345
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1363 : ¬(Finite (sp19)) :=
  propLogic17 _ _ fact1174 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact1364 : ¬(Countable (sp19)) :=
  propLogic17 _ _ fact1175 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact1365 : FirstCountableTopology (sp19) :=
  propLogic7 _ _ fact1176 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact1366 : ¬(SecondCountableTopology (sp19)) :=
  propLogic17 _ _ fact1177 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact1367 : BaireSpace (sp19) :=
  propLogic7 _ _ fact1178 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact1368 : T0Space (sp19) :=
  propLogic7 _ _ fact1179 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact1369 : TopologyByExample.TDSpace (sp36) :=
  propLogic7 _ _ fact1204 («conditional_rule.open-extension-t-d» (X := (sp63)))
private theorem fact1370 : ¬(T1Space (sp36)) :=
  have _h2883 : Nonempty (sp63) := condition485
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact1371 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h2886 : Nonempty (sp63) := condition485
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact1372 : ¬(T2Space (sp36)) :=
  have _h2889 : Nonempty (sp63) := condition485
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact1373 : TopologyByExample.DSpace (sp36) :=
  propLogic7 _ _ fact353 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact1374 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic7 _ _ fact1208 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact1375 : TopologyByExample.SoberSpace (sp36) :=
  propLogic7 _ _ fact1209 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact1376 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic17 _ _ fact1210 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact1377 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic17 _ _ fact1211 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact1378 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic17 _ _ fact1212 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact1379 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic17 _ _ fact1213 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact1380 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic17 _ _ fact363 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact1381 : CompactSpace (sp36) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact1382 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic17 _ _ fact367 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact1383 : ¬(PrespectralSpace (sp36)) :=
  propLogic17 _ _ fact369 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact1384 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic17 _ _ fact371 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact1385 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic17 _ _ fact373 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact1386 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h2918 : Nonempty (sp63) := condition485
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1387 : ¬(Finite (sp36)) :=
  propLogic17 _ _ fact1215 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact1388 : ¬(Countable (sp36)) :=
  propLogic17 _ _ fact377 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact1389 : FirstCountableTopology (sp36) :=
  propLogic7 _ _ fact379 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact1390 : ¬(SecondCountableTopology (sp36)) :=
  propLogic17 _ _ fact381 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact1391 : BaireSpace (sp36) :=
  propLogic7 _ _ fact1216 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact1392 : T0Space (sp36) :=
  propLogic7 _ _ fact384 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact1393 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic17 _ _ fact535 («conditional_rule.closed-extension-t-d» (X := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1394 : Nonempty (sp61) := by
  have h2937 : Nonempty TopologyByExample.Helly.Space := condition569
  let : Nonempty TopologyByExample.Helly.Space := h2937
  have h2938 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2938
  have h2936 : Nonempty (sp61) := inferInstance
  exact h2936
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1395 : Nonempty (sp14) := by
  have h2939 : Nonempty (sp61) := condition1394
  let : Nonempty (sp61) := h2939
  have h2935 : Nonempty (sp14) := inferInstance
  exact h2935
private theorem fact1396 : ¬(T1Space (sp3)) :=
  have _h2940 : Nonempty (sp14) := condition1395
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact1397 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2943 : Nonempty (sp14) := condition1395
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact1398 : ¬(T2Space (sp3)) :=
  have _h2946 : Nonempty (sp14) := condition1395
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact1399 : TopologyByExample.DSpace (sp3) :=
  propLogic7 _ _ fact543 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1400 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic17 _ _ fact544 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1401 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic17 _ _ fact545 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1402 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic16 _ _ fact546 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1403 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic24 _ _ _ fact547 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1404 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic17 _ _ fact548 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1405 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic17 _ _ fact549 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1406 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic7 _ _ fact556 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1407 : CompactSpace (sp3) :=
  propLogic7 _ _ fact558 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1408 : LocallyCompactSpace (sp3) :=
  propLogic7 _ _ fact560 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1409 : ¬(PrespectralSpace (sp3)) :=
  propLogic17 _ _ fact571 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1410 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic17 _ _ fact573 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1411 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic17 _ _ fact575 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1412 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2975 : Nonempty (sp14) := condition1395
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1413 : ¬(Finite (sp3)) :=
  propLogic17 _ _ fact577 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1414 : ¬(Countable (sp3)) :=
  propLogic17 _ _ fact579 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1415 : FirstCountableTopology (sp3) :=
  propLogic7 _ _ fact582 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1416 : ¬(SecondCountableTopology (sp3)) :=
  propLogic17 _ _ fact586 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1417 : BaireSpace (sp3) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1418 : T0Space (sp3) :=
  propLogic7 _ _ fact590 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1419 : TopologyByExample.TDSpace (sp17) :=
  propLogic7 _ _ fact627 («conditional_rule.closed-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1420 : Nonempty (sp44) := by
  have h2993 : Nonempty TopologyByExample.Helly.Space := condition569
  let : Nonempty TopologyByExample.Helly.Space := h2993
  have h2992 : Nonempty (sp44) := inferInstance
  exact h2992
private theorem fact1421 : ¬(T1Space (sp17)) :=
  have _h2994 : Nonempty (sp44) := condition1420
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1422 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2997 : Nonempty (sp44) := condition1420
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1423 : ¬(T2Space (sp17)) :=
  have _h3000 : Nonempty (sp44) := condition1420
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1424 : TopologyByExample.DSpace (sp17) :=
  propLogic7 _ _ fact631 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1425 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic17 _ _ fact632 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1426 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic17 _ _ fact633 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1427 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic16 _ _ fact634 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1428 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic24 _ _ _ fact635 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1429 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic17 _ _ fact636 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1430 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic17 _ _ fact637 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1431 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic7 _ _ fact638 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1432 : CompactSpace (sp17) :=
  propLogic7 _ _ fact639 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1433 : LocallyCompactSpace (sp17) :=
  propLogic7 _ _ fact640 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1434 : ¬(PrespectralSpace (sp17)) :=
  propLogic17 _ _ fact641 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1435 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic17 _ _ fact642 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1436 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic17 _ _ fact643 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1437 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h3029 : Nonempty (sp44) := condition1420
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1438 : ¬(Finite (sp17)) :=
  propLogic17 _ _ fact645 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1439 : ¬(Countable (sp17)) :=
  propLogic17 _ _ fact646 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1440 : FirstCountableTopology (sp17) :=
  propLogic7 _ _ fact647 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1441 : ¬(SecondCountableTopology (sp17)) :=
  propLogic17 _ _ fact648 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1442 : BaireSpace (sp17) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1443 : T0Space (sp17) :=
  propLogic7 _ _ fact650 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1444 : TopologyByExample.TDSpace (sp59) :=
  propLogic10 _ _ _ fact591 Shared03.fact206 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1445 : ¬(T1Space (sp59)) :=
  have _h3046 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3047 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic26 _ _ _ Shared03.fact207 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1446 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h3050 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3051 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic56 _ _ _ Shared03.fact201 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1447 : ¬(T2Space (sp59)) :=
  have _h3054 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3055 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic26 _ _ _ Shared03.fact208 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1448 : TopologyByExample.DSpace (sp59) :=
  propLogic10 _ _ _ fact541 Shared03.fact198 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1449 : TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact561 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Helly.Space)))
private theorem fact1450 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic10 _ _ _ fact1449 Shared03.fact210 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1451 : TopologyByExample.SoberSpace (sp59) :=
  propLogic10 _ _ _ fact616 Shared03.fact204 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1452 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h3066 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3067 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact603 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1453 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h3070 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3071 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic32 _ _ _ _ _ fact605 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1454 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h3074 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3075 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact608 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1455 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h3078 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3079 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact607 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1456 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic10 _ _ _ fact554 Shared03.fact196 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1457 : CompactSpace (sp59) :=
  propLogic10 _ _ _ fact550 Shared03.fact193 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1458 : LocallyCompactSpace (sp59) :=
  propLogic10 _ _ _ fact553 Shared03.fact195 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1459 : ¬(PrespectralSpace (sp59)) :=
  have _h3088 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3089 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact568 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1460 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h3092 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3093 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic30 _ _ _ _ _ Shared03.fact192 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1461 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h3096 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3097 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact617 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1462 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h3100 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3101 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact567 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1463 : ¬(Finite (sp59)) :=
  have _h3104 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3105 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact620 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1464 : ¬(Countable (sp59)) :=
  have _h3108 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3109 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic14 _ _ _ fact601 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1465 : FirstCountableTopology (sp59) :=
  propLogic10 _ _ _ fact580 Shared03.fact200 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1466 : ¬(SecondCountableTopology (sp59)) :=
  have _h3114 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic22 _ _ fact584 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1467 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact550 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact1468 : BaireSpace TopologyByExample.Helly.Space :=
  propLogic10 _ _ _ fact1467 fact552 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.Helly.Space)))
private theorem fact1469 : BaireSpace (sp59) :=
  have _h3121 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3122 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition901
  propLogic50 _ _ _ _ _ _ _ fact1468 Shared03.fact195 Shared03.fact210 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1470 : T0Space (sp59) :=
  propLogic10 _ _ _ fact588 Shared03.fact205 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1471 : TopologyByExample.TDSpace (sp61) :=
  propLogic11 _ _ _ fact591 Shared03.fact590 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1472 : T1Space (sp61) :=
  propLogic11 _ _ _ fact540 Shared03.fact535 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1473 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h3131 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3132 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic63 _ _ _ Shared03.fact575 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1474 : ¬(T2Space (sp61)) :=
  have _h3135 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3136 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact596 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1475 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic11 _ _ _ fact1449 Shared03.fact549 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1476 : TopologyByExample.SoberSpace (sp61) :=
  propLogic11 _ _ _ fact616 Shared03.fact548 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1477 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h3143 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3144 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact538 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1478 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h3147 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3148 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic67 _ _ _ _ _ Shared03.fact580 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1479 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h3151 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3152 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact543 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1480 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h3155 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3156 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact542 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1481 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h3159 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3160 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact536 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1482 : ¬(Finite (sp61)) :=
  have _h3163 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3164 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact569 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1483 : BaireSpace (sp61) :=
  have _h3167 : Nonempty TopologyByExample.Helly.Space := condition569
  have _h3168 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic61 _ _ _ _ _ _ _ fact1468 Shared03.fact547 Shared03.fact549 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1484 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic17 _ _ fact651 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1485 : ¬(T1Space (sp42)) :=
  have _h3173 : Nonempty (sp66) := condition773
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1486 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3176 : Nonempty (sp66) := condition773
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1487 : ¬(T2Space (sp42)) :=
  have _h3179 : Nonempty (sp66) := condition773
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1488 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic17 _ _ fact655 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1489 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic17 _ _ fact656 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1490 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic17 _ _ fact657 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1491 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic16 _ _ fact658 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1492 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic24 _ _ _ fact659 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1493 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic17 _ _ fact660 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1494 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic17 _ _ fact661 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1495 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic17 _ _ fact662 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1496 : ¬(CompactSpace (sp42)) :=
  propLogic17 _ _ fact663 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1497 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic17 _ _ fact664 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1498 : ¬(PrespectralSpace (sp42)) :=
  propLogic17 _ _ fact665 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1499 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic7 _ _ fact667 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1500 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic17 _ _ fact668 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1501 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3208 : Nonempty (sp66) := condition773
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1502 : ¬(Finite (sp42)) :=
  propLogic17 _ _ fact670 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1503 : ¬(Countable (sp42)) :=
  propLogic17 _ _ fact671 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1504 : FirstCountableTopology (sp42) :=
  propLogic7 _ _ fact672 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1505 : ¬(SecondCountableTopology (sp42)) :=
  propLogic17 _ _ fact673 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1506 : BaireSpace (sp42) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1507 : T0Space (sp42) :=
  propLogic7 _ _ fact675 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1508 : TopologyByExample.TDSpace (sp58) :=
  propLogic19 _ _ _ fact281 Shared03.fact589 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1509 : ¬(T1Space (sp58)) :=
  propLogic15 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1510 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact628 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1511 : ¬(T2Space (sp58)) :=
  propLogic15 _ _ _ Shared03.fact639 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1512 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact567 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1513 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact586 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1514 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact587 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1515 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic21 _ _ _ fact274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1516 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact624 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1517 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic21 _ _ _ fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1518 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic21 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1519 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic21 _ _ _ fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1520 : ¬(CompactSpace (sp58)) :=
  propLogic21 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1521 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic21 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1522 : ¬(PrespectralSpace (sp58)) :=
  propLogic21 _ _ _ fact289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1523 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic19 _ _ _ fact666 Shared01.fact242 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1524 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic21 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1525 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact647 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1526 : ¬(Finite (sp58)) :=
  propLogic15 _ _ _ Shared03.fact625 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1527 : ¬(Countable (sp58)) :=
  propLogic15 _ _ _ Shared03.fact621 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1528 : FirstCountableTopology (sp58) :=
  propLogic19 _ _ _ fact314 Shared03.fact571 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1529 : ¬(SecondCountableTopology (sp58)) :=
  propLogic15 _ _ _ Shared03.fact583 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1530 : BaireSpace (sp58) :=
  propLogic19 _ _ _ fact1104 Shared03.fact545 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1531 : T0Space (sp58) :=
  propLogic19 _ _ _ fact322 Shared03.fact585 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1532 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic17 _ _ fact700 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1533 : ¬(T1Space (sp28)) :=
  have _h3273 : Nonempty (sp52) := condition798
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1534 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h3276 : Nonempty (sp52) := condition798
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1535 : ¬(T2Space (sp28)) :=
  have _h3279 : Nonempty (sp52) := condition798
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1536 : TopologyByExample.DSpace (sp28) :=
  propLogic7 _ _ fact704 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1537 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic17 _ _ fact705 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1538 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic17 _ _ fact706 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1539 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic16 _ _ fact707 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1540 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic24 _ _ _ fact708 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1541 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic17 _ _ fact709 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1542 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic17 _ _ fact710 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1543 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic17 _ _ fact711 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1544 : ¬(CompactSpace (sp28)) :=
  propLogic17 _ _ fact712 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1545 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic17 _ _ fact713 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1546 : ¬(PrespectralSpace (sp28)) :=
  propLogic17 _ _ fact714 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1547 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic7 _ _ fact715 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1548 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic17 _ _ fact716 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1549 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h3308 : Nonempty (sp52) := condition798
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1550 : ¬(Finite (sp28)) :=
  propLogic17 _ _ fact718 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1551 : ¬(Countable (sp28)) :=
  propLogic17 _ _ fact719 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1552 : FirstCountableTopology (sp28) :=
  propLogic7 _ _ fact720 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1553 : ¬(SecondCountableTopology (sp28)) :=
  propLogic17 _ _ fact721 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1554 : BaireSpace (sp28) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1555 : T0Space (sp28) :=
  propLogic7 _ _ fact723 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1556 : TopologyByExample.TDSpace (sp55) :=
  propLogic7 _ _ fact748 («conditional_rule.closed-extension-t-d» (X := (sp71)))
private theorem fact1557 : ¬(T1Space (sp55)) :=
  have _h3325 : Nonempty (sp71) := condition823
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp71)))
private theorem fact1558 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h3328 : Nonempty (sp71) := condition823
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp71)))
private theorem fact1559 : ¬(T2Space (sp55)) :=
  have _h3331 : Nonempty (sp71) := condition823
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp71)))
private theorem fact1560 : TopologyByExample.DSpace (sp55) :=
  propLogic7 _ _ fact752 («conditional_rule.closed-extension-d-space» (X := (sp71)))
private theorem fact1561 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic17 _ _ fact753 («conditional_rule.closed-extension-well-filtered» (X := (sp71)))
private theorem fact1562 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic17 _ _ fact754 («conditional_rule.closed-extension-sober» (X := (sp71)))
private theorem fact1563 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic16 _ _ fact755 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp71)))
private theorem fact1564 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic24 _ _ _ fact756 («conditional_rule.closed-extension-scott» (X := (sp71)))
private theorem fact1565 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic17 _ _ fact757 («conditional_rule.closed-extension-b-space» (X := (sp71)))
private theorem fact1566 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic17 _ _ fact758 («conditional_rule.closed-extension-c-space» (X := (sp71)))
private theorem fact1567 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic17 _ _ fact759 («conditional_rule.closed-extension-core-compact» (X := (sp71)))
private theorem fact1568 : ¬(CompactSpace (sp55)) :=
  propLogic17 _ _ fact760 («conditional_rule.closed-extension-compact» (X := (sp71)))
private theorem fact1569 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic17 _ _ fact761 («conditional_rule.closed-extension-locally-compact» (X := (sp71)))
private theorem fact1570 : ¬(PrespectralSpace (sp55)) :=
  propLogic17 _ _ fact762 («conditional_rule.closed-extension-compact-open-basis» (X := (sp71)))
private theorem fact1571 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic7 _ _ fact763 («conditional_rule.closed-extension-coherent» (X := (sp71)))
private theorem fact1572 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic17 _ _ fact764 («conditional_rule.closed-extension-noetherian» (X := (sp71)))
private theorem fact1573 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h3360 : Nonempty (sp71) := condition823
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact1574 : ¬(Finite (sp55)) :=
  propLogic17 _ _ fact766 («conditional_rule.closed-extension-finite» (X := (sp71)))
private theorem fact1575 : ¬(Countable (sp55)) :=
  propLogic17 _ _ fact767 («conditional_rule.closed-extension-countable» (X := (sp71)))
private theorem fact1576 : FirstCountableTopology (sp55) :=
  propLogic7 _ _ fact768 («conditional_rule.closed-extension-first-countable» (X := (sp71)))
private theorem fact1577 : ¬(SecondCountableTopology (sp55)) :=
  propLogic17 _ _ fact769 («conditional_rule.closed-extension-second-countable» (X := (sp71)))
private theorem fact1578 : BaireSpace (sp55) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp71)))
private theorem fact1579 : T0Space (sp55) :=
  propLogic7 _ _ fact771 («conditional_rule.closed-extension-t0» (X := (sp71)))
private theorem fact1580 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic26 _ _ _ Shared03.fact531 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1581 : ¬(T1Space (sp65)) :=
  propLogic26 _ _ _ Shared01.fact335 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1582 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic26 _ _ _ Shared01.fact333 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1583 : ¬(T2Space (sp65)) :=
  propLogic26 _ _ _ Shared01.fact336 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1584 : TopologyByExample.DSpace (sp65) :=
  propLogic49 _ _ _ fact352 Shared02.fact1127 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1585 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic49 _ _ _ fact1160 Shared02.fact1129 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1586 : TopologyByExample.SoberSpace (sp65) :=
  propLogic49 _ _ _ fact296 Shared02.fact1128 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1587 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic14 _ _ _ fact274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1588 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic14 _ _ _ fact282 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1589 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic14 _ _ _ fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1590 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic14 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1591 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic14 _ _ _ fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1592 : ¬(CompactSpace (sp65)) :=
  propLogic14 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1593 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic14 _ _ _ fact293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1594 : ¬(PrespectralSpace (sp65)) :=
  propLogic14 _ _ _ fact289 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1595 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic49 _ _ _ fact666 Shared03.fact1101 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1596 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic14 _ _ _ fact305 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1597 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic14 _ _ _ fact288 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1598 : ¬(Finite (sp65)) :=
  propLogic14 _ _ _ fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1599 : ¬(Countable (sp65)) :=
  propLogic14 _ _ _ fact312 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1600 : FirstCountableTopology (sp65) :=
  propLogic49 _ _ _ fact314 Shared02.fact1157 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1601 : ¬(SecondCountableTopology (sp65)) :=
  propLogic14 _ _ _ fact319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1602 : BaireSpace (sp65) :=
  propLogic49 _ _ _ fact1104 Shared02.fact1130 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1603 : T0Space (sp65) :=
  propLogic49 _ _ _ fact322 Shared03.fact533 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1604 : TopologyByExample.TDSpace (sp68) :=
  propLogic46 _ _ fact281 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1605 : ¬(T1Space (sp68)) :=
  have _h3425 : Nonempty TopologyByExample.HalfDisc := condition361
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1606 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h3428 : Nonempty TopologyByExample.HalfDisc := condition361
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1607 : ¬(T2Space (sp68)) :=
  have _h3431 : Nonempty TopologyByExample.HalfDisc := condition361
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1608 : TopologyByExample.DSpace (sp68) :=
  propLogic46 _ _ fact352 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1609 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic46 _ _ fact1160 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1610 : TopologyByExample.SoberSpace (sp68) :=
  propLogic46 _ _ fact296 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1611 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic22 _ _ fact274 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1612 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic99 _ _ _ fact282 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1613 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic44 _ _ fact290 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1614 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic44 _ _ fact294 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1615 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic44 _ _ fact297 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1616 : ¬(CompactSpace (sp68)) :=
  propLogic44 _ _ fact300 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1617 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic44 _ _ fact293 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1618 : ¬(PrespectralSpace (sp68)) :=
  propLogic44 _ _ fact289 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1619 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic46 _ _ fact666 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1620 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic44 _ _ fact305 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1621 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h3460 : Nonempty TopologyByExample.HalfDisc := condition361
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1622 : ¬(Finite (sp68)) :=
  propLogic44 _ _ fact308 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1623 : ¬(Countable (sp68)) :=
  propLogic44 _ _ fact312 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1624 : FirstCountableTopology (sp68) :=
  propLogic46 _ _ fact314 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1625 : ¬(SecondCountableTopology (sp68)) :=
  propLogic44 _ _ fact319 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1626 : BaireSpace (sp68) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1627 : T0Space (sp68) :=
  propLogic46 _ _ fact322 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1628 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic44 _ _ fact772 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1629 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic44 _ _ fact777 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1630 : ¬(T1Space (sp18)) :=
  propLogic2 _ _ fact1629 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp18)))
private theorem fact1631 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic44 _ _ fact778 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1632 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic1 _ _ fact1631 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp18)))
private theorem fact1633 : TopologyByExample.PathPreconnectedSpace (sp18) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp45)))
private theorem fact1634 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45)) :=
  have _h3489 : Nonempty (sp66) := condition773
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp66)))
private theorem fact1635 : ¬(TopologyByExample.ArcConnectedSpace (sp18)) :=
  propLogic22 _ _ fact1634 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp45)))
private theorem fact1636 : ¬(T2Space (sp18)) :=
  propLogic36 _ _ _ fact1633 fact1635 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp18)))
private theorem fact1637 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic44 _ _ fact779 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1638 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic22 _ _ fact780 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1639 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic99 _ _ _ fact781 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1640 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic44 _ _ fact782 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1641 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic44 _ _ fact783 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1642 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic44 _ _ fact784 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1643 : CompactSpace (sp18) :=
  propLogic46 _ _ fact785 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1644 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic44 _ _ fact786 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1645 : ¬(PrespectralSpace (sp18)) :=
  propLogic44 _ _ fact787 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1646 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic46 _ _ fact788 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1647 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic44 _ _ fact789 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1648 : PreconnectedSpace (sp18) :=
  propLogic0 _ _ fact1633 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp18)))
private theorem fact1649 : ¬(SecondCountableTopology (sp18)) :=
  propLogic44 _ _ fact794 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1650 : ¬(IndiscreteTopology (sp18)) :=
  propLogic1 _ _ fact1649 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp18)))
private theorem fact1651 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic33 _ _ _ fact1648 fact1650 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp18)))
private theorem fact1652 : ¬(Finite (sp18)) :=
  propLogic44 _ _ fact791 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1653 : ¬(Countable (sp18)) :=
  propLogic44 _ _ fact792 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1654 : FirstCountableTopology (sp18) :=
  propLogic46 _ _ fact793 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1655 : BaireSpace (sp18) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1656 : T0Space (sp18) :=
  propLogic46 _ _ fact796 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1657 : TopologyByExample.TDSpace (sp33) :=
  propLogic7 _ _ fact1508 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1658 : Nonempty (sp58) := by
  have h3537 : Nonempty TopologyByExample.HalfDisc := condition361
  let : Nonempty TopologyByExample.HalfDisc := h3537
  have h3536 : Nonempty (sp58) := inferInstance
  exact h3536
private theorem fact1659 : ¬(T1Space (sp33)) :=
  have _h3538 : Nonempty (sp58) := condition1658
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact1660 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3541 : Nonempty (sp58) := condition1658
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact1661 : ¬(T2Space (sp33)) :=
  have _h3544 : Nonempty (sp58) := condition1658
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact1662 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic17 _ _ fact1512 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact1663 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic17 _ _ fact1513 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact1664 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic17 _ _ fact1514 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact1665 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic17 _ _ fact1515 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact1666 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic17 _ _ fact1516 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact1667 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic17 _ _ fact1517 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact1668 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic17 _ _ fact1518 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact1669 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic17 _ _ fact1519 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact1670 : CompactSpace (sp33) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact1671 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic17 _ _ fact1521 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact1672 : ¬(PrespectralSpace (sp33)) :=
  propLogic17 _ _ fact1522 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact1673 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic7 _ _ fact1523 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact1674 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic17 _ _ fact1524 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact1675 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3573 : Nonempty (sp58) := condition1658
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1676 : ¬(Finite (sp33)) :=
  propLogic17 _ _ fact1526 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact1677 : ¬(Countable (sp33)) :=
  propLogic17 _ _ fact1527 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact1678 : FirstCountableTopology (sp33) :=
  propLogic7 _ _ fact1528 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact1679 : ¬(SecondCountableTopology (sp33)) :=
  propLogic17 _ _ fact1529 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact1680 : BaireSpace (sp33) :=
  propLogic7 _ _ fact1530 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact1681 : T0Space (sp33) :=
  propLogic7 _ _ fact1531 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact1682 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic44 _ _ fact797 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact1683 : ¬(T1Space (sp10)) :=
  propLogic2 _ _ fact1682 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp10)))
private theorem fact1684 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic44 _ _ fact803 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1685 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic1 _ _ fact1684 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp10)))
private theorem fact1686 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp31)))
private theorem fact1687 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp31)) :=
  have _h3600 : Nonempty (sp52) := condition798
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp52)))
private theorem fact1688 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic22 _ _ fact1687 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp31)))
private theorem fact1689 : ¬(T2Space (sp10)) :=
  propLogic36 _ _ _ fact1686 fact1688 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact1690 : TopologyByExample.DSpace (sp10) :=
  propLogic46 _ _ fact802 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1691 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic44 _ _ fact804 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1692 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic22 _ _ fact805 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1693 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic99 _ _ _ fact806 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1694 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic44 _ _ fact807 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1695 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic44 _ _ fact808 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1696 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic44 _ _ fact809 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1697 : CompactSpace (sp10) :=
  propLogic46 _ _ fact810 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1698 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic44 _ _ fact811 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1699 : ¬(PrespectralSpace (sp10)) :=
  propLogic44 _ _ fact812 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1700 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic46 _ _ fact813 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1701 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic44 _ _ fact814 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1702 : PreconnectedSpace (sp10) :=
  propLogic0 _ _ fact1686 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp10)))
private theorem fact1703 : ¬(SecondCountableTopology (sp10)) :=
  propLogic44 _ _ fact819 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1704 : ¬(IndiscreteTopology (sp10)) :=
  propLogic1 _ _ fact1703 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp10)))
private theorem fact1705 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic33 _ _ _ fact1702 fact1704 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp10)))
private theorem fact1706 : ¬(Finite (sp10)) :=
  propLogic44 _ _ fact816 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1707 : ¬(Countable (sp10)) :=
  propLogic44 _ _ fact817 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1708 : FirstCountableTopology (sp10) :=
  propLogic46 _ _ fact818 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1709 : BaireSpace (sp10) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1710 : T0Space (sp10) :=
  propLogic46 _ _ fact821 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1711 : TopologyByExample.TDSpace (sp32) :=
  propLogic46 _ _ fact822 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1712 : TopologyByExample.PathPreconnectedSpace (sp32) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp57)))
private theorem fact1713 : PreconnectedSpace (sp32) :=
  propLogic0 _ _ fact1712 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp32)))
private theorem fact1714 : TopologyByExample.HasIsolatedPoint (sp32) :=
  propLogic18 _ («conditional_rule.closed-extension-isolated-point» (X := (sp57)))
private theorem fact1715 : PreconnectedSpace (sp57) :=
  propLogic18 _ («conditional_rule.open-extension-connected» (X := (sp71)))
private theorem fact1716 : ¬(TotallyDisconnectedSpace (sp71)) :=
  propLogic15 _ _ _ Shared02.fact209 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1717 : ¬(TopologyByExample.HasDispersionPoint (sp57)) :=
  propLogic120 _ _ fact1716 («conditional_rule.open-extension-dispersion-point» (X := (sp71)))
private theorem fact1718 : ¬(CompletelyNormalSpace (sp71)) :=
  propLogic15 _ _ _ Shared02.fact194 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1719 : ¬(CompletelyNormalSpace (sp57)) :=
  propLogic17 _ _ fact1718 («conditional_rule.open-extension-completely-normal» (X := (sp71)))
private theorem fact1720 : ¬(TopologyByExample.BiconnectedSpace (sp57)) :=
  propLogic122 _ _ _ _ fact824 fact1717 fact1719 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp57)) (h1 := h1) (h3 := h3))
private theorem fact1721 : ¬(TopologyByExample.BiconnectedSpace (sp32)) :=
  propLogic123 _ _ _ fact1715 fact1720 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp57)))
private theorem fact1722 : ¬(Subsingleton (sp32)) :=
  propLogic2 _ _ fact1721 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp32)))
private theorem fact1723 : ¬(T1Space (sp32)) :=
  propLogic68 _ _ _ _ fact1713 fact1714 fact1722 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp32)))
private theorem fact1724 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic44 _ _ fact828 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1725 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic1 _ _ fact1724 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp32)))
private theorem fact1726 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp57)) :=
  have _h3679 : Nonempty (sp71) := condition823
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp71)))
private theorem fact1727 : ¬(TopologyByExample.ArcConnectedSpace (sp32)) :=
  propLogic22 _ _ fact1726 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp57)))
private theorem fact1728 : ¬(T2Space (sp32)) :=
  propLogic36 _ _ _ fact1712 fact1727 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp32)))
private theorem fact1729 : TopologyByExample.DSpace (sp32) :=
  propLogic46 _ _ fact827 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1730 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic44 _ _ fact829 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1731 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic22 _ _ fact830 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1732 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic99 _ _ _ fact831 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1733 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic44 _ _ fact832 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1734 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic44 _ _ fact833 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1735 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic44 _ _ fact834 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1736 : CompactSpace (sp32) :=
  propLogic46 _ _ fact835 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1737 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic44 _ _ fact836 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1738 : ¬(PrespectralSpace (sp32)) :=
  propLogic44 _ _ fact837 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1739 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic46 _ _ fact838 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1740 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic44 _ _ fact839 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1741 : ¬(SecondCountableTopology (sp32)) :=
  propLogic44 _ _ fact844 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1742 : ¬(IndiscreteTopology (sp32)) :=
  propLogic1 _ _ fact1741 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp32)))
private theorem fact1743 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic33 _ _ _ fact1713 fact1742 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp32)))
private theorem fact1744 : ¬(Finite (sp32)) :=
  propLogic44 _ _ fact841 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1745 : ¬(Countable (sp32)) :=
  propLogic44 _ _ fact842 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1746 : FirstCountableTopology (sp32) :=
  propLogic46 _ _ fact843 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1747 : BaireSpace (sp32) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1748 : T0Space (sp32) :=
  propLogic46 _ _ fact846 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1749 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic17 _ _ fact1580 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1750 : Nonempty (sp65) := by
  have h3727 : Nonempty TopologyByExample.HalfDisc := condition361
  let : Nonempty TopologyByExample.HalfDisc := h3727
  have h3726 : Nonempty (sp65) := inferInstance
  exact h3726
private theorem fact1751 : ¬(T1Space (sp43)) :=
  have _h3728 : Nonempty (sp65) := condition1750
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact1752 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h3731 : Nonempty (sp65) := condition1750
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact1753 : ¬(T2Space (sp43)) :=
  have _h3734 : Nonempty (sp65) := condition1750
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact1754 : TopologyByExample.DSpace (sp43) :=
  propLogic7 _ _ fact1584 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact1755 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic7 _ _ fact1585 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact1756 : TopologyByExample.SoberSpace (sp43) :=
  propLogic7 _ _ fact1586 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact1757 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic17 _ _ fact1587 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact1758 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic17 _ _ fact1588 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact1759 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic17 _ _ fact1589 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact1760 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic17 _ _ fact1590 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact1761 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic17 _ _ fact1591 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact1762 : CompactSpace (sp43) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact1763 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic17 _ _ fact1593 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact1764 : ¬(PrespectralSpace (sp43)) :=
  propLogic17 _ _ fact1594 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact1765 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic7 _ _ fact1595 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact1766 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic17 _ _ fact1596 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact1767 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h3763 : Nonempty (sp65) := condition1750
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1768 : ¬(Finite (sp43)) :=
  propLogic17 _ _ fact1598 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact1769 : ¬(Countable (sp43)) :=
  propLogic17 _ _ fact1599 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact1770 : FirstCountableTopology (sp43) :=
  propLogic7 _ _ fact1600 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact1771 : ¬(SecondCountableTopology (sp43)) :=
  propLogic17 _ _ fact1601 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact1772 : BaireSpace (sp43) :=
  propLogic7 _ _ fact1602 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact1773 : T0Space (sp43) :=
  propLogic7 _ _ fact1603 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact1774 : TopologyByExample.TDSpace (sp69) :=
  propLogic7 _ _ fact281 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1775 : ¬(T1Space (sp69)) :=
  have _h3780 : Nonempty TopologyByExample.HalfDisc := condition361
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1776 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h3783 : Nonempty TopologyByExample.HalfDisc := condition361
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1777 : ¬(T2Space (sp69)) :=
  have _h3786 : Nonempty TopologyByExample.HalfDisc := condition361
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1778 : TopologyByExample.DSpace (sp69) :=
  propLogic7 _ _ fact352 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1779 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic7 _ _ fact1160 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1780 : TopologyByExample.SoberSpace (sp69) :=
  propLogic7 _ _ fact296 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1781 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic17 _ _ fact274 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1782 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic17 _ _ fact282 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1783 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic17 _ _ fact290 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1784 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic17 _ _ fact294 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1785 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic17 _ _ fact297 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1786 : CompactSpace (sp69) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1787 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic17 _ _ fact293 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1788 : ¬(PrespectralSpace (sp69)) :=
  propLogic17 _ _ fact289 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1789 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic7 _ _ fact666 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1790 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic17 _ _ fact305 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1791 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h3815 : Nonempty TopologyByExample.HalfDisc := condition361
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1792 : ¬(Finite (sp69)) :=
  propLogic17 _ _ fact308 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1793 : ¬(Countable (sp69)) :=
  propLogic17 _ _ fact312 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1794 : FirstCountableTopology (sp69) :=
  propLogic7 _ _ fact314 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1795 : ¬(SecondCountableTopology (sp69)) :=
  propLogic17 _ _ fact319 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1796 : BaireSpace (sp69) :=
  propLogic7 _ _ fact1104 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1797 : T0Space (sp69) :=
  propLogic7 _ _ fact322 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1798 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic17 _ _ fact847 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1799 : Nonempty (sp50) := by
  have h3833 : Nonempty TopologyByExample.Helly.Space := condition569
  let : Nonempty TopologyByExample.Helly.Space := h3833
  have h3832 : Nonempty (sp50) := inferInstance
  exact h3832
private theorem fact1800 : ¬(T1Space (sp26)) :=
  have _h3834 : Nonempty (sp50) := condition1799
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1801 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h3837 : Nonempty (sp50) := condition1799
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1802 : ¬(T2Space (sp26)) :=
  have _h3840 : Nonempty (sp50) := condition1799
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1803 : TopologyByExample.DSpace (sp26) :=
  propLogic7 _ _ fact851 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1804 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic17 _ _ fact852 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1805 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic17 _ _ fact853 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1806 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic16 _ _ fact854 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1807 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic24 _ _ _ fact855 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1808 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic17 _ _ fact856 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1809 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic17 _ _ fact857 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1810 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic7 _ _ fact858 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1811 : CompactSpace (sp26) :=
  propLogic7 _ _ fact859 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1812 : LocallyCompactSpace (sp26) :=
  propLogic7 _ _ fact860 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1813 : ¬(PrespectralSpace (sp26)) :=
  propLogic17 _ _ fact861 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1814 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic7 _ _ fact863 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1815 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic17 _ _ fact864 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1816 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h3869 : Nonempty (sp50) := condition1799
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1817 : ¬(Finite (sp26)) :=
  propLogic17 _ _ fact866 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1818 : ¬(Countable (sp26)) :=
  propLogic17 _ _ fact867 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1819 : FirstCountableTopology (sp26) :=
  propLogic7 _ _ fact868 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1820 : ¬(SecondCountableTopology (sp26)) :=
  propLogic17 _ _ fact869 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1821 : BaireSpace (sp26) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1822 : T0Space (sp26) :=
  propLogic7 _ _ fact871 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1823 : TopologyByExample.TDSpace (sp53) :=
  propLogic7 _ _ fact872 («conditional_rule.closed-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1824 : Nonempty (sp70) := by
  have h3887 : Nonempty TopologyByExample.Helly.Space := condition569
  let : Nonempty TopologyByExample.Helly.Space := h3887
  have h3886 : Nonempty (sp70) := inferInstance
  exact h3886
private theorem fact1825 : ¬(T1Space (sp53)) :=
  have _h3888 : Nonempty (sp70) := condition1824
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1826 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h3891 : Nonempty (sp70) := condition1824
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1827 : ¬(T2Space (sp53)) :=
  have _h3894 : Nonempty (sp70) := condition1824
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1828 : TopologyByExample.DSpace (sp53) :=
  propLogic7 _ _ fact876 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1829 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic17 _ _ fact877 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1830 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic17 _ _ fact878 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1831 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic16 _ _ fact879 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1832 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic24 _ _ _ fact880 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1833 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic17 _ _ fact881 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1834 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic17 _ _ fact882 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1835 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic7 _ _ fact883 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1836 : CompactSpace (sp53) :=
  propLogic7 _ _ fact884 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1837 : LocallyCompactSpace (sp53) :=
  propLogic7 _ _ fact885 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1838 : ¬(PrespectralSpace (sp53)) :=
  propLogic17 _ _ fact886 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1839 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic7 _ _ fact887 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1840 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic17 _ _ fact888 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1841 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h3923 : Nonempty (sp70) := condition1824
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1842 : ¬(Finite (sp53)) :=
  propLogic17 _ _ fact890 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1843 : ¬(Countable (sp53)) :=
  propLogic17 _ _ fact891 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1844 : FirstCountableTopology (sp53) :=
  propLogic7 _ _ fact892 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1845 : ¬(SecondCountableTopology (sp53)) :=
  propLogic17 _ _ fact893 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1846 : BaireSpace (sp53) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1847 : T0Space (sp53) :=
  propLogic7 _ _ fact895 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1848 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic26 _ _ _ Shared03.fact531 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1849 : ¬(T1Space (sp64)) :=
  propLogic26 _ _ _ Shared01.fact335 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1850 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic26 _ _ _ Shared01.fact333 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1851 : ¬(T2Space (sp64)) :=
  propLogic26 _ _ _ Shared01.fact336 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1852 : TopologyByExample.DSpace (sp64) :=
  propLogic49 _ _ _ fact541 Shared02.fact1127 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1853 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic49 _ _ _ fact1449 Shared02.fact1129 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1854 : TopologyByExample.SoberSpace (sp64) :=
  propLogic49 _ _ _ fact616 Shared02.fact1128 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1855 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic14 _ _ _ fact603 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1856 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic14 _ _ _ fact605 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1857 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic14 _ _ _ fact608 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1858 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic14 _ _ _ fact607 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1859 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic49 _ _ _ fact554 Shared03.fact524 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1860 : CompactSpace (sp64) :=
  propLogic49 _ _ _ fact550 Shared03.fact517 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1861 : LocallyCompactSpace (sp64) :=
  propLogic49 _ _ _ fact553 Shared03.fact523 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1862 : ¬(PrespectralSpace (sp64)) :=
  propLogic14 _ _ _ fact568 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1863 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic49 _ _ _ fact862 Shared03.fact1101 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1864 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic14 _ _ _ fact617 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1865 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic14 _ _ _ fact567 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1866 : ¬(Finite (sp64)) :=
  propLogic14 _ _ _ fact620 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1867 : ¬(Countable (sp64)) :=
  propLogic14 _ _ _ fact601 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1868 : FirstCountableTopology (sp64) :=
  propLogic49 _ _ _ fact580 Shared02.fact1157 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1869 : ¬(SecondCountableTopology (sp64)) :=
  propLogic14 _ _ _ fact584 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1870 : BaireSpace (sp64) :=
  propLogic49 _ _ _ fact1468 Shared02.fact1130 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1871 : T0Space (sp64) :=
  propLogic49 _ _ _ fact588 Shared03.fact533 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1872 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3988 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3989 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3988
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3989
  have h3987 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3988
    let h_nonempty := h3989
    exact (inferInstance))
  exact h3987
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1873 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h3991 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h3991
private theorem fact1874 : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3990 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1872
  have _h3992 : Nonempty TopologyByExample.TwoLimitSequence := condition1873
  propLogic14 _ _ _ Shared03.fact1246 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1875 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h3995 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1872
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3995
  have h3996 : Nonempty TopologyByExample.TwoLimitSequence := condition1873
  let : Nonempty TopologyByExample.TwoLimitSequence := h3996
  have h3994 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h3994
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1876 : Nonempty TopologyByExample.Gao.Space := by
  have h3998 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h3998
private theorem fact1877 : ¬(TopologyByExample.TDSpace (sp35)) :=
  have _h3997 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h3999 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic14 _ _ _ fact1874 («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1878 : Countable TopologyByExample.Gao.Space := inferInstance
private theorem fact1879 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact1880 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact1879 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1881 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic33 _ _ _ fact1878 fact1880 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1882 : ¬(T1Space (sp35)) :=
  have _h4006 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4007 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic26 _ _ _ fact1881 («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1883 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1884 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem fact1885 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h4013 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic1 _ _ fact1884 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem fact1886 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogic25 _ _ _ fact1883 fact1885 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact1887 : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1886 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1888 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h4017 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4018 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic56 _ _ _ fact1887 («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1889 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact1878 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1890 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic25 _ _ _ fact1889 fact1880 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1891 : ¬(T2Space (sp35)) :=
  have _h4025 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4026 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic26 _ _ _ fact1890 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1892 : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4030 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1872
  have _h4031 : Nonempty TopologyByExample.TwoLimitSequence := condition1873
  propLogic14 _ _ _ Shared03.fact1243 («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1893 : ¬(TopologyByExample.DSpace (sp35)) :=
  have _h4033 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4034 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic14 _ _ _ fact1892 («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1894 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  have _h4037 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4038 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic57 _ _ _ _ _ fact1886 («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1895 : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1886 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1896 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  have _h4043 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4044 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic26 _ _ _ fact1895 («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1897 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem fact1898 : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1897 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1899 : ¬(AlexandrovDiscrete (sp35)) :=
  have _h4049 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4050 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic26 _ _ _ fact1898 («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1900 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4054 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1872
  have _h4055 : Nonempty TopologyByExample.TwoLimitSequence := condition1873
  propLogic57 _ _ _ _ _ Shared03.fact922 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1901 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  have _h4057 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4058 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic32 _ _ _ _ _ fact1900 («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1902 : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4062 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1872
  have _h4063 : Nonempty TopologyByExample.TwoLimitSequence := condition1873
  propLogic14 _ _ _ Shared03.fact1242 («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1903 : ¬(TopologyByExample.BSpace (sp35)) :=
  have _h4065 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4066 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic14 _ _ _ fact1902 («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1904 : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4070 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1872
  have _h4071 : Nonempty TopologyByExample.TwoLimitSequence := condition1873
  propLogic26 _ _ _ Shared03.fact907 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1905 : ¬(TopologyByExample.CSpace (sp35)) :=
  have _h4073 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4074 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic14 _ _ _ fact1904 («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1906 : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic10 _ _ _ Shared03.fact969 Shared03.fact872 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1907 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact1883 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1908 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic10 _ _ _ fact1906 fact1907 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1909 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact1879 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1910 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1909 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1911 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1910 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1912 : ¬(CompactSpace (sp35)) :=
  have _h4089 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4090 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic26 _ _ _ fact1911 («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1913 : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic10 _ _ _ Shared03.fact968 Shared03.fact871 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1914 : LocallyCompactSpace (sp35) :=
  propLogic10 _ _ _ fact1913 fact1883 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1915 : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4098 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1872
  have _h4099 : Nonempty TopologyByExample.TwoLimitSequence := condition1873
  propLogic14 _ _ _ Shared03.fact1241 («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1916 : ¬(PrespectralSpace (sp35)) :=
  have _h4101 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4102 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic14 _ _ _ fact1915 («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1917 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4106 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1872
  have _h4107 : Nonempty TopologyByExample.TwoLimitSequence := condition1873
  propLogic30 _ _ _ _ _ Shared03.fact865 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1918 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  have _h4109 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4110 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic51 _ _ _ _ _ fact1917 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1919 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact1911 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1920 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  have _h4115 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4116 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic26 _ _ _ fact1919 («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1921 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1922 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact1921 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1923 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic33 _ _ _ fact1922 fact1897 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1924 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h4123 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4124 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic26 _ _ _ fact1923 («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1925 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact1898 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Gao.Space)))
private theorem fact1926 : ¬(Finite (sp35)) :=
  have _h4129 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4130 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic26 _ _ _ fact1925 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1927 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic10 _ _ _ Shared03.fact972 Shared03.fact876 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1928 : Countable (sp35) :=
  propLogic10 _ _ _ fact1927 fact1878 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1929 : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic10 _ _ _ Shared02.fact129 Shared03.fact918 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1930 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem fact1931 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact1930 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem fact1932 : FirstCountableTopology (sp35) :=
  propLogic10 _ _ _ fact1929 fact1931 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1933 : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic10 _ _ _ Shared02.fact128 Shared03.fact874 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1934 : SecondCountableTopology (sp35) :=
  propLogic10 _ _ _ fact1933 fact1930 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1935 : ¬(BaireSpace (sp35)) :=
  have _h4147 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1875
  have _h4148 : Nonempty TopologyByExample.Gao.Space := condition1876
  propLogic59 _ _ _ _ _ _ _ fact1885 («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1936 : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic10 _ _ _ Shared03.fact975 Shared03.fact893 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1937 : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact1938 : T0Space (sp35) :=
  propLogic10 _ _ _ fact1936 fact1937 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
-- 00001100000000000000000: sum(free-ultrafilter-topology, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (48 : Nat).testBit i.val) :=
  Core.mk_realises 48 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (48 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact23, realises5⟩
-- 11001100000000000000000: sum(telophase, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (51 : Nat).testBit i.val) :=
  Core.mk_realises 51 (dec_true fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_true fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (51 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact47, realises7⟩
-- 00001100000010000000000: open-extension(sum(free-ultrafilter-topology, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) := ⟨fact48, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4144 : Nat).testBit i.val) :=
  Core.mk_realises 4144 (dec_false fact48) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_true fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact75, realises19⟩
-- 10001100000010000000000: open-extension(sum(telophase, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact76, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4145 : Nat).testBit i.val) :=
  Core.mk_realises 4145 (dec_true fact76) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_true fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact100, realises20⟩
-- 00001100000000010000000: sum(spec-reals, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32816 : Nat).testBit i.val) :=
  Core.mk_realises 32816 (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact124, realises64⟩
-- 00001100000010010000000: open-extension(sum(spec-reals, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact125, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36912 : Nat).testBit i.val) :=
  Core.mk_realises 36912 (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_true fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact149, realises81⟩
-- 00001100000000000001000: sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524336 : Nat).testBit i.val) :=
  Core.mk_realises 524336 (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact173, realises136⟩
-- 10001100000000000001000: sum(poset-two-zeros, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared03.fact381, fact174, fact175, fact176, Shared03.fact351, Shared03.fact388, Shared03.fact375, Shared03.fact323, Shared03.fact369, Shared03.fact328, Shared03.fact330, Shared03.fact343, fact177, Shared03.fact362, Shared03.fact337, Shared03.fact333, Shared03.fact365, fact178, Shared03.fact355, Shared03.fact347, Shared03.fact360, Shared03.fact372, fact179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524337 : Nat).testBit i.val) :=
  Core.mk_realises 524337 (dec_true Shared03.fact381) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_true Shared03.fact351) (dec_true Shared03.fact388) (dec_false Shared03.fact375) (dec_false Shared03.fact323) (dec_false Shared03.fact369) (dec_false Shared03.fact328) (dec_false Shared03.fact330) (dec_false Shared03.fact343) (dec_false fact177) (dec_false Shared03.fact362) (dec_false Shared03.fact337) (dec_false Shared03.fact333) (dec_false Shared03.fact365) (dec_false fact178) (dec_false Shared03.fact355) (dec_true Shared03.fact347) (dec_false Shared03.fact360) (dec_false Shared03.fact372) (dec_false fact179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared03.fact384, realises137⟩
-- 11001100000000000001000: sum(two-limit-sequence, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524339 : Nat).testBit i.val) :=
  Core.mk_realises 524339 (dec_true fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact203, realises138⟩
-- 00001100000010000001000: open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact204, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (528432 : Nat).testBit i.val) :=
  Core.mk_realises 528432 (dec_false fact204) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact231, realises149⟩
-- 10001100000010000001000: open-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨Shared03.fact382, fact233, fact234, fact235, Shared03.fact352, Shared03.fact389, Shared03.fact376, Shared03.fact324, Shared03.fact370, Shared03.fact329, Shared03.fact331, Shared03.fact344, Shared03.fact335, Shared03.fact363, Shared03.fact338, Shared03.fact334, Shared03.fact366, fact236, Shared03.fact356, Shared03.fact348, Shared03.fact361, Shared03.fact373, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (528433 : Nat).testBit i.val) :=
  Core.mk_realises 528433 (dec_true Shared03.fact382) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_true Shared03.fact352) (dec_true Shared03.fact389) (dec_false Shared03.fact376) (dec_false Shared03.fact324) (dec_false Shared03.fact370) (dec_false Shared03.fact329) (dec_false Shared03.fact331) (dec_false Shared03.fact344) (dec_true Shared03.fact335) (dec_false Shared03.fact363) (dec_false Shared03.fact338) (dec_false Shared03.fact334) (dec_false Shared03.fact366) (dec_false fact236) (dec_false Shared03.fact356) (dec_true Shared03.fact348) (dec_false Shared03.fact361) (dec_false Shared03.fact373) (dec_false fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, Shared03.fact385, realises150⟩
-- 10001100000000010001000: sum(rationals, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (557105 : Nat).testBit i.val) :=
  Core.mk_realises 557105 (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557105 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact261, realises172⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact275, fact283, fact291, fact295, fact298, fact301, fact302, fact303, fact304, fact306, fact307, fact309, fact313, fact315, fact320, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact275) (dec_false fact283) (dec_false fact291) (dec_false fact295) (dec_false fact298) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact306) (dec_false fact307) (dec_false fact309) (dec_false fact313) (dec_true fact315) (dec_false fact320) (dec_false fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact323, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_false fact345) (dec_false fact346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact347, realises212⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact348, fact349, fact350, fact351, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact364, fact366, fact368, fact370, fact372, fact374, fact375, fact376, fact378, fact380, fact382, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact364) (dec_false fact366) (dec_false fact368) (dec_false fact370) (dec_false fact372) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact378) (dec_true fact380) (dec_false fact382) (dec_false fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact385, realises213⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact409, realises214⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact410) (dec_true fact411) (dec_false fact412) (dec_false fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact433, realises215⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact434, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact434) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_true fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact458, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact459, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact459) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_true fact480) (dec_false fact481) (dec_false fact482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact483, realises221⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact484, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact484) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_true fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_true fact506) (dec_false fact507) (dec_false fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact509, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact510, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact510) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_true fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact531) (dec_false fact532) (dec_false fact533)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact534, realises223⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact535, fact536, fact537, fact538, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact556, fact558, fact560, fact571, fact573, fact575, fact576, fact577, fact579, fact582, fact586, fact587⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_true fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_true fact556) (dec_true fact558) (dec_true fact560) (dec_false fact571) (dec_false fact573) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact579) (dec_true fact582) (dec_false fact586) (dec_false fact587)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact590, realises237⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact604, fact606, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact618, fact619, fact621, fact622, fact623, fact624, fact625⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_false fact604) (dec_false fact606) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_true fact612) (dec_true fact613) (dec_false fact614) (dec_false fact615) (dec_false fact618) (dec_false fact619) (dec_false fact621) (dec_false fact622) (dec_true fact623) (dec_false fact624) (dec_false fact625)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact626, realises238⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true fact627) (dec_true fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_true fact638) (dec_true fact639) (dec_true fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_true fact647) (dec_false fact648) (dec_false fact649)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact650, realises239⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_true fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_true fact672) (dec_false fact673) (dec_false fact674)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact675, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696) (dec_false fact697) (dec_false fact698)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact699, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_true fact720) (dec_false fact721) (dec_false fact722)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact723, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_true fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_true fact744) (dec_false fact745) (dec_false fact746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact747, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true fact748) (dec_true fact749) (dec_false fact750) (dec_false fact751) (dec_true fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, fact771, realises267⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact772, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact772) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793) (dec_false fact794) (dec_false fact795)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact796, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact797, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact797) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_true fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_true fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact818) (dec_false fact819) (dec_false fact820)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact821, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact822, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true fact822) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_true fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835) (dec_false fact836) (dec_false fact837) (dec_true fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_true fact843) (dec_false fact844) (dec_false fact845)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact846, realises275⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_true fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_true fact859) (dec_true fact860) (dec_false fact861) (dec_true fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_true fact868) (dec_false fact869) (dec_false fact870)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact871, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_true fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883) (dec_true fact884) (dec_true fact885) (dec_false fact886) (dec_true fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_true fact892) (dec_false fact893) (dec_false fact894)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact895, realises291⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact899, fact902, fact903, fact904, fact906, fact909, fact911, fact914, fact916, fact919, fact920, fact923, fact927, fact928, fact934, fact935, fact937, fact938, fact941, fact944, fact945, fact946, fact950⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact899) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_true fact906) (dec_true fact909) (dec_true fact911) (dec_false fact914) (dec_false fact916) (dec_false fact919) (dec_false fact920) (dec_true fact923) (dec_false fact927) (dec_true fact928) (dec_false fact934) (dec_false fact935) (dec_false fact937) (dec_false fact938) (dec_false fact941) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact950)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact952, realises532⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_true fact958) (dec_true fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_true fact964) (dec_false fact965) (dec_true fact966) (dec_false fact967) (dec_true fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact977, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact898, fact897, fact907, fact896, fact905, fact908, fact910, fact913, fact915, fact918, fact917, fact922, fact926, fact921, fact933, fact968, fact936, fact932, fact940, fact943, fact912, fact939, fact949⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact898) (dec_true fact897) (dec_true fact907) (dec_true fact896) (dec_true fact905) (dec_true fact908) (dec_true fact910) (dec_false fact913) (dec_false fact915) (dec_false fact918) (dec_false fact917) (dec_true fact922) (dec_false fact926) (dec_true fact921) (dec_false fact933) (dec_true fact968) (dec_false fact936) (dec_false fact932) (dec_false fact940) (dec_false fact943) (dec_false fact912) (dec_false fact939) (dec_true fact949)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact951, realises616⟩
-- 00001100000000000001001: closed-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness677 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises677 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  Core.mk_realises 4718640 (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact982) (dec_true fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_true fact1000)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow677 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1001, realises677⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_true fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_true fact1021) (dec_false fact1022) (dec_false fact1023) (dec_true fact1024)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1025, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1026, fact1027, fact1029, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1028, fact1045, fact1052, fact1053, fact1054, fact1050, fact1055, fact1056⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact1026) (dec_false fact1027) (dec_false fact1029) (dec_false fact1033) (dec_true fact1034) (dec_true fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1028) (dec_false fact1045) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054) (dec_false fact1050) (dec_false fact1055) (dec_true fact1056)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1057, realises688⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_false fact1079) (dec_true fact1080)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1081, realises741⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102) (dec_false fact1103) (dec_true fact1105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1106, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_true fact1129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1130, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_true fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_false fact1152) (dec_true fact1153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1154, realises744⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1155, fact1156, fact1157, fact1158, fact1159, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_true fact1159) (dec_true fact1161) (dec_true fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_false fact1177) (dec_true fact1178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1179, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184) (dec_true fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_true fact1202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1203, realises746⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1204, fact1205, fact1206, fact1207, fact353, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact363, fact365, fact367, fact369, fact371, fact373, fact1214, fact1215, fact377, fact379, fact381, fact1216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1204) (dec_true fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact353) (dec_true fact1208) (dec_true fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact363) (dec_false fact365) (dec_false fact367) (dec_false fact369) (dec_false fact371) (dec_false fact373) (dec_false fact1214) (dec_false fact1215) (dec_false fact377) (dec_true fact379) (dec_false fact381) (dec_true fact1216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact384, realises747⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1217, fact1219, fact1221, fact1225, fact1218, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1220, fact1236, fact1240, fact1241, fact1242, fact1243, fact1238, fact1244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1217) (dec_false fact1219) (dec_false fact1221) (dec_false fact1225) (dec_false fact1218) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_true fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1220) (dec_false fact1236) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_true fact1243) (dec_false fact1238) (dec_true fact1244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1245, realises749⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1246, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1246) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_true fact1267) (dec_false fact1268) (dec_true fact1269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1270, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1271, fact1272, fact1274, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1273, fact1290, fact1294, fact1295, fact1296, fact1297, fact1292, fact1298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1271) (dec_false fact1272) (dec_false fact1274) (dec_false fact1278) (dec_true fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1273) (dec_false fact1290) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1292) (dec_true fact1298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1299, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1300, fact1318, fact1320, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1319, fact1335, fact1338, fact1339, fact1340, fact1341, fact1336, fact1342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1300) (dec_false fact1318) (dec_false fact1320) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1319) (dec_false fact1335) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_true fact1341) (dec_false fact1336) (dec_true fact1342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1343, realises752⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1344, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1344) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_true fact1349) (dec_true fact1350) (dec_true fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_false fact1366) (dec_true fact1367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1368, realises753⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_true fact1374) (dec_true fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389) (dec_false fact1390) (dec_true fact1391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1392, realises754⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1393, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1393) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_true fact1406) (dec_true fact1407) (dec_true fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_true fact1415) (dec_false fact1416) (dec_true fact1417)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1418, realises770⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1419, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1419) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_true fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact1431) (dec_true fact1432) (dec_true fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_false fact1441) (dec_true fact1442)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1443, realises771⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1444, fact1445, fact1446, fact1447, fact1448, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1469⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_true fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_true fact1456) (dec_true fact1457) (dec_true fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1466) (dec_true fact1469)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1470, realises773⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1471, fact1472, fact1473, fact1474, fact542, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact555, fact557, fact559, fact570, fact572, fact574, fact1481, fact1482, fact578, fact581, fact585, fact1483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1471) (dec_true fact1472) (dec_false fact1473) (dec_false fact1474) (dec_true fact542) (dec_true fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact555) (dec_true fact557) (dec_true fact559) (dec_false fact570) (dec_false fact572) (dec_false fact574) (dec_false fact1481) (dec_false fact1482) (dec_false fact578) (dec_true fact581) (dec_false fact585) (dec_true fact1483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact589, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_true fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_true fact1504) (dec_false fact1505) (dec_true fact1506)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1507, realises810⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_true fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_true fact1528) (dec_false fact1529) (dec_true fact1530)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1531, realises811⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_true fact1552) (dec_false fact1553) (dec_true fact1554)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1555, realises812⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true fact1576) (dec_false fact1577) (dec_true fact1578)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1579, realises813⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_true fact1584) (dec_true fact1585) (dec_true fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_true fact1600) (dec_false fact1601) (dec_true fact1602)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1603, realises814⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_true fact1608) (dec_true fact1609) (dec_true fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_true fact1624) (dec_false fact1625) (dec_true fact1626)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1627, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨fact281, fact280, fact284, fact279, fact352, fact1160, fact296, fact274, fact282, fact290, fact294, fact297, fact300, fact293, fact289, fact666, fact305, fact288, fact308, fact312, fact314, fact319, fact1104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true fact281) (dec_true fact280) (dec_true fact284) (dec_true fact279) (dec_true fact352) (dec_true fact1160) (dec_true fact296) (dec_false fact274) (dec_false fact282) (dec_false fact290) (dec_false fact294) (dec_false fact297) (dec_false fact300) (dec_false fact293) (dec_false fact289) (dec_true fact666) (dec_false fact305) (dec_false fact288) (dec_false fact308) (dec_false fact312) (dec_true fact314) (dec_false fact319) (dec_true fact1104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, fact322, realises816⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1628, fact1630, fact1632, fact1636, fact1629, fact1631, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1651, fact1652, fact1653, fact1654, fact1649, fact1655⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1628) (dec_false fact1630) (dec_false fact1632) (dec_false fact1636) (dec_false fact1629) (dec_false fact1631) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_true fact1643) (dec_false fact1644) (dec_false fact1645) (dec_true fact1646) (dec_false fact1647) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1654) (dec_false fact1649) (dec_true fact1655)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1656, realises818⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1657, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1657) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_true fact1670) (dec_false fact1671) (dec_false fact1672) (dec_true fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_true fact1678) (dec_false fact1679) (dec_true fact1680)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1681, realises819⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1682, fact1683, fact1685, fact1689, fact1690, fact1684, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1705, fact1706, fact1707, fact1708, fact1703, fact1709⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1682) (dec_false fact1683) (dec_false fact1685) (dec_false fact1689) (dec_true fact1690) (dec_false fact1684) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_false fact1698) (dec_false fact1699) (dec_true fact1700) (dec_false fact1701) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_true fact1708) (dec_false fact1703) (dec_true fact1709)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1710, realises820⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1711, fact1723, fact1725, fact1728, fact1729, fact1724, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1743, fact1744, fact1745, fact1746, fact1741, fact1747⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1711) (dec_false fact1723) (dec_false fact1725) (dec_false fact1728) (dec_true fact1729) (dec_false fact1724) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_true fact1736) (dec_false fact1737) (dec_false fact1738) (dec_true fact1739) (dec_false fact1740) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_true fact1746) (dec_false fact1741) (dec_true fact1747)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1748, realises821⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1749, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1749) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_true fact1754) (dec_true fact1755) (dec_true fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_true fact1762) (dec_false fact1763) (dec_false fact1764) (dec_true fact1765) (dec_false fact1766) (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_true fact1770) (dec_false fact1771) (dec_true fact1772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1773, realises822⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_true fact1778) (dec_true fact1779) (dec_true fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_true fact1786) (dec_false fact1787) (dec_false fact1788) (dec_true fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_true fact1794) (dec_false fact1795) (dec_true fact1796)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1797, realises823⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1798, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1798) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_true fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_true fact1810) (dec_true fact1811) (dec_true fact1812) (dec_false fact1813) (dec_true fact1814) (dec_false fact1815) (dec_false fact1816) (dec_false fact1817) (dec_false fact1818) (dec_true fact1819) (dec_false fact1820) (dec_true fact1821)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1822, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1823, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1823) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_true fact1828) (dec_false fact1829) (dec_false fact1830) (dec_false fact1831) (dec_false fact1832) (dec_false fact1833) (dec_false fact1834) (dec_true fact1835) (dec_true fact1836) (dec_true fact1837) (dec_false fact1838) (dec_true fact1839) (dec_false fact1840) (dec_false fact1841) (dec_false fact1842) (dec_false fact1843) (dec_true fact1844) (dec_false fact1845) (dec_true fact1846)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1847, realises840⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1848, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1848) (dec_false fact1849) (dec_false fact1850) (dec_false fact1851) (dec_true fact1852) (dec_true fact1853) (dec_true fact1854) (dec_false fact1855) (dec_false fact1856) (dec_false fact1857) (dec_false fact1858) (dec_true fact1859) (dec_true fact1860) (dec_true fact1861) (dec_false fact1862) (dec_true fact1863) (dec_false fact1864) (dec_false fact1865) (dec_false fact1866) (dec_false fact1867) (dec_true fact1868) (dec_false fact1869) (dec_true fact1870)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1871, realises841⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨fact591, fact540, fact561, fact539, fact541, fact1449, fact616, fact603, fact605, fact608, fact607, fact554, fact550, fact553, fact568, fact862, fact617, fact567, fact620, fact601, fact580, fact584, fact1468⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true fact591) (dec_true fact540) (dec_true fact561) (dec_true fact539) (dec_true fact541) (dec_true fact1449) (dec_true fact616) (dec_false fact603) (dec_false fact605) (dec_false fact608) (dec_false fact607) (dec_true fact554) (dec_true fact550) (dec_true fact553) (dec_false fact568) (dec_true fact862) (dec_false fact617) (dec_false fact567) (dec_false fact620) (dec_false fact601) (dec_true fact580) (dec_false fact584) (dec_true fact1468)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, fact588, realises843⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨fact1877, fact1882, fact1888, fact1891, fact1893, fact1894, fact1896, fact1899, fact1901, fact1903, fact1905, fact1908, fact1912, fact1914, fact1916, fact1918, fact1920, fact1924, fact1926, fact1928, fact1932, fact1934, fact1935⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false fact1877) (dec_false fact1882) (dec_false fact1888) (dec_false fact1891) (dec_false fact1893) (dec_false fact1894) (dec_false fact1896) (dec_false fact1899) (dec_false fact1901) (dec_false fact1903) (dec_false fact1905) (dec_true fact1908) (dec_false fact1912) (dec_true fact1914) (dec_false fact1916) (dec_false fact1918) (dec_false fact1920) (dec_false fact1924) (dec_false fact1926) (dec_true fact1928) (dec_true fact1932) (dec_true fact1934) (dec_false fact1935)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact1938, realises1123⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
