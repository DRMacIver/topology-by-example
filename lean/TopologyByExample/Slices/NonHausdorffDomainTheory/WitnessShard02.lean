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
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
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
import TopologyByExample.Theorems.PolishSpacesProperties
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp4 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp5 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp6 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp7 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp8 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp9 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp10 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp11 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp14 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp15 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp16 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp18 := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp19 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp20 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp21 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp22 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp23 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp24 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))
private noncomputable abbrev sp27 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp29 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp30 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := (TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp32 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp33 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp34 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp35 := (ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp38 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp39 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp40 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev sp41 := (WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))
private noncomputable abbrev sp43 := (TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp44 := (CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp45 := (CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp46 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp47 := (CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp48 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp49 := (CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp50 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp51 := (TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp52 := (TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp53 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp54 := (CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp55 := (CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp56 := (CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp57 := (TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp58 := (ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp59 := (TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp60 := (ℕ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp61 := TopologyByExample.OpenExtension (OnePoint (ℕ))
private noncomputable abbrev sp62 := (CofiniteTopology ℕ) × (CofiniteTopology ℝ)
private noncomputable abbrev sp63 := (ℕ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp64 := (CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp65 := (CofiniteTopology ℕ) ⊕ (ℕ)
private theorem fact0 : TopologyByExample.TDSpace (sp38) :=
  propLogic78 _ _ _ Shared03.fact1017 Shared00.fact716 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact1 : ¬(T1Space (sp38)) :=
  propLogic77 _ _ _ Shared00.fact719 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic77 _ _ _ Shared00.fact709 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact3 : ¬(T2Space (sp38)) :=
  propLogic77 _ _ _ Shared00.fact721 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic77 _ _ _ Shared00.fact703 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic77 _ _ _ Shared00.fact722 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic77 _ _ _ Shared00.fact715 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic77 _ _ _ Shared00.fact679 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic77 _ _ _ Shared00.fact713 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic77 _ _ _ Shared00.fact686 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic77 _ _ _ Shared00.fact688 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact11 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic78 _ _ _ Shared03.fact1026 Shared00.fact698 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact12 : CompactSpace (sp38) :=
  propLogic78 _ _ _ Shared03.fact1022 Shared00.fact693 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact13 : LocallyCompactSpace (sp38) :=
  propLogic78 _ _ _ Shared03.fact1025 Shared00.fact710 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact14 : ¬(PrespectralSpace (sp38)) :=
  propLogic79 _ _ _ Shared03.fact1009 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic79 _ _ _ Shared03.fact1020 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic79 _ _ _ Shared03.fact1041 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic77 _ _ _ Shared00.fact725 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact18 : ¬(Finite (sp38)) :=
  propLogic77 _ _ _ Shared00.fact706 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact19 : ¬(Countable (sp38)) :=
  propLogic77 _ _ _ Shared00.fact702 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact20 : ¬(FirstCountableTopology (sp38)) :=
  propLogic77 _ _ _ Shared00.fact707 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact21 : ¬(SecondCountableTopology (sp38)) :=
  propLogic77 _ _ _ Shared00.fact714 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact22 : ¬(BaireSpace (sp38)) :=
  propLogic77 _ _ _ Shared00.fact687 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact23 : T0Space (sp38) :=
  propLogic78 _ _ _ Shared03.fact1048 Shared00.fact718 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact24 : TopologyByExample.TDSpace (sp15) :=
  propLogic78 _ _ _ Shared00.fact215 Shared00.fact716 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact25 : ¬(T1Space (sp15)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact27 : ¬(T2Space (sp15)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact28 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic77 _ _ _ Shared00.fact703 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic77 _ _ _ Shared00.fact722 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic77 _ _ _ Shared00.fact715 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact31 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic77 _ _ _ Shared00.fact679 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic77 _ _ _ Shared00.fact713 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic77 _ _ _ Shared00.fact686 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic77 _ _ _ Shared00.fact688 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact35 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic78 _ _ _ Shared00.fact182 Shared00.fact698 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact36 : CompactSpace (sp15) :=
  propLogic78 _ _ _ Shared00.fact173 Shared00.fact693 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact37 : LocallyCompactSpace (sp15) :=
  propLogic78 _ _ _ Shared00.fact198 Shared00.fact710 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact38 : PrespectralSpace (sp15) :=
  propLogic78 _ _ _ Shared00.fact177 Shared00.fact695 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact39 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic78 _ _ _ Shared01.fact474 Shared00.fact691 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact42 : ¬(Finite (sp15)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact43 : ¬(Countable (sp15)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact44 : ¬(FirstCountableTopology (sp15)) :=
  propLogic77 _ _ _ Shared00.fact707 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact45 : ¬(SecondCountableTopology (sp15)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact46 : ¬(BaireSpace (sp15)) :=
  propLogic77 _ _ _ Shared00.fact687 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact47 : T0Space (sp15) :=
  propLogic78 _ _ _ Shared01.fact528 Shared00.fact718 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact48 : TopologyByExample.TDSpace (sp62) :=
  propLogic16 _ _ _ Shared03.fact815 Shared03.fact895 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact49 : TopologyByExample.TDSpace (sp42) :=
  propLogic18 _ _ fact48 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty (CofiniteTopology ℕ) := by
  have h104 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h104
  have h103 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h104
    exact (inferInstance))
  exact h103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty (CofiniteTopology ℝ) := by
  have h107 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h108 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h107
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h108
  have h109 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h107
    let h_uncountable := h108
    exact (inferInstance))
  let : Infinite ℝ := h109
  have h106 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h107
    let h_uncountable := h108
    let h_infinite := h109
    exact (inferInstance))
  exact h106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty (sp62) := by
  have h105 : Nonempty (CofiniteTopology ℕ) := condition50
  let : Nonempty (CofiniteTopology ℕ) := h105
  have h110 : Nonempty (CofiniteTopology ℝ) := condition51
  let : Nonempty (CofiniteTopology ℝ) := h110
  have h102 : Nonempty (sp62) := inferInstance
  exact h102
private theorem fact53 : ¬(T1Space (sp42)) :=
  have _h111 : Nonempty (sp62) := condition52
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h114 : Nonempty (sp62) := condition52
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact55 : ¬(T2Space (sp42)) :=
  have _h117 : Nonempty (sp62) := condition52
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact56 : TopologyByExample.DSpace (sp62) :=
  propLogic16 _ _ _ Shared03.fact781 Shared03.fact855 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact57 : TopologyByExample.DSpace (sp42) :=
  propLogic18 _ _ fact56 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact58 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  have _h125 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h126 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic56 _ _ _ _ _ Shared03.fact782 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact59 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic14 _ _ fact58 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact60 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  have _h131 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h132 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic11 _ _ _ Shared03.fact783 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact61 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic14 _ _ fact60 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact62 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h137 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h138 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic11 _ _ _ Shared03.fact777 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic14 _ _ fact62 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h143 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h144 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic56 _ _ _ _ _ Shared03.fact816 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact65 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic14 _ _ fact64 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact66 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h149 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h150 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic11 _ _ _ Shared03.fact785 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic14 _ _ fact66 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h155 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h156 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic11 _ _ _ Shared03.fact784 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact69 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic14 _ _ fact68 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact70 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic16 _ _ _ Shared03.fact801 Shared03.fact878 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact71 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic18 _ _ fact70 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact72 : CompactSpace (sp42) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact73 : LocallyCompactSpace (sp62) :=
  propLogic16 _ _ _ Shared03.fact800 Shared03.fact877 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact74 : LocallyCompactSpace (sp42) :=
  propLogic18 _ _ fact73 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact75 : PrespectralSpace (sp62) :=
  propLogic16 _ _ _ Shared03.fact798 Shared03.fact875 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact76 : PrespectralSpace (sp42) :=
  propLogic18 _ _ fact75 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact77 : TopologicalSpace.NoetherianSpace (sp62) :=
  propLogic16 _ _ _ Shared03.fact793 Shared03.fact869 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact78 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic3 _ _ fact77 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp62)))
private theorem fact79 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic18 _ _ fact78 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact80 : TopologicalSpace.NoetherianSpace (sp42) :=
  propLogic18 _ _ fact77 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact81 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h182 : Nonempty (sp62) := condition52
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact82 : ¬(Finite (sp62)) :=
  have _h186 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h187 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic11 _ _ _ Shared03.fact807 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact83 : ¬(Finite (sp42)) :=
  propLogic14 _ _ fact82 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact84 : ¬(Countable (sp62)) :=
  have _h192 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h193 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic26 _ _ _ Shared03.fact883 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact85 : ¬(Countable (sp42)) :=
  propLogic14 _ _ fact84 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact86 : ¬(FirstCountableTopology (sp62)) :=
  have _h198 : Nonempty (CofiniteTopology ℕ) := condition50
  propLogic22 _ _ Shared03.fact849 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact87 : ¬(FirstCountableTopology (sp42)) :=
  propLogic14 _ _ fact86 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact88 : ¬(SecondCountableTopology (sp62)) :=
  have _h203 : Nonempty (CofiniteTopology ℕ) := condition50
  propLogic22 _ _ Shared03.fact888 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact89 : ¬(SecondCountableTopology (sp42)) :=
  propLogic14 _ _ fact88 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact90 : ¬(BaireSpace (sp62)) :=
  have _h208 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h209 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic58 _ _ _ _ _ _ _ Shared03.fact790 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact91 : ¬(BaireSpace (sp42)) :=
  propLogic14 _ _ fact90 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact92 : T0Space (sp62) :=
  propLogic16 _ _ _ Shared03.fact821 Shared03.fact902 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact93 : T0Space (sp42) :=
  propLogic18 _ _ fact92 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact94 : T1Space (sp62) :=
  propLogic16 _ _ _ Shared03.fact780 Shared03.fact854 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact95 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h219 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h220 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic55 _ _ _ Shared03.fact812 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact96 : ¬(T2Space (sp62)) :=
  have _h223 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h224 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic11 _ _ _ Shared03.fact824 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact97 : CompactSpace (sp62) :=
  propLogic16 _ _ _ Shared03.fact796 Shared03.fact872 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact98 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h229 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h230 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic11 _ _ _ Shared03.fact828 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact99 : TopologyByExample.TDSpace (sp35) :=
  propLogic78 _ _ _ Shared02.fact817 Shared01.fact883 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact100 : T1Space (sp35) :=
  propLogic78 _ _ _ Shared02.fact802 Shared01.fact886 («conditional_rule.sum-t1» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact101 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic77 _ _ _ Shared01.fact875 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact102 : ¬(T2Space (sp35)) :=
  propLogic77 _ _ _ Shared01.fact887 («conditional_rule.sum-t2» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact103 : TopologyByExample.DSpace (sp35) :=
  propLogic78 _ _ _ Shared02.fact803 Shared01.fact872 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact104 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic77 _ _ _ Shared01.fact888 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact105 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic77 _ _ _ Shared01.fact881 («conditional_rule.sum-sober» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact106 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic77 _ _ _ Shared01.fact853 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact107 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic77 _ _ _ Shared01.fact879 («conditional_rule.sum-scott» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact108 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic77 _ _ _ Shared01.fact854 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact109 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic77 _ _ _ Shared01.fact856 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact110 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic78 _ _ _ Shared02.fact799 Shared01.fact865 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact111 : ¬(CompactSpace (sp35)) :=
  propLogic79 _ _ _ Shared02.fact791 («conditional_rule.sum-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact112 : LocallyCompactSpace (sp35) :=
  propLogic78 _ _ _ Shared02.fact796 Shared01.fact876 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact113 : PrespectralSpace (sp35) :=
  propLogic78 _ _ _ Shared02.fact797 Shared01.fact862 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact114 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic77 _ _ _ Shared01.fact858 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact115 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic79 _ _ _ Shared00.fact148 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact116 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic77 _ _ _ Shared01.fact889 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact117 : ¬(Finite (sp35)) :=
  propLogic79 _ _ _ Shared02.fact790 («conditional_rule.sum-finite» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact118 : Countable (sp35) :=
  propLogic78 _ _ _ Shared00.fact141 Shared01.fact869 («conditional_rule.sum-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact119 : ¬(FirstCountableTopology (sp35)) :=
  propLogic77 _ _ _ Shared01.fact874 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact120 : ¬(SecondCountableTopology (sp35)) :=
  propLogic77 _ _ _ Shared01.fact880 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact121 : ¬(BaireSpace (sp35)) :=
  propLogic77 _ _ _ Shared01.fact855 («conditional_rule.sum-baire» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact122 : T0Space (sp35) :=
  propLogic78 _ _ _ Shared02.fact815 Shared01.fact885 («conditional_rule.sum-t0» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact123 : TopologyByExample.TDSpace (sp58) :=
  propLogic17 _ _ _ Shared02.fact817 Shared03.fact483 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : T1Space (sp58) :=
  propLogic17 _ _ _ Shared02.fact802 Shared03.fact253 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic12 _ _ _ Shared02.fact561 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : ¬(T2Space (sp58)) :=
  propLogic12 _ _ _ Shared02.fact570 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : TopologyByExample.DSpace (sp58) :=
  propLogic17 _ _ _ Shared02.fact803 Shared03.fact473 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact128 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact243 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact244 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact130 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic12 _ _ _ Shared03.fact462 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact233 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact156 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact155 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact134 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic17 _ _ _ Shared02.fact799 Shared03.fact193 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(CompactSpace (sp58)) :=
  propLogic20 _ _ _ Shared02.fact791 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact136 : LocallyCompactSpace (sp58) :=
  propLogic17 _ _ _ Shared02.fact796 Shared03.fact192 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : PrespectralSpace (sp58) :=
  propLogic17 _ _ _ Shared02.fact797 Shared03.fact191 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact138 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic17 _ _ _ Shared00.fact134 Shared03.fact468 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic20 _ _ _ Shared00.fact148 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic12 _ _ _ Shared02.fact574 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(Finite (sp58)) :=
  propLogic12 _ _ _ Shared03.fact475 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact142 : Countable (sp58) :=
  propLogic17 _ _ _ Shared00.fact141 Shared03.fact203 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : ¬(FirstCountableTopology (sp58)) :=
  propLogic12 _ _ _ Shared03.fact217 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : ¬(SecondCountableTopology (sp58)) :=
  propLogic12 _ _ _ Shared03.fact238 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(BaireSpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact465 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : T0Space (sp58) :=
  propLogic17 _ _ _ Shared02.fact815 Shared03.fact254 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : T1Space (OnePoint (ℕ)) :=
  propLogic45 _ _ Shared02.fact802 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact148 : TopologyByExample.TDSpace (OnePoint (ℕ)) :=
  propLogic3 _ _ fact147 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint (ℕ))))
private theorem fact149 : TopologyByExample.TDSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact483 fact148 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact150 : T1Space (sp50) :=
  propLogic17 _ _ _ Shared03.fact253 fact147 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact151 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic20 _ _ _ Shared02.fact561 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact152 : ¬(T2Space (sp50)) :=
  propLogic20 _ _ _ Shared02.fact570 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact153 : TopologyByExample.DSpace (OnePoint (ℕ)) :=
  propLogic3 _ _ fact147 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint (ℕ))))
private theorem fact154 : TopologyByExample.DSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact473 fact153 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact155 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact243 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact156 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact244 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact157 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic20 _ _ _ Shared03.fact462 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact158 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact233 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact159 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact156 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact160 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact155 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact161 : RegularSpace (OnePoint (ℕ)) :=
  propLogic102 _ _ _ _ Shared02.fact786 Shared00.fact153 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact162 : CompactSpace (OnePoint (ℕ)) :=
  propLogic15 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact163 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact164 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic16 _ _ _ fact161 fact163 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact165 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic3 _ _ fact164 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint (ℕ))))
private theorem fact166 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact193 fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact167 : CompactSpace (sp50) :=
  propLogic17 _ _ _ Shared02.fact127 fact162 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact168 : LocallyCompactSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact192 fact164 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact169 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic51 _ _ _ Shared02.fact793 Shared00.fact153 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact170 : PrespectralSpace (OnePoint (ℕ)) :=
  propLogic27 _ _ _ fact169 fact164 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact171 : PrespectralSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact191 fact170 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact172 : TopologyByExample.CoherentSpace (OnePoint (ℕ)) :=
  propLogic42 _ _ _ _ _ _ _ _ _ _ Shared02.fact786 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact173 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact468 fact172 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact174 : ¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ))) :=
  propLogic22 _ _ Shared00.fact148 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℕ)))
private theorem fact175 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic12 _ _ _ fact174 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact176 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic20 _ _ _ Shared02.fact574 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact177 : ¬(Finite (sp50)) :=
  propLogic20 _ _ _ Shared03.fact475 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact178 : Countable (OnePoint (ℕ)) :=
  propLogic45 _ _ Shared00.fact141 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact179 : Countable (sp50) :=
  propLogic17 _ _ _ Shared03.fact203 fact178 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact180 : ¬(FirstCountableTopology (sp50)) :=
  propLogic20 _ _ _ Shared03.fact217 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact181 : ¬(SecondCountableTopology (sp50)) :=
  propLogic20 _ _ _ Shared03.fact238 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact182 : ¬(BaireSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact465 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact183 : T0Space (OnePoint (ℕ)) :=
  propLogic45 _ _ Shared02.fact815 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact184 : T0Space (sp50) :=
  propLogic17 _ _ _ Shared03.fact254 fact183 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact185 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic12 _ _ _ Shared03.fact820 («conditional_rule.sum-t-d» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact186 : ¬(T1Space (sp18)) :=
  propLogic12 _ _ _ Shared03.fact823 («conditional_rule.sum-t1» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact187 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic12 _ _ _ Shared03.fact813 («conditional_rule.sum-kc-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact188 : ¬(T2Space (sp18)) :=
  propLogic12 _ _ _ Shared03.fact825 («conditional_rule.sum-t2» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact189 : TopologyByExample.DSpace (sp57) :=
  propLogic16 _ _ _ Shared02.fact868 Shared03.fact959 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact190 : TopologyByExample.DSpace (sp18) :=
  propLogic17 _ _ _ fact189 Shared03.fact804 («conditional_rule.sum-d-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact191 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic12 _ _ _ Shared03.fact826 («conditional_rule.sum-well-filtered» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact192 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic12 _ _ _ Shared03.fact819 («conditional_rule.sum-sober» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact193 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic12 _ _ _ Shared03.fact779 («conditional_rule.sum-alexandrov» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact194 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic12 _ _ _ Shared03.fact817 («conditional_rule.sum-scott» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact195 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic12 _ _ _ Shared03.fact786 («conditional_rule.sum-b-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact196 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic12 _ _ _ Shared03.fact792 («conditional_rule.sum-c-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact197 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic16 _ _ _ Shared03.fact1026 Shared03.fact953 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact198 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic17 _ _ _ fact197 Shared03.fact802 («conditional_rule.sum-core-compact» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition199 : Nonempty TopologyByExample.Telophase := by
  have h434 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition200 : Nonempty (WithDiscreteTopology ℝ) := by
  have h437 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h437
  have h438 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h437
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h438
  have h436 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h437
    let h_infinite := h438
    exact (inferInstance))
  exact h436
private theorem fact201 : ¬(CompactSpace (sp57)) :=
  have _h435 : Nonempty TopologyByExample.Telophase := condition199
  have _h439 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic26 _ _ _ Shared03.fact946 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact202 : ¬(CompactSpace (sp18)) :=
  propLogic20 _ _ _ fact201 («conditional_rule.sum-compact» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact203 : LocallyCompactSpace (sp57) :=
  propLogic16 _ _ _ Shared03.fact1025 Shared03.fact933 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact204 : LocallyCompactSpace (sp18) :=
  propLogic17 _ _ _ fact203 Shared03.fact814 («conditional_rule.sum-locally-compact» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact205 : ¬(PrespectralSpace (sp57)) :=
  have _h448 : Nonempty TopologyByExample.Telophase := condition199
  have _h449 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic11 _ _ _ Shared03.fact1009 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact206 : ¬(PrespectralSpace (sp18)) :=
  propLogic20 _ _ _ fact205 («conditional_rule.sum-compact-open-basis» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact207 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  have _h454 : Nonempty TopologyByExample.Telophase := condition199
  have _h455 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic72 _ _ _ _ _ Shared03.fact1020 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact208 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic20 _ _ _ fact207 («conditional_rule.sum-coherent» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact209 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have _h460 : Nonempty TopologyByExample.Telophase := condition199
  have _h461 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic26 _ _ _ Shared03.fact968 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact210 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic20 _ _ _ fact209 («conditional_rule.sum-noetherian» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact211 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic12 _ _ _ Shared03.fact829 («conditional_rule.sum-zero-dimensional» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact212 : ¬(Finite (sp18)) :=
  propLogic12 _ _ _ Shared03.fact808 («conditional_rule.sum-finite» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact213 : ¬(Countable (sp57)) :=
  have _h470 : Nonempty TopologyByExample.Telophase := condition199
  have _h471 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic26 _ _ _ Shared03.fact955 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact214 : ¬(Countable (sp18)) :=
  propLogic20 _ _ _ fact213 («conditional_rule.sum-countable» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact215 : FirstCountableTopology (sp57) :=
  propLogic16 _ _ _ Shared03.fact1036 Shared03.fact963 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact216 : FirstCountableTopology (sp18) :=
  propLogic17 _ _ _ fact215 Shared03.fact811 («conditional_rule.sum-first-countable» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact217 : ¬(SecondCountableTopology (sp57)) :=
  have _h480 : Nonempty TopologyByExample.Telophase := condition199
  propLogic22 _ _ Shared03.fact972 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact218 : ¬(SecondCountableTopology (sp18)) :=
  propLogic20 _ _ _ fact217 («conditional_rule.sum-second-countable» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact219 : ¬(BaireSpace (sp18)) :=
  propLogic12 _ _ _ Shared03.fact791 («conditional_rule.sum-baire» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact220 : T0Space (sp57) :=
  propLogic16 _ _ _ Shared03.fact1048 Shared03.fact978 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact221 : T0Space (sp18) :=
  propLogic17 _ _ _ fact220 Shared03.fact822 («conditional_rule.sum-t0» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact222 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic20 _ _ _ Shared02.fact898 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact223 : ¬(T1Space (sp8)) :=
  propLogic20 _ _ _ Shared02.fact899 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact224 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic20 _ _ _ Shared02.fact896 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact225 : ¬(T2Space (sp8)) :=
  propLogic20 _ _ _ Shared02.fact900 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact226 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic20 _ _ _ Shared02.fact886 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact227 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic20 _ _ _ Shared02.fact888 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact228 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic79 _ _ _ Shared03.fact749 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact229 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic12 _ _ _ fact228 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact230 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic78 _ _ _ Shared03.fact764 Shared03.fact954 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact231 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic17 _ _ _ Shared02.fact894 fact230 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact232 : ¬(CompactSpace (sp8)) :=
  propLogic20 _ _ _ Shared02.fact892 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact233 : LocallyCompactSpace (sp23) :=
  propLogic78 _ _ _ Shared03.fact754 Shared03.fact967 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact234 : LocallyCompactSpace (sp8) :=
  propLogic17 _ _ _ Shared02.fact893 fact233 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact235 : ¬(PrespectralSpace (sp8)) :=
  propLogic20 _ _ _ Shared02.fact887 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact236 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic20 _ _ _ Shared02.fact897 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact237 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic20 _ _ _ Shared02.fact901 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact238 : ¬(Finite (sp8)) :=
  propLogic20 _ _ _ Shared02.fact895 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact239 : ¬(Countable (sp8)) :=
  propLogic20 _ _ _ Shared02.fact885 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact240 : ¬(BaireSpace (sp8)) :=
  propLogic20 _ _ _ Shared02.fact889 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp23)))
private theorem fact241 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic79 _ _ _ Shared02.fact898 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact242 : ¬(T1Space (sp32)) :=
  propLogic77 _ _ _ Shared03.fact985 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact243 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic77 _ _ _ Shared03.fact966 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact244 : ¬(T2Space (sp32)) :=
  propLogic77 _ _ _ Shared03.fact987 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact245 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic79 _ _ _ Shared03.fact572 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact246 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic79 _ _ _ Shared03.fact588 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact247 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic79 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact248 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic79 _ _ _ Shared02.fact886 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact249 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic78 _ _ _ Shared03.fact581 Shared03.fact970 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact250 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic79 _ _ _ Shared02.fact888 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact251 : TopologyByExample.CSpace (sp32) :=
  propLogic78 _ _ _ Shared02.fact890 Shared03.fact942 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact252 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic78 _ _ _ Shared02.fact894 Shared03.fact954 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact253 : ¬(CompactSpace (sp32)) :=
  propLogic77 _ _ _ Shared03.fact947 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact254 : LocallyCompactSpace (sp32) :=
  propLogic78 _ _ _ Shared02.fact893 Shared03.fact967 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact255 : ¬(PrespectralSpace (sp32)) :=
  propLogic79 _ _ _ Shared02.fact887 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact256 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic77 _ _ _ Shared03.fact944 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact257 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic77 _ _ _ Shared03.fact969 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact258 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic77 _ _ _ Shared03.fact992 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact259 : ¬(Finite (sp32)) :=
  propLogic77 _ _ _ Shared03.fact961 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact260 : ¬(Countable (sp32)) :=
  propLogic77 _ _ _ Shared03.fact956 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact261 : FirstCountableTopology (sp32) :=
  propLogic78 _ _ _ Shared03.fact576 Shared03.fact964 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact262 : ¬(SecondCountableTopology (sp32)) :=
  propLogic77 _ _ _ Shared03.fact973 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact263 : ¬(BaireSpace (sp32)) :=
  propLogic79 _ _ _ Shared02.fact889 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact264 : T0Space (sp32) :=
  propLogic78 _ _ _ Shared03.fact587 Shared03.fact979 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact265 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic14 _ _ fact222 («conditional_rule.open-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition266 : Nonempty TopologyByExample.RealScottSpace := by
  have h579 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition267 : Nonempty (sp8) := by
  have h580 : Nonempty TopologyByExample.RealScottSpace := condition266
  let : Nonempty TopologyByExample.RealScottSpace := h580
  have h578 : Nonempty (sp8) := inferInstance
  exact h578
private theorem fact268 : ¬(T1Space (sp1)) :=
  have _h581 : Nonempty (sp8) := condition267
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp8)))
private theorem fact269 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h584 : Nonempty (sp8) := condition267
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp8)))
private theorem fact270 : ¬(T2Space (sp1)) :=
  have _h587 : Nonempty (sp8) := condition267
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp8)))
private theorem fact271 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic14 _ _ fact226 («conditional_rule.open-extension-alexandrov» (X := (sp8)))
private theorem fact272 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic14 _ _ fact227 («conditional_rule.open-extension-b-space» (X := (sp8)))
private theorem fact273 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic14 _ _ fact229 («conditional_rule.open-extension-c-space» (X := (sp8)))
private theorem fact274 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic18 _ _ fact231 («conditional_rule.open-extension-core-compact» (X := (sp8)))
private theorem fact275 : LocallyCompactSpace (sp1) :=
  propLogic18 _ _ fact234 («conditional_rule.open-extension-locally-compact» (X := (sp8)))
private theorem fact276 : ¬(PrespectralSpace (sp1)) :=
  propLogic14 _ _ fact235 («conditional_rule.open-extension-compact-open-basis» (X := (sp8)))
private theorem fact277 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic14 _ _ fact236 («conditional_rule.open-extension-noetherian» (X := (sp8)))
private theorem fact278 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h604 : Nonempty (sp8) := condition267
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact279 : ¬(Finite (sp1)) :=
  propLogic14 _ _ fact238 («conditional_rule.open-extension-finite» (X := (sp8)))
private theorem fact280 : ¬(Countable (sp1)) :=
  propLogic14 _ _ fact239 («conditional_rule.open-extension-countable» (X := (sp8)))
private theorem fact281 : ¬(BaireSpace (sp1)) :=
  propLogic14 _ _ fact240 («conditional_rule.open-extension-baire» (X := (sp8)))
private theorem fact282 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic14 _ _ fact241 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition283 : Nonempty (sp32) := by
  have h616 : Nonempty TopologyByExample.RealScottSpace := condition266
  let : Nonempty TopologyByExample.RealScottSpace := h616
  have h615 : Nonempty (sp32) := inferInstance
  exact h615
private theorem fact284 : ¬(T1Space (sp13)) :=
  have _h617 : Nonempty (sp32) := condition283
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact285 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h620 : Nonempty (sp32) := condition283
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact286 : ¬(T2Space (sp13)) :=
  have _h623 : Nonempty (sp32) := condition283
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact287 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic14 _ _ fact245 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact288 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic14 _ _ fact246 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact289 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic14 _ _ fact247 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact290 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic14 _ _ fact248 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact291 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic18 _ _ fact249 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact292 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic14 _ _ fact250 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact293 : TopologyByExample.CSpace (sp13) :=
  propLogic18 _ _ fact251 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact294 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic18 _ _ fact252 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact295 : CompactSpace (sp13) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact296 : LocallyCompactSpace (sp13) :=
  propLogic18 _ _ fact254 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact297 : ¬(PrespectralSpace (sp13)) :=
  propLogic14 _ _ fact255 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact298 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic14 _ _ fact256 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact299 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic14 _ _ fact257 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact300 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h652 : Nonempty (sp32) := condition283
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact301 : ¬(Finite (sp13)) :=
  propLogic14 _ _ fact259 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact302 : ¬(Countable (sp13)) :=
  propLogic14 _ _ fact260 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact303 : FirstCountableTopology (sp13) :=
  propLogic18 _ _ fact261 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact304 : ¬(SecondCountableTopology (sp13)) :=
  propLogic14 _ _ fact262 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact305 : ¬(BaireSpace (sp13)) :=
  propLogic14 _ _ fact263 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact306 : T0Space (sp13) :=
  propLogic18 _ _ fact264 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact307 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic79 _ _ _ Shared03.fact745 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact308 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic12 _ _ _ fact307 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact309 : ¬(T1Space (sp10)) :=
  propLogic20 _ _ _ Shared03.fact1050 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact310 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic20 _ _ _ Shared03.fact1038 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact311 : ¬(T2Space (sp10)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact312 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic20 _ _ _ Shared03.fact209 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact313 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic20 _ _ _ Shared03.fact429 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact314 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic20 _ _ _ Shared03.fact430 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact315 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic79 _ _ _ Shared03.fact746 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact316 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic12 _ _ _ fact315 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact317 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic17 _ _ _ Shared03.fact1165 Shared02.fact533 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact318 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic79 _ _ _ Shared03.fact750 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact319 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic12 _ _ _ fact318 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact320 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic12 _ _ _ fact228 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact321 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic17 _ _ _ Shared03.fact196 fact230 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact322 : ¬(CompactSpace (sp23)) :=
  propLogic77 _ _ _ Shared03.fact947 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact323 : ¬(CompactSpace (sp10)) :=
  propLogic12 _ _ _ fact322 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact324 : LocallyCompactSpace (sp10) :=
  propLogic17 _ _ _ Shared03.fact195 fact233 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact325 : PrespectralSpace (sp23) :=
  propLogic78 _ _ _ Shared03.fact753 Shared03.fact950 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact326 : PrespectralSpace (sp10) :=
  propLogic17 _ _ _ Shared03.fact414 fact325 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact327 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic12 _ _ _ Shared02.fact512 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact328 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic77 _ _ _ Shared03.fact969 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact329 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic12 _ _ _ fact328 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact330 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic20 _ _ _ Shared03.fact1056 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact331 : ¬(Finite (sp10)) :=
  propLogic20 _ _ _ Shared03.fact419 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact332 : ¬(Countable (sp23)) :=
  propLogic77 _ _ _ Shared03.fact956 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact333 : ¬(Countable (sp10)) :=
  propLogic12 _ _ _ fact332 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact334 : FirstCountableTopology (sp10) :=
  propLogic17 _ _ _ Shared03.fact421 Shared02.fact525 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact335 : ¬(SecondCountableTopology (sp10)) :=
  propLogic12 _ _ _ Shared02.fact537 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact336 : ¬(BaireSpace (sp10)) :=
  propLogic20 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact337 : T0Space (sp10) :=
  propLogic17 _ _ _ Shared03.fact255 Shared02.fact547 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp23)))
private theorem fact338 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic79 _ _ _ Shared03.fact151 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact339 : ¬(T1Space (sp0)) :=
  propLogic79 _ _ _ Shared03.fact400 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact340 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic79 _ _ _ Shared03.fact398 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact341 : ¬(T2Space (sp0)) :=
  propLogic79 _ _ _ Shared03.fact401 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact342 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact714 («conditional_rule.sum-d-space» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact343 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic77 _ _ _ fact342 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact344 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact737 («conditional_rule.sum-well-filtered» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact345 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic77 _ _ _ fact344 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact346 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact729 («conditional_rule.sum-sober» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact347 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic77 _ _ _ fact346 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact348 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic79 _ _ _ Shared03.fact152 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact349 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact725 («conditional_rule.sum-scott» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact350 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic77 _ _ _ fact349 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact351 : TopologyByExample.BSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact927 Shared03.fact694 («conditional_rule.sum-b-space» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact352 : TopologyByExample.BSpace (sp0) :=
  propLogic78 _ _ _ Shared03.fact184 fact351 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact353 : TopologyByExample.CSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact942 Shared03.fact699 («conditional_rule.sum-c-space» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact354 : TopologyByExample.CSpace (sp0) :=
  propLogic78 _ _ _ Shared03.fact185 fact353 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact355 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact954 Shared03.fact709 («conditional_rule.sum-core-compact» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact356 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic78 _ _ _ Shared03.fact187 fact355 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact357 : ¬(CompactSpace (sp6)) :=
  propLogic20 _ _ _ Shared03.fact947 («conditional_rule.sum-compact» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact358 : ¬(CompactSpace (sp0)) :=
  propLogic77 _ _ _ fact357 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact359 : LocallyCompactSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact967 Shared03.fact724 («conditional_rule.sum-locally-compact» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact360 : LocallyCompactSpace (sp0) :=
  propLogic78 _ _ _ Shared03.fact186 fact359 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact361 : PrespectralSpace (sp6) :=
  propLogic17 _ _ _ Shared03.fact950 Shared03.fact706 («conditional_rule.sum-compact-open-basis» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact362 : PrespectralSpace (sp0) :=
  propLogic78 _ _ _ Shared03.fact395 fact361 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact363 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic20 _ _ _ Shared03.fact944 («conditional_rule.sum-coherent» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact364 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic77 _ _ _ fact363 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact365 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic20 _ _ _ Shared03.fact969 («conditional_rule.sum-noetherian» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact366 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic77 _ _ _ fact365 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact367 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic79 _ _ _ Shared03.fact403 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact368 : ¬(Finite (sp0)) :=
  propLogic79 _ _ _ Shared03.fact214 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact369 : ¬(Countable (sp6)) :=
  propLogic12 _ _ _ Shared03.fact712 («conditional_rule.sum-countable» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact370 : ¬(Countable (sp0)) :=
  propLogic77 _ _ _ fact369 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact371 : FirstCountableTopology (sp6) :=
  propLogic17 _ _ _ Shared03.fact964 Shared03.fact719 («conditional_rule.sum-first-countable» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact372 : FirstCountableTopology (sp0) :=
  propLogic78 _ _ _ Shared03.fact397 fact371 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact373 : ¬(SecondCountableTopology (sp6)) :=
  propLogic12 _ _ _ Shared03.fact727 («conditional_rule.sum-second-countable» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact374 : ¬(SecondCountableTopology (sp0)) :=
  propLogic77 _ _ _ fact373 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact375 : ¬(BaireSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact697 («conditional_rule.sum-baire» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact376 : ¬(BaireSpace (sp0)) :=
  propLogic77 _ _ _ fact375 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact377 : T0Space (sp6) :=
  propLogic17 _ _ _ Shared03.fact979 Shared03.fact732 («conditional_rule.sum-t0» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact378 : T0Space (sp0) :=
  propLogic78 _ _ _ Shared03.fact150 fact377 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact379 : TopologyByExample.TDSpace (sp52) :=
  propLogic16 _ _ _ Shared01.fact583 Shared02.fact242 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact380 : TopologyByExample.TDSpace (sp6) :=
  propLogic17 _ _ _ fact379 Shared03.fact731 («conditional_rule.sum-t-d» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact381 : ¬(T1Space (sp6)) :=
  propLogic12 _ _ _ Shared03.fact734 («conditional_rule.sum-t1» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact723 («conditional_rule.sum-kc-space» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(T2Space (sp6)) :=
  propLogic12 _ _ _ Shared03.fact736 («conditional_rule.sum-t2» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact384 : AlexandrovDiscrete (sp52) :=
  propLogic16 _ _ _ Shared03.fact920 Shared03.fact925 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact385 : AlexandrovDiscrete (sp6) :=
  propLogic17 _ _ _ fact384 Shared03.fact692 («conditional_rule.sum-alexandrov» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact744 («conditional_rule.sum-zero-dimensional» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(Finite (sp6)) :=
  propLogic12 _ _ _ Shared03.fact717 («conditional_rule.sum-finite» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact151 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact389 : ¬(T1Space (sp11)) :=
  propLogic20 _ _ _ Shared03.fact400 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact390 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact398 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact391 : ¬(T2Space (sp11)) :=
  propLogic20 _ _ _ Shared03.fact401 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact392 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact209 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact393 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic12 _ _ _ fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact394 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact429 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact395 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic12 _ _ _ fact394 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact396 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact430 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact397 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic12 _ _ _ fact396 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact398 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic20 _ _ _ Shared03.fact152 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact399 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic17 _ _ _ Shared03.fact1165 Shared03.fact970 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact400 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic17 _ _ _ Shared03.fact399 fact399 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact401 : TopologyByExample.BSpace (sp33) :=
  propLogic17 _ _ _ Shared03.fact405 Shared03.fact927 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact402 : TopologyByExample.BSpace (sp11) :=
  propLogic17 _ _ _ Shared03.fact184 fact401 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact403 : TopologyByExample.CSpace (sp33) :=
  propLogic17 _ _ _ Shared03.fact408 Shared03.fact942 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact404 : TopologyByExample.CSpace (sp11) :=
  propLogic17 _ _ _ Shared03.fact185 fact403 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact405 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic17 _ _ _ Shared03.fact196 Shared03.fact954 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact406 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic17 _ _ _ Shared03.fact187 fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact407 : ¬(CompactSpace (sp33)) :=
  propLogic12 _ _ _ Shared03.fact947 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact408 : ¬(CompactSpace (sp11)) :=
  propLogic12 _ _ _ fact407 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact409 : LocallyCompactSpace (sp33) :=
  propLogic17 _ _ _ Shared03.fact195 Shared03.fact967 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact410 : LocallyCompactSpace (sp11) :=
  propLogic17 _ _ _ Shared03.fact186 fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact411 : PrespectralSpace (sp33) :=
  propLogic17 _ _ _ Shared03.fact414 Shared03.fact950 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact412 : PrespectralSpace (sp11) :=
  propLogic17 _ _ _ Shared03.fact395 fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact413 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic12 _ _ _ Shared03.fact944 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact414 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic12 _ _ _ fact413 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact415 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic12 _ _ _ Shared03.fact969 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact416 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic12 _ _ _ fact415 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact417 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact403 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact418 : ¬(Finite (sp11)) :=
  propLogic20 _ _ _ Shared03.fact214 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact419 : ¬(Countable (sp33)) :=
  propLogic12 _ _ _ Shared03.fact956 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact420 : ¬(Countable (sp11)) :=
  propLogic12 _ _ _ fact419 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact421 : FirstCountableTopology (sp33) :=
  propLogic17 _ _ _ Shared03.fact421 Shared03.fact964 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact422 : FirstCountableTopology (sp11) :=
  propLogic17 _ _ _ Shared03.fact397 fact421 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact423 : ¬(SecondCountableTopology (sp33)) :=
  propLogic12 _ _ _ Shared03.fact973 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact424 : ¬(SecondCountableTopology (sp11)) :=
  propLogic12 _ _ _ fact423 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact425 : ¬(BaireSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact426 : ¬(BaireSpace (sp11)) :=
  propLogic12 _ _ _ fact425 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact427 : T0Space (sp33) :=
  propLogic17 _ _ _ Shared03.fact255 Shared03.fact979 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact428 : T0Space (sp11) :=
  propLogic17 _ _ _ Shared03.fact150 fact427 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp33)))
private theorem fact429 : TopologyByExample.TDSpace (sp33) :=
  propLogic17 _ _ _ Shared03.fact432 fact379 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact430 : ¬(T1Space (sp33)) :=
  propLogic20 _ _ _ Shared03.fact1050 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact1038 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact432 : ¬(T2Space (sp33)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact433 : AlexandrovDiscrete (sp33) :=
  propLogic17 _ _ _ Shared03.fact194 fact384 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact434 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact1056 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact435 : ¬(Finite (sp33)) :=
  propLogic20 _ _ _ Shared03.fact419 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp52)))
private theorem fact436 : TopologyByExample.TDSpace (sp31) :=
  propLogic78 _ _ _ Shared02.fact264 Shared01.fact464 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact437 : T1Space (sp31) :=
  propLogic78 _ _ _ Shared02.fact258 Shared00.fact670 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact438 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic77 _ _ _ Shared00.fact654 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact439 : ¬(T2Space (sp31)) :=
  propLogic77 _ _ _ Shared00.fact672 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact440 : TopologyByExample.DSpace (sp31) :=
  propLogic78 _ _ _ Shared02.fact259 Shared01.fact442 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact441 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic77 _ _ _ Shared01.fact471 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact442 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic77 _ _ _ Shared01.fact461 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact443 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
private theorem fact444 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic21 _ _ _ fact443 Shared02.fact263 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact445 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact444 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact446 : ¬(AlexandrovDiscrete TopologyByExample.DoubleArrow) :=
  propLogic21 _ _ _ Shared02.fact258 fact445 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact447 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic79 _ _ _ fact446 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact448 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow) :=
  propLogic10 _ _ _ Shared02.fact264 fact446 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact449 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic79 _ _ _ fact448 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact450 : ¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow) :=
  propLogic10 _ _ _ Shared02.fact264 fact446 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact451 : ¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact450 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact452 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic79 _ _ _ fact451 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact453 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic79 _ _ _ fact450 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact454 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic78 _ _ _ Shared02.fact256 Shared00.fact640 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact455 : CompactSpace (sp31) :=
  propLogic78 _ _ _ Shared02.fact249 Shared00.fact631 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact456 : LocallyCompactSpace (sp31) :=
  propLogic78 _ _ _ Shared02.fact254 Shared00.fact655 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact457 : PrespectralSpace (sp31) :=
  propLogic78 _ _ _ Shared02.fact255 Shared00.fact635 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact458 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic77 _ _ _ Shared01.fact436 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact459 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic79 _ _ _ Shared02.fact262 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact460 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic77 _ _ _ Shared00.fact674 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact461 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ Shared02.fact263 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact462 : ¬(Finite (sp31)) :=
  propLogic79 _ _ _ fact461 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact463 : ¬(Countable (sp31)) :=
  propLogic79 _ _ _ Shared02.fact257 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact464 : FirstCountableTopology (sp31) :=
  propLogic78 _ _ _ Shared02.fact260 Shared01.fact449 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact465 : ¬(SecondCountableTopology (sp31)) :=
  propLogic79 _ _ _ Shared02.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact466 : ¬(BaireSpace (sp31)) :=
  propLogic77 _ _ _ Shared01.fact431 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact467 : T0Space (sp31) :=
  propLogic78 _ _ _ Shared02.fact265 Shared01.fact467 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact468 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic77 _ _ _ Shared03.fact1235 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact469 : ¬(T1Space (sp24)) :=
  propLogic77 _ _ _ Shared03.fact1237 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact470 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic77 _ _ _ Shared03.fact1230 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact471 : ¬(T2Space (sp24)) :=
  propLogic77 _ _ _ Shared03.fact1238 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact472 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic77 _ _ _ Shared03.fact1228 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact473 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic77 _ _ _ Shared03.fact1239 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact474 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic77 _ _ _ Shared03.fact1234 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact475 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic77 _ _ _ Shared03.fact1220 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact476 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic78 _ _ _ Shared02.fact238 Shared03.fact1232 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact477 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic77 _ _ _ Shared03.fact1221 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact478 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic77 _ _ _ Shared03.fact1223 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact479 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic78 _ _ _ Shared03.fact953 Shared03.fact1227 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact480 : ¬(CompactSpace (sp24)) :=
  propLogic79 _ _ _ Shared03.fact946 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact481 : LocallyCompactSpace (sp24) :=
  propLogic78 _ _ _ Shared03.fact933 Shared03.fact1231 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact482 : PrespectralSpace (sp24) :=
  propLogic78 _ _ _ Shared03.fact949 Shared03.fact1226 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact483 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic78 _ _ _ Shared02.fact224 Shared03.fact1224 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact484 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic79 _ _ _ Shared03.fact968 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact485 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic77 _ _ _ Shared03.fact1240 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact486 : ¬(Finite (sp24)) :=
  propLogic79 _ _ _ Shared03.fact945 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact487 : ¬(Countable (sp24)) :=
  propLogic79 _ _ _ Shared03.fact955 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact488 : FirstCountableTopology (sp24) :=
  propLogic78 _ _ _ Shared03.fact963 Shared03.fact1229 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact489 : ¬(SecondCountableTopology (sp24)) :=
  propLogic79 _ _ _ Shared03.fact972 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact490 : ¬(BaireSpace (sp24)) :=
  propLogic77 _ _ _ Shared03.fact1222 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact491 : T0Space (sp24) :=
  propLogic78 _ _ _ Shared03.fact978 Shared03.fact1236 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact492 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic20 _ _ _ Shared03.fact151 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact493 : ¬(T1Space (sp5)) :=
  propLogic20 _ _ _ Shared03.fact400 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact494 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic20 _ _ _ Shared03.fact398 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact495 : ¬(T2Space (sp5)) :=
  propLogic20 _ _ _ Shared03.fact401 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact496 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic77 _ _ _ Shared03.fact714 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact497 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic12 _ _ _ fact496 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact498 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic77 _ _ _ Shared03.fact737 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic12 _ _ _ fact498 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic77 _ _ _ Shared03.fact729 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact501 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic12 _ _ _ fact500 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact502 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic20 _ _ _ Shared03.fact152 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact503 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic77 _ _ _ Shared03.fact725 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact504 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic12 _ _ _ fact503 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact505 : TopologyByExample.BSpace (sp20) :=
  propLogic78 _ _ _ Shared03.fact926 Shared03.fact694 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact506 : TopologyByExample.BSpace (sp5) :=
  propLogic17 _ _ _ Shared03.fact184 fact505 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact507 : TopologyByExample.CSpace (sp20) :=
  propLogic78 _ _ _ Shared03.fact941 Shared03.fact699 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact508 : TopologyByExample.CSpace (sp5) :=
  propLogic17 _ _ _ Shared03.fact185 fact507 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact509 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic78 _ _ _ Shared03.fact953 Shared03.fact709 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact510 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic17 _ _ _ Shared03.fact187 fact509 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact511 : ¬(CompactSpace (sp20)) :=
  propLogic79 _ _ _ Shared03.fact946 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact512 : ¬(CompactSpace (sp5)) :=
  propLogic12 _ _ _ fact511 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact513 : LocallyCompactSpace (sp20) :=
  propLogic78 _ _ _ Shared03.fact933 Shared03.fact724 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact514 : LocallyCompactSpace (sp5) :=
  propLogic17 _ _ _ Shared03.fact186 fact513 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact515 : PrespectralSpace (sp20) :=
  propLogic78 _ _ _ Shared03.fact949 Shared03.fact706 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact516 : PrespectralSpace (sp5) :=
  propLogic17 _ _ _ Shared03.fact395 fact515 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact517 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic78 _ _ _ Shared02.fact224 Shared03.fact702 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact518 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic17 _ _ _ Shared03.fact169 fact517 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact519 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic79 _ _ _ Shared03.fact968 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact520 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic12 _ _ _ fact519 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact521 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic20 _ _ _ Shared03.fact403 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact522 : ¬(Finite (sp5)) :=
  propLogic20 _ _ _ Shared03.fact214 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact523 : ¬(Countable (sp20)) :=
  propLogic79 _ _ _ Shared03.fact955 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact524 : ¬(Countable (sp5)) :=
  propLogic12 _ _ _ fact523 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact525 : FirstCountableTopology (sp20) :=
  propLogic78 _ _ _ Shared03.fact963 Shared03.fact719 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact526 : FirstCountableTopology (sp5) :=
  propLogic17 _ _ _ Shared03.fact397 fact525 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact527 : ¬(SecondCountableTopology (sp20)) :=
  propLogic79 _ _ _ Shared03.fact972 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact528 : ¬(SecondCountableTopology (sp5)) :=
  propLogic12 _ _ _ fact527 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact529 : ¬(BaireSpace (sp20)) :=
  propLogic77 _ _ _ Shared03.fact697 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact530 : ¬(BaireSpace (sp5)) :=
  propLogic12 _ _ _ fact529 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact531 : T0Space (sp20) :=
  propLogic78 _ _ _ Shared03.fact978 Shared03.fact732 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact532 : T0Space (sp5) :=
  propLogic17 _ _ _ Shared03.fact150 fact531 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact533 : TopologyByExample.TDSpace (sp20) :=
  propLogic78 _ _ _ Shared02.fact242 Shared03.fact731 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact534 : ¬(T1Space (sp20)) :=
  propLogic77 _ _ _ Shared03.fact734 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact535 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic77 _ _ _ Shared03.fact723 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact536 : ¬(T2Space (sp20)) :=
  propLogic77 _ _ _ Shared03.fact736 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact537 : AlexandrovDiscrete (sp20) :=
  propLogic78 _ _ _ Shared03.fact925 Shared03.fact692 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact538 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic77 _ _ _ Shared03.fact744 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact539 : ¬(Finite (sp20)) :=
  propLogic79 _ _ _ Shared03.fact945 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact540 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic20 _ _ _ Shared03.fact151 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact541 : ¬(T1Space (sp30)) :=
  propLogic20 _ _ _ Shared03.fact400 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact542 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic20 _ _ _ Shared03.fact398 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact543 : ¬(T2Space (sp30)) :=
  propLogic20 _ _ _ Shared03.fact401 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact544 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic12 _ _ _ Shared03.fact209 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact545 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic12 _ _ _ fact544 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact546 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic12 _ _ _ Shared03.fact429 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact547 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic12 _ _ _ fact546 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact548 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic12 _ _ _ Shared03.fact430 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact549 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic12 _ _ _ fact548 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact550 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic20 _ _ _ Shared03.fact152 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact551 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic17 _ _ _ Shared02.fact238 Shared03.fact1165 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact552 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic17 _ _ _ Shared03.fact399 fact551 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact553 : TopologyByExample.BSpace (sp53) :=
  propLogic17 _ _ _ Shared03.fact926 Shared03.fact405 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact554 : TopologyByExample.BSpace (sp30) :=
  propLogic17 _ _ _ Shared03.fact184 fact553 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact555 : TopologyByExample.CSpace (sp53) :=
  propLogic17 _ _ _ Shared03.fact941 Shared03.fact408 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact556 : TopologyByExample.CSpace (sp30) :=
  propLogic17 _ _ _ Shared03.fact185 fact555 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact557 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic17 _ _ _ Shared03.fact953 Shared03.fact196 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact558 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic17 _ _ _ Shared03.fact187 fact557 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact559 : ¬(CompactSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact946 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact560 : ¬(CompactSpace (sp30)) :=
  propLogic12 _ _ _ fact559 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact561 : LocallyCompactSpace (sp53) :=
  propLogic17 _ _ _ Shared03.fact933 Shared03.fact195 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact562 : LocallyCompactSpace (sp30) :=
  propLogic17 _ _ _ Shared03.fact186 fact561 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact563 : PrespectralSpace (sp53) :=
  propLogic17 _ _ _ Shared03.fact949 Shared03.fact414 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact564 : PrespectralSpace (sp30) :=
  propLogic17 _ _ _ Shared03.fact395 fact563 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact565 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic17 _ _ _ Shared02.fact224 Shared03.fact410 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact566 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic17 _ _ _ Shared03.fact169 fact565 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact567 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact968 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact568 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic12 _ _ _ fact567 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact569 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic20 _ _ _ Shared03.fact403 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact570 : ¬(Finite (sp30)) :=
  propLogic20 _ _ _ Shared03.fact214 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact571 : ¬(Countable (sp53)) :=
  propLogic20 _ _ _ Shared03.fact955 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact572 : ¬(Countable (sp30)) :=
  propLogic12 _ _ _ fact571 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact573 : FirstCountableTopology (sp53) :=
  propLogic17 _ _ _ Shared03.fact963 Shared03.fact421 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact574 : FirstCountableTopology (sp30) :=
  propLogic17 _ _ _ Shared03.fact397 fact573 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact575 : ¬(SecondCountableTopology (sp53)) :=
  propLogic20 _ _ _ Shared03.fact972 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact576 : ¬(SecondCountableTopology (sp30)) :=
  propLogic12 _ _ _ fact575 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact577 : ¬(BaireSpace (sp53)) :=
  propLogic12 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact578 : ¬(BaireSpace (sp30)) :=
  propLogic12 _ _ _ fact577 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact579 : T0Space (sp53) :=
  propLogic17 _ _ _ Shared03.fact978 Shared03.fact255 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact580 : T0Space (sp30) :=
  propLogic17 _ _ _ Shared03.fact150 fact579 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact581 : TopologyByExample.TDSpace (sp53) :=
  propLogic17 _ _ _ Shared02.fact242 Shared03.fact432 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact582 : ¬(T1Space (sp53)) :=
  propLogic12 _ _ _ Shared03.fact1050 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact583 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic12 _ _ _ Shared03.fact1038 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact584 : ¬(T2Space (sp53)) :=
  propLogic12 _ _ _ Shared03.fact1052 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact585 : AlexandrovDiscrete (sp53) :=
  propLogic17 _ _ _ Shared03.fact925 Shared03.fact194 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact586 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic12 _ _ _ Shared03.fact1056 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact587 : ¬(Finite (sp53)) :=
  propLogic20 _ _ _ Shared03.fact945 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact588 : TopologyByExample.TDSpace (sp60) :=
  propLogic27 _ _ _ Shared02.fact817 Shared02.fact67 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact589 : TopologyByExample.TDSpace (sp44) :=
  propLogic17 _ _ _ Shared03.fact815 fact588 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact590 : T1Space (sp60) :=
  propLogic27 _ _ _ Shared02.fact802 Shared03.fact655 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact591 : T1Space (sp44) :=
  propLogic17 _ _ _ Shared03.fact780 fact590 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact592 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact812 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact593 : ¬(T2Space (sp44)) :=
  propLogic20 _ _ _ Shared03.fact824 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact594 : TopologyByExample.DSpace (sp60) :=
  propLogic27 _ _ _ Shared02.fact803 Shared03.fact678 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact595 : TopologyByExample.DSpace (sp44) :=
  propLogic17 _ _ _ Shared03.fact781 fact594 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact596 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact782 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact597 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact783 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact598 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic20 _ _ _ Shared03.fact777 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact599 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact816 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact600 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact785 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact601 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact784 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact602 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic27 _ _ _ Shared02.fact799 Shared03.fact676 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact603 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic17 _ _ _ Shared03.fact801 fact602 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition604 : Nonempty ℕ := by
  have h1261 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1261
  have h1260 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1261
    exact (inferInstance))
  exact h1260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition605 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1263 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1263
private theorem fact606 : ¬(CompactSpace (sp60)) :=
  have _h1262 : Nonempty ℕ := condition604
  have _h1264 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition605
  propLogic20 _ _ _ Shared02.fact791 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact607 : ¬(CompactSpace (sp44)) :=
  propLogic12 _ _ _ fact606 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact608 : LocallyCompactSpace (sp60) :=
  propLogic27 _ _ _ Shared02.fact796 Shared03.fact665 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact609 : LocallyCompactSpace (sp44) :=
  propLogic17 _ _ _ Shared03.fact800 fact608 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact610 : PrespectralSpace (sp60) :=
  propLogic27 _ _ _ Shared02.fact797 Shared03.fact664 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact611 : PrespectralSpace (sp44) :=
  propLogic17 _ _ _ Shared03.fact798 fact610 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact612 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h1277 : Nonempty ℕ := condition604
  have _h1278 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition605
  propLogic66 _ _ _ _ _ Shared03.fact671 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact613 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic12 _ _ _ fact612 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact614 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h1283 : Nonempty ℕ := condition604
  have _h1284 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition605
  propLogic12 _ _ _ Shared02.fact65 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact615 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic12 _ _ _ fact614 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact616 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact828 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact617 : ¬(Finite (sp44)) :=
  propLogic20 _ _ _ Shared03.fact807 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact618 : ¬(Countable (sp60)) :=
  have _h1293 : Nonempty ℕ := condition604
  have _h1294 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition605
  propLogic12 _ _ _ Shared02.fact59 («conditional_rule.product-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact619 : ¬(Countable (sp44)) :=
  propLogic12 _ _ _ fact618 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact620 : FirstCountableTopology (sp60) :=
  propLogic27 _ _ _ Shared02.fact806 Shared03.fact681 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact621 : FirstCountableTopology (sp44) :=
  propLogic17 _ _ _ Shared03.fact810 fact620 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact622 : SecondCountableTopology (sp60) :=
  propLogic27 _ _ _ Shared02.fact805 Shared03.fact680 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact623 : SecondCountableTopology (sp44) :=
  propLogic17 _ _ _ Shared03.fact809 fact622 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact624 : ¬(BaireSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact790 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact625 : T0Space (sp60) :=
  propLogic27 _ _ _ Shared02.fact815 Shared03.fact688 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact626 : T0Space (sp44) :=
  propLogic17 _ _ _ Shared03.fact821 fact625 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp60)))
private theorem fact627 : TopologyByExample.TDSpace (sp63) :=
  propLogic17 _ _ _ Shared02.fact817 Shared03.fact1061 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact628 : TopologyByExample.TDSpace (sp47) :=
  propLogic17 _ _ _ Shared03.fact815 fact627 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact629 : T1Space (sp63) :=
  propLogic17 _ _ _ Shared02.fact802 Shared03.fact1060 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact630 : T1Space (sp47) :=
  propLogic17 _ _ _ Shared03.fact780 fact629 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact631 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic20 _ _ _ Shared03.fact812 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact632 : ¬(T2Space (sp47)) :=
  propLogic20 _ _ _ Shared03.fact824 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact633 : TopologyByExample.DSpace (sp63) :=
  propLogic17 _ _ _ Shared02.fact803 Shared03.fact1082 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact634 : TopologyByExample.DSpace (sp47) :=
  propLogic17 _ _ _ Shared03.fact781 fact633 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact635 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic20 _ _ _ Shared03.fact782 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact636 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic20 _ _ _ Shared03.fact783 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact637 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic20 _ _ _ Shared03.fact777 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact638 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic20 _ _ _ Shared03.fact816 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact639 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic20 _ _ _ Shared03.fact785 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact640 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic20 _ _ _ Shared03.fact784 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact641 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic17 _ _ _ Shared02.fact799 Shared03.fact1077 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact642 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic17 _ _ _ Shared03.fact801 fact641 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact643 : ¬(CompactSpace (sp63)) :=
  propLogic20 _ _ _ Shared02.fact791 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact644 : ¬(CompactSpace (sp47)) :=
  propLogic12 _ _ _ fact643 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact645 : LocallyCompactSpace (sp63) :=
  propLogic17 _ _ _ Shared02.fact796 Shared03.fact1076 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact646 : LocallyCompactSpace (sp47) :=
  propLogic17 _ _ _ Shared03.fact800 fact645 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact647 : PrespectralSpace (sp63) :=
  propLogic17 _ _ _ Shared02.fact797 Shared03.fact1074 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact648 : PrespectralSpace (sp47) :=
  propLogic17 _ _ _ Shared03.fact798 fact647 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact649 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  propLogic12 _ _ _ Shared03.fact1072 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact650 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic12 _ _ _ fact649 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact651 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic20 _ _ _ Shared00.fact148 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact652 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic12 _ _ _ fact651 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact653 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic20 _ _ _ Shared03.fact828 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact654 : ¬(Finite (sp47)) :=
  propLogic20 _ _ _ Shared03.fact807 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact655 : Countable (sp63) :=
  propLogic17 _ _ _ Shared00.fact141 Shared03.fact1080 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact656 : Countable (sp47) :=
  propLogic17 _ _ _ Shared03.fact787 fact655 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact657 : FirstCountableTopology (sp63) :=
  propLogic17 _ _ _ Shared02.fact806 Shared03.fact1084 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact658 : FirstCountableTopology (sp47) :=
  propLogic17 _ _ _ Shared03.fact810 fact657 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact659 : SecondCountableTopology (sp63) :=
  propLogic17 _ _ _ Shared02.fact805 Shared03.fact1079 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact660 : SecondCountableTopology (sp47) :=
  propLogic17 _ _ _ Shared03.fact809 fact659 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact661 : ¬(BaireSpace (sp47)) :=
  propLogic20 _ _ _ Shared03.fact790 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact662 : T0Space (sp63) :=
  propLogic17 _ _ _ Shared02.fact815 Shared03.fact1093 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact663 : T0Space (sp47) :=
  propLogic17 _ _ _ Shared03.fact821 fact662 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact664 : TopologyByExample.TDSpace (sp65) :=
  propLogic76 _ _ _ Shared03.fact815 Shared02.fact817 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact665 : T1Space (sp65) :=
  propLogic76 _ _ _ Shared03.fact780 Shared02.fact802 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact666 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic11 _ _ _ Shared03.fact812 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact667 : ¬(T2Space (sp65)) :=
  propLogic11 _ _ _ Shared03.fact824 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact668 : TopologyByExample.DSpace (sp65) :=
  propLogic76 _ _ _ Shared03.fact781 Shared02.fact803 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact669 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic11 _ _ _ Shared03.fact782 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact670 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic11 _ _ _ Shared03.fact783 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact671 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic11 _ _ _ Shared03.fact777 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact672 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic11 _ _ _ Shared03.fact816 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact673 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic11 _ _ _ Shared03.fact785 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact674 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic11 _ _ _ Shared03.fact784 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact675 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic76 _ _ _ Shared03.fact801 Shared02.fact799 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact676 : ¬(CompactSpace (sp65)) :=
  propLogic26 _ _ _ Shared02.fact791 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact677 : LocallyCompactSpace (sp65) :=
  propLogic76 _ _ _ Shared03.fact800 Shared02.fact796 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact678 : PrespectralSpace (sp65) :=
  propLogic76 _ _ _ Shared03.fact798 Shared02.fact797 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact679 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic76 _ _ _ Shared01.fact226 Shared00.fact134 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact680 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic26 _ _ _ Shared00.fact148 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact681 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic11 _ _ _ Shared03.fact828 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact682 : ¬(Finite (sp65)) :=
  propLogic11 _ _ _ Shared03.fact807 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact683 : Countable (sp65) :=
  propLogic76 _ _ _ Shared03.fact787 Shared00.fact141 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact684 : FirstCountableTopology (sp65) :=
  propLogic76 _ _ _ Shared03.fact810 Shared02.fact806 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact685 : SecondCountableTopology (sp65) :=
  propLogic76 _ _ _ Shared03.fact809 Shared02.fact805 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact686 : ¬(BaireSpace (sp65)) :=
  propLogic11 _ _ _ Shared03.fact790 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact687 : T0Space (sp65) :=
  propLogic76 _ _ _ Shared03.fact821 Shared02.fact815 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact688 : TopologyByExample.TDSpace (sp64) :=
  propLogic76 _ _ _ Shared03.fact815 fact148 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact689 : T1Space (sp64) :=
  propLogic76 _ _ _ Shared03.fact780 fact147 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact690 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic11 _ _ _ Shared03.fact812 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact691 : ¬(T2Space (sp64)) :=
  propLogic11 _ _ _ Shared03.fact824 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact692 : TopologyByExample.DSpace (sp64) :=
  propLogic76 _ _ _ Shared03.fact781 fact153 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact693 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic11 _ _ _ Shared03.fact782 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact694 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic11 _ _ _ Shared03.fact783 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact695 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic11 _ _ _ Shared03.fact777 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact696 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic11 _ _ _ Shared03.fact816 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact697 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic11 _ _ _ Shared03.fact785 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact698 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic11 _ _ _ Shared03.fact784 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact699 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic76 _ _ _ Shared03.fact801 fact165 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact700 : CompactSpace (sp64) :=
  propLogic76 _ _ _ Shared03.fact796 fact162 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact701 : LocallyCompactSpace (sp64) :=
  propLogic76 _ _ _ Shared03.fact800 fact164 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact702 : PrespectralSpace (sp64) :=
  propLogic76 _ _ _ Shared03.fact798 fact170 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact703 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic76 _ _ _ Shared01.fact226 fact172 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact704 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic26 _ _ _ fact174 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact705 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic11 _ _ _ Shared03.fact828 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact706 : ¬(Finite (sp64)) :=
  propLogic11 _ _ _ Shared03.fact807 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact707 : Countable (sp64) :=
  propLogic76 _ _ _ Shared03.fact787 fact178 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact708 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1476 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h1475 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic103 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared00.fact141 Shared02.fact780 h1476
    exact h1475
private theorem fact709 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic45 _ _ Shared00.fact143 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact710 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h1479 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h1474 : FirstCountableTopology (OnePoint (ℕ)) := propLogic5 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact708 fact709 h1479
    exact h1474
private theorem fact711 : FirstCountableTopology (sp64) :=
  propLogic76 _ _ _ Shared03.fact810 fact710 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact712 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic104 _ _ _ _ _ _ _ _ Shared02.fact780 Shared00.fact141 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact713 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic4 _ _ fact712 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact714 : SecondCountableTopology (sp64) :=
  propLogic76 _ _ _ Shared03.fact809 fact713 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact715 : ¬(BaireSpace (sp64)) :=
  propLogic11 _ _ _ Shared03.fact790 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact716 : T0Space (sp64) :=
  propLogic76 _ _ _ Shared03.fact821 fact183 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact717 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic79 _ _ _ Shared03.fact151 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact718 : ¬(T1Space (sp34)) :=
  propLogic79 _ _ _ Shared03.fact400 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact719 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic79 _ _ _ Shared03.fact398 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact720 : ¬(T2Space (sp34)) :=
  propLogic79 _ _ _ Shared03.fact401 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact721 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic77 _ _ _ Shared03.fact840 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact722 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic77 _ _ _ Shared03.fact848 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact723 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic77 _ _ _ Shared03.fact845 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact724 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic79 _ _ _ Shared03.fact152 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact725 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic77 _ _ _ Shared03.fact843 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact726 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic77 _ _ _ Shared03.fact831 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact727 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic77 _ _ _ Shared03.fact833 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact728 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic78 _ _ _ Shared03.fact187 Shared03.fact838 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact729 : CompactSpace (sp34) :=
  propLogic78 _ _ _ Shared03.fact394 Shared03.fact836 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact730 : LocallyCompactSpace (sp34) :=
  propLogic78 _ _ _ Shared03.fact186 Shared03.fact842 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact731 : PrespectralSpace (sp34) :=
  propLogic78 _ _ _ Shared03.fact395 Shared03.fact837 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact732 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic78 _ _ _ Shared03.fact169 Shared03.fact835 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact733 : TopologicalSpace.NoetherianSpace (sp34) :=
  propLogic78 _ _ _ Shared03.fact168 Shared03.fact834 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact734 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic79 _ _ _ Shared03.fact403 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact735 : ¬(Finite (sp34)) :=
  propLogic79 _ _ _ Shared03.fact214 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact736 : Countable (sp34) :=
  propLogic78 _ _ _ Shared03.fact201 Shared03.fact839 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact737 : FirstCountableTopology (sp34) :=
  propLogic78 _ _ _ Shared03.fact397 Shared03.fact841 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact738 : SecondCountableTopology (sp34) :=
  propLogic78 _ _ _ Shared03.fact396 Shared03.fact844 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact739 : ¬(BaireSpace (sp34)) :=
  propLogic77 _ _ _ Shared03.fact832 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact740 : T0Space (sp34) :=
  propLogic78 _ _ _ Shared03.fact150 Shared03.fact847 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition741 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1541 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1541
private theorem fact742 : ¬(T1Space (sp54)) :=
  have _h1540 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h1542 : Nonempty TopologyByExample.NatUpperSpace := condition741
  propLogic26 _ _ _ Shared03.fact1050 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact743 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1545 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h1546 : Nonempty TopologyByExample.NatUpperSpace := condition741
  propLogic55 _ _ _ Shared03.fact812 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact744 : ¬(T2Space (sp54)) :=
  have _h1549 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h1550 : Nonempty TopologyByExample.NatUpperSpace := condition741
  propLogic11 _ _ _ Shared03.fact824 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact745 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1553 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h1554 : Nonempty TopologyByExample.NatUpperSpace := condition741
  propLogic11 _ _ _ Shared03.fact828 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact746 : ¬(Finite (sp54)) :=
  have _h1557 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h1558 : Nonempty TopologyByExample.NatUpperSpace := condition741
  propLogic11 _ _ _ Shared03.fact807 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact747 : TopologyByExample.TDSpace (sp17) :=
  propLogic18 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition748 : Nonempty (sp38) := by
  have h1564 : Nonempty TopologyByExample.Telophase := condition199
  let : Nonempty TopologyByExample.Telophase := h1564
  have h1563 : Nonempty (sp38) := inferInstance
  exact h1563
private theorem fact749 : ¬(T1Space (sp17)) :=
  have _h1565 : Nonempty (sp38) := condition748
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact750 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1568 : Nonempty (sp38) := condition748
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact751 : ¬(T2Space (sp17)) :=
  have _h1571 : Nonempty (sp38) := condition748
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact752 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic14 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact753 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic14 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact754 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic14 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact755 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic13 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact756 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic24 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact757 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic14 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact758 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic14 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact759 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic18 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact760 : CompactSpace (sp17) :=
  propLogic18 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact761 : LocallyCompactSpace (sp17) :=
  propLogic18 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact762 : ¬(PrespectralSpace (sp17)) :=
  propLogic14 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact763 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic14 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact764 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic14 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact765 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h1600 : Nonempty (sp38) := condition748
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact766 : ¬(Finite (sp17)) :=
  propLogic14 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact767 : ¬(Countable (sp17)) :=
  propLogic14 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact768 : ¬(FirstCountableTopology (sp17)) :=
  propLogic14 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact769 : ¬(SecondCountableTopology (sp17)) :=
  propLogic14 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact770 : BaireSpace (sp17) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact771 : T0Space (sp17) :=
  propLogic18 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact772 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic77 _ _ _ Shared03.fact901 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact773 : ¬(T1Space (sp39)) :=
  propLogic77 _ _ _ Shared03.fact905 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact774 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic77 _ _ _ Shared03.fact893 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact775 : ¬(T2Space (sp39)) :=
  propLogic77 _ _ _ Shared03.fact907 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact776 : TopologyByExample.DSpace (sp39) :=
  propLogic78 _ _ _ Shared02.fact868 Shared03.fact887 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact777 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic77 _ _ _ Shared03.fact908 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact778 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic77 _ _ _ Shared03.fact899 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact779 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic77 _ _ _ Shared03.fact853 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact780 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic77 _ _ _ Shared03.fact897 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact781 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic77 _ _ _ Shared03.fact860 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact782 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic77 _ _ _ Shared03.fact868 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact783 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic78 _ _ _ Shared03.fact1026 Shared03.fact880 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact784 : CompactSpace (sp39) :=
  propLogic78 _ _ _ Shared03.fact1022 Shared03.fact874 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact785 : LocallyCompactSpace (sp39) :=
  propLogic78 _ _ _ Shared03.fact1025 Shared03.fact894 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact786 : ¬(PrespectralSpace (sp39)) :=
  propLogic79 _ _ _ Shared03.fact1009 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact787 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic79 _ _ _ Shared03.fact1020 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact788 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic79 _ _ _ Shared03.fact1041 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact789 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic77 _ _ _ Shared03.fact911 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact790 : ¬(Finite (sp39)) :=
  propLogic77 _ _ _ Shared03.fact890 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact791 : ¬(Countable (sp39)) :=
  propLogic77 _ _ _ Shared03.fact884 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact792 : ¬(FirstCountableTopology (sp39)) :=
  propLogic77 _ _ _ Shared03.fact891 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact793 : ¬(SecondCountableTopology (sp39)) :=
  propLogic77 _ _ _ Shared03.fact898 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact794 : BaireSpace (sp39) :=
  propLogic78 _ _ _ Shared02.fact1138 Shared03.fact867 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact795 : T0Space (sp39) :=
  propLogic78 _ _ _ Shared03.fact1048 Shared03.fact903 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact796 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic79 _ _ _ Shared03.fact900 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact797 : ¬(T1Space (sp27)) :=
  propLogic79 _ _ _ Shared03.fact904 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact798 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic77 _ _ _ Shared02.fact764 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact799 : ¬(T2Space (sp27)) :=
  propLogic77 _ _ _ Shared02.fact773 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact800 : TopologyByExample.DSpace (sp27) :=
  propLogic78 _ _ _ Shared03.fact886 Shared02.fact761 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact801 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic77 _ _ _ Shared02.fact774 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact802 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic77 _ _ _ Shared02.fact769 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact803 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic77 _ _ _ Shared02.fact751 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact804 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic77 _ _ _ Shared02.fact767 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact805 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic77 _ _ _ Shared02.fact752 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact806 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic77 _ _ _ Shared02.fact754 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact807 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic78 _ _ _ Shared03.fact879 Shared02.fact759 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact808 : CompactSpace (sp27) :=
  propLogic78 _ _ _ Shared03.fact873 Shared02.fact757 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact809 : LocallyCompactSpace (sp27) :=
  propLogic78 _ _ _ Shared03.fact864 Shared02.fact765 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact810 : PrespectralSpace (sp27) :=
  propLogic78 _ _ _ Shared03.fact863 Shared02.fact758 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact811 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic77 _ _ _ Shared02.fact755 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact812 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic77 _ _ _ Shared02.fact766 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact813 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic77 _ _ _ Shared02.fact775 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact814 : ¬(Finite (sp27)) :=
  propLogic77 _ _ _ Shared02.fact762 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact815 : ¬(Countable (sp27)) :=
  propLogic77 _ _ _ Shared02.fact760 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact816 : ¬(FirstCountableTopology (sp27)) :=
  propLogic77 _ _ _ Shared02.fact763 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact817 : ¬(SecondCountableTopology (sp27)) :=
  propLogic77 _ _ _ Shared02.fact768 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact818 : BaireSpace (sp27) :=
  propLogic78 _ _ _ Shared02.fact902 Shared02.fact753 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
private theorem fact819 : T0Space (sp27) :=
  propLogic78 _ _ _ Shared03.fact885 Shared02.fact771 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition820 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1712 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1712
private theorem fact821 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h1711 : Nonempty (CofiniteTopology ℝ) := condition51
  have _h1713 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition820
  propLogic11 _ _ _ Shared03.fact850 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact822 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h1716 : Nonempty (CofiniteTopology ℝ) := condition51
  have _h1717 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition820
  propLogic56 _ _ _ _ _ Shared03.fact896 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact823 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h1720 : Nonempty (CofiniteTopology ℝ) := condition51
  have _h1721 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition820
  propLogic11 _ _ _ Shared03.fact859 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact824 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h1724 : Nonempty (CofiniteTopology ℝ) := condition51
  have _h1725 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition820
  propLogic11 _ _ _ Shared03.fact858 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact825 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h1728 : Nonempty (CofiniteTopology ℝ) := condition51
  have _h1729 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition820
  propLogic26 _ _ _ Shared03.fact452 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact826 : ¬(Finite (sp45)) :=
  have _h1732 : Nonempty (CofiniteTopology ℝ) := condition51
  have _h1733 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition820
  propLogic11 _ _ _ Shared03.fact889 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact827 : ¬(SecondCountableTopology (sp45)) :=
  have _h1736 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition820
  propLogic22 _ _ Shared03.fact888 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact828 : TopologyByExample.TDSpace (sp2) :=
  propLogic18 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition829 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1743 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition830 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h1744 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition829
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1744
  have h1742 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h1742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition831 : Nonempty (sp15) := by
  have h1745 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition830
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1745
  have h1741 : Nonempty (sp15) := inferInstance
  exact h1741
private theorem fact832 : ¬(T1Space (sp2)) :=
  have _h1746 : Nonempty (sp15) := condition831
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact833 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h1749 : Nonempty (sp15) := condition831
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact834 : ¬(T2Space (sp2)) :=
  have _h1752 : Nonempty (sp15) := condition831
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact835 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic14 _ _ fact28 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact836 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic14 _ _ fact29 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact837 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic14 _ _ fact30 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact838 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic13 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact839 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic24 _ _ _ fact32 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact840 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic14 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact841 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic14 _ _ fact34 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact842 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic18 _ _ fact35 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact843 : CompactSpace (sp2) :=
  propLogic18 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact844 : LocallyCompactSpace (sp2) :=
  propLogic18 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact845 : PrespectralSpace (sp2) :=
  propLogic18 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact846 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic18 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact847 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic14 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact848 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h1781 : Nonempty (sp15) := condition831
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact849 : ¬(Finite (sp2)) :=
  propLogic14 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact850 : ¬(Countable (sp2)) :=
  propLogic14 _ _ fact43 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact851 : ¬(FirstCountableTopology (sp2)) :=
  propLogic14 _ _ fact44 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact852 : ¬(SecondCountableTopology (sp2)) :=
  propLogic14 _ _ fact45 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact853 : BaireSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact854 : T0Space (sp2) :=
  propLogic18 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact855 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic77 _ _ _ Shared03.fact901 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact856 : ¬(T1Space (sp16)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact857 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact858 : ¬(T2Space (sp16)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact859 : TopologyByExample.DSpace (sp16) :=
  propLogic78 _ _ _ Shared00.fact185 Shared03.fact887 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact860 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic77 _ _ _ Shared03.fact908 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact861 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic77 _ _ _ Shared03.fact899 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact862 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic77 _ _ _ Shared03.fact853 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact863 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic77 _ _ _ Shared03.fact897 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact864 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic77 _ _ _ Shared03.fact860 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact865 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic77 _ _ _ Shared03.fact868 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact866 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic78 _ _ _ Shared00.fact182 Shared03.fact880 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact867 : CompactSpace (sp16) :=
  propLogic78 _ _ _ Shared00.fact173 Shared03.fact874 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact868 : LocallyCompactSpace (sp16) :=
  propLogic78 _ _ _ Shared00.fact198 Shared03.fact894 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact869 : PrespectralSpace (sp16) :=
  propLogic78 _ _ _ Shared00.fact177 Shared03.fact876 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact870 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic78 _ _ _ Shared01.fact474 Shared03.fact871 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact871 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact872 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact873 : ¬(Finite (sp16)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact874 : ¬(Countable (sp16)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact875 : ¬(FirstCountableTopology (sp16)) :=
  propLogic77 _ _ _ Shared03.fact891 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact876 : ¬(SecondCountableTopology (sp16)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact877 : BaireSpace (sp16) :=
  propLogic78 _ _ _ Shared00.fact166 Shared03.fact867 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact878 : T0Space (sp16) :=
  propLogic78 _ _ _ Shared01.fact528 Shared03.fact903 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact879 : TopologyByExample.TDSpace (sp40) :=
  propLogic17 _ _ _ Shared00.fact215 Shared03.fact895 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact880 : ¬(T1Space (sp40)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact892 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact882 : ¬(T2Space (sp40)) :=
  propLogic12 _ _ _ Shared03.fact906 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact883 : TopologyByExample.DSpace (sp40) :=
  propLogic17 _ _ _ Shared00.fact185 Shared03.fact855 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact884 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact856 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact885 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact857 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact886 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic12 _ _ _ Shared03.fact850 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact887 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact896 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact888 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact859 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact889 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact858 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact890 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic17 _ _ _ Shared00.fact182 Shared03.fact878 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact891 : CompactSpace (sp40) :=
  propLogic17 _ _ _ Shared00.fact173 Shared03.fact872 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact892 : LocallyCompactSpace (sp40) :=
  propLogic17 _ _ _ Shared00.fact198 Shared03.fact877 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact893 : PrespectralSpace (sp40) :=
  propLogic17 _ _ _ Shared00.fact177 Shared03.fact875 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact894 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic17 _ _ _ Shared01.fact474 Shared02.fact408 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact895 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact896 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact910 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact897 : ¬(Finite (sp40)) :=
  propLogic12 _ _ _ Shared03.fact889 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact898 : ¬(Countable (sp40)) :=
  propLogic12 _ _ _ Shared03.fact883 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact899 : ¬(FirstCountableTopology (sp40)) :=
  propLogic12 _ _ _ Shared03.fact849 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact900 : ¬(SecondCountableTopology (sp40)) :=
  propLogic12 _ _ _ Shared03.fact888 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact901 : BaireSpace (sp40) :=
  propLogic17 _ _ _ Shared00.fact166 Shared03.fact861 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact902 : T0Space (sp40) :=
  propLogic17 _ _ _ Shared01.fact528 Shared03.fact902 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact903 : TopologyByExample.TDSpace (sp37) :=
  propLogic18 _ _ Shared00.fact716 («conditional_rule.closed-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition904 : Nonempty (sp55) := by
  have h1895 : Nonempty (CofiniteTopology ℝ) := condition51
  let : Nonempty (CofiniteTopology ℝ) := h1895
  have h1896 : Nonempty TopologyByExample.NatUpperSpace := condition741
  let : Nonempty TopologyByExample.NatUpperSpace := h1896
  have h1894 : Nonempty (sp55) := inferInstance
  exact h1894
private theorem fact905 : ¬(T1Space (sp37)) :=
  have _h1897 : Nonempty (sp55) := condition904
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact906 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1900 : Nonempty (sp55) := condition904
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact907 : ¬(T2Space (sp37)) :=
  have _h1903 : Nonempty (sp55) := condition904
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact908 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic14 _ _ Shared00.fact703 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact909 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic14 _ _ Shared00.fact722 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact910 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic14 _ _ Shared00.fact715 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact911 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic13 _ _ Shared00.fact679 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact912 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic24 _ _ _ Shared00.fact713 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact913 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic14 _ _ Shared00.fact686 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact914 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic14 _ _ Shared00.fact688 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact915 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic18 _ _ Shared00.fact698 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact916 : CompactSpace (sp37) :=
  propLogic18 _ _ Shared00.fact693 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact917 : LocallyCompactSpace (sp37) :=
  propLogic18 _ _ Shared00.fact710 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact918 : PrespectralSpace (sp37) :=
  propLogic18 _ _ Shared00.fact695 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact919 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic18 _ _ Shared00.fact691 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact920 : TopologicalSpace.NoetherianSpace (sp37) :=
  propLogic18 _ _ Shared00.fact690 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact921 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1932 : Nonempty (sp55) := condition904
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact922 : ¬(Finite (sp37)) :=
  propLogic14 _ _ Shared00.fact706 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact923 : ¬(Countable (sp37)) :=
  propLogic14 _ _ Shared00.fact702 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact924 : ¬(FirstCountableTopology (sp37)) :=
  propLogic14 _ _ Shared00.fact707 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact925 : ¬(SecondCountableTopology (sp37)) :=
  propLogic14 _ _ Shared00.fact714 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact926 : BaireSpace (sp37) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact927 : T0Space (sp37) :=
  propLogic18 _ _ Shared00.fact718 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact928 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
private theorem fact929 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic18 _ _ Shared03.fact869 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℝ)))
private theorem fact930 : T2Space TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact931 : T1Space TopologyByExample.CohenModifiedPlank :=
  propLogic3 _ _ fact930 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact932 : TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank :=
  propLogic3 _ _ fact931 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact933 : TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank :=
  propLogic3 _ _ fact930 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact934 : TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank :=
  propLogic3 _ _ fact931 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact935 : TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank :=
  propLogic4 _ _ fact933 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact936 : TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank :=
  propLogic3 _ _ fact930 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact937 : ¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_firstCountableTopology
private theorem fact938 : ¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact937 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact939 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank) :=
  propLogic10 _ _ _ fact932 fact938 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact940 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_weaklyLocallyCompactSpace
private theorem fact941 : ¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact940 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact942 : ¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact941 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact943 : ¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact942 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact944 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic9 _ _ _ fact936 fact941 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact945 : ¬(CompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact940 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact946 : ¬(PrespectralSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact941 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact947 : TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank :=
  propLogic3 _ _ fact933 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact948 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact945 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact949 : ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact950 : ¬(Countable TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_countable
private theorem fact951 : ¬(Finite TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact950 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact952 : ¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact937 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact953 : TopologyByExample.ScatteredSpace TopologyByExample.CohenModifiedPlank := TopologyByExample.CohenModifiedPlank.scatteredSpace
private theorem fact954 : BaireSpace TopologyByExample.CohenModifiedPlank :=
  propLogic3 _ _ fact953 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact955 : T0Space TopologyByExample.CohenModifiedPlank :=
  propLogic4 _ _ fact953 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact956 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic14 _ _ fact185 («conditional_rule.closed-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition957 : Nonempty (sp57) := by
  have h1995 : Nonempty TopologyByExample.Telophase := condition199
  let : Nonempty TopologyByExample.Telophase := h1995
  have h1996 : Nonempty (WithDiscreteTopology ℝ) := condition200
  let : Nonempty (WithDiscreteTopology ℝ) := h1996
  have h1994 : Nonempty (sp57) := inferInstance
  exact h1994
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition958 : Nonempty (sp18) := by
  have h1997 : Nonempty (sp57) := condition957
  let : Nonempty (sp57) := h1997
  have h1993 : Nonempty (sp18) := inferInstance
  exact h1993
private theorem fact959 : ¬(T1Space (sp3)) :=
  have _h1998 : Nonempty (sp18) := condition958
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact960 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2001 : Nonempty (sp18) := condition958
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact961 : ¬(T2Space (sp3)) :=
  have _h2004 : Nonempty (sp18) := condition958
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact962 : TopologyByExample.DSpace (sp3) :=
  propLogic18 _ _ fact190 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact963 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic14 _ _ fact191 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact964 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic14 _ _ fact192 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact965 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic13 _ _ fact193 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact966 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic24 _ _ _ fact194 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact967 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic14 _ _ fact195 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact968 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic14 _ _ fact196 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact969 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic18 _ _ fact198 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact970 : ¬(CompactSpace (sp3)) :=
  propLogic14 _ _ fact202 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact971 : LocallyCompactSpace (sp3) :=
  propLogic18 _ _ fact204 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact972 : ¬(PrespectralSpace (sp3)) :=
  propLogic14 _ _ fact206 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact973 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic14 _ _ fact208 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact974 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic14 _ _ fact210 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact975 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2033 : Nonempty (sp18) := condition958
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact976 : ¬(Finite (sp3)) :=
  propLogic14 _ _ fact212 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact977 : ¬(Countable (sp3)) :=
  propLogic14 _ _ fact214 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact978 : FirstCountableTopology (sp3) :=
  propLogic18 _ _ fact216 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact979 : ¬(SecondCountableTopology (sp3)) :=
  propLogic14 _ _ fact218 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact980 : BaireSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact981 : T0Space (sp3) :=
  propLogic18 _ _ fact221 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact982 : TopologyByExample.TDSpace (sp57) :=
  propLogic16 _ _ _ Shared03.fact1017 Shared02.fact242 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact983 : T1Space (sp57) :=
  propLogic16 _ _ _ Shared03.fact1016 Shared03.fact958 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact984 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h2052 : Nonempty TopologyByExample.Telophase := condition199
  have _h2053 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic55 _ _ _ Shared02.fact1144 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact985 : ¬(T2Space (sp57)) :=
  have _h2056 : Nonempty TopologyByExample.Telophase := condition199
  have _h2057 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic11 _ _ _ Shared02.fact1148 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact986 : TopologyByExample.SoberSpace (sp57) :=
  propLogic16 _ _ _ Shared02.fact1147 Shared03.fact975 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact987 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic4 _ _ fact986 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp57)))
private theorem fact988 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h2064 : Nonempty TopologyByExample.Telophase := condition199
  have _h2065 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic11 _ _ _ Shared03.fact1011 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact989 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have _h2068 : Nonempty TopologyByExample.Telophase := condition199
  have _h2069 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic56 _ _ _ _ _ Shared03.fact1043 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact990 : ¬(TopologyByExample.BSpace (sp57)) :=
  have _h2072 : Nonempty TopologyByExample.Telophase := condition199
  have _h2073 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic11 _ _ _ Shared03.fact1010 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact991 : ¬(TopologyByExample.CSpace (sp57)) :=
  have _h2076 : Nonempty TopologyByExample.Telophase := condition199
  have _h2077 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic11 _ _ _ Shared03.fact1018 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact992 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h2080 : Nonempty TopologyByExample.Telophase := condition199
  have _h2081 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic11 _ _ _ Shared02.fact1150 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact993 : ¬(Finite (sp57)) :=
  have _h2084 : Nonempty TopologyByExample.Telophase := condition199
  have _h2085 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic26 _ _ _ Shared03.fact945 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact994 : BaireSpace (sp57) :=
  have _h2088 : Nonempty TopologyByExample.Telophase := condition199
  have _h2089 : Nonempty (WithDiscreteTopology ℝ) := condition200
  propLogic53 _ _ _ _ _ _ _ Shared02.fact1138 Shared03.fact933 Shared03.fact936 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact995 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic79 _ _ _ Shared03.fact745 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact996 : ¬(T1Space (sp25)) :=
  propLogic20 _ _ _ Shared01.fact332 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact997 : ¬(T1Space (sp7)) :=
  propLogic77 _ _ _ fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact998 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic20 _ _ _ Shared01.fact325 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact999 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic77 _ _ _ fact998 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1000 : ¬(T2Space (sp25)) :=
  propLogic20 _ _ _ Shared01.fact333 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1001 : ¬(T2Space (sp7)) :=
  propLogic77 _ _ _ fact1000 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1002 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic20 _ _ _ Shared03.fact1288 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1003 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic77 _ _ _ fact1002 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1004 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic20 _ _ _ Shared03.fact1303 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1005 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic77 _ _ _ fact1004 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1006 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic20 _ _ _ Shared03.fact1304 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1007 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic77 _ _ _ fact1006 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1008 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic79 _ _ _ Shared03.fact746 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1009 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic17 _ _ _ Shared03.fact1295 Shared03.fact970 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1010 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic78 _ _ _ Shared03.fact582 fact1009 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1011 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic79 _ _ _ Shared03.fact750 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1012 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic79 _ _ _ Shared03.fact749 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1013 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic17 _ _ _ Shared01.fact320 Shared03.fact954 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1014 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic78 _ _ _ Shared03.fact764 fact1013 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1015 : ¬(CompactSpace (sp25)) :=
  propLogic12 _ _ _ Shared03.fact947 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1016 : ¬(CompactSpace (sp7)) :=
  propLogic77 _ _ _ fact1015 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1017 : LocallyCompactSpace (sp25) :=
  propLogic17 _ _ _ Shared01.fact319 Shared03.fact967 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1018 : LocallyCompactSpace (sp7) :=
  propLogic78 _ _ _ Shared03.fact754 fact1017 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1019 : PrespectralSpace (sp25) :=
  propLogic17 _ _ _ Shared01.fact318 Shared03.fact950 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1020 : PrespectralSpace (sp7) :=
  propLogic78 _ _ _ Shared03.fact753 fact1019 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1021 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic12 _ _ _ Shared03.fact944 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1022 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic77 _ _ _ fact1021 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1023 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic12 _ _ _ Shared03.fact969 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1024 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic77 _ _ _ fact1023 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1025 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic20 _ _ _ Shared01.fact335 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1026 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic77 _ _ _ fact1025 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1027 : ¬(Finite (sp25)) :=
  propLogic20 _ _ _ Shared01.fact323 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1028 : ¬(Finite (sp7)) :=
  propLogic77 _ _ _ fact1027 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1029 : ¬(Countable (sp25)) :=
  propLogic12 _ _ _ Shared03.fact956 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1030 : ¬(Countable (sp7)) :=
  propLogic77 _ _ _ fact1029 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1031 : FirstCountableTopology (sp25) :=
  propLogic17 _ _ _ Shared03.fact1292 Shared03.fact964 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1032 : FirstCountableTopology (sp7) :=
  propLogic78 _ _ _ Shared03.fact578 fact1031 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1033 : ¬(SecondCountableTopology (sp25)) :=
  propLogic12 _ _ _ Shared03.fact973 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1034 : ¬(SecondCountableTopology (sp7)) :=
  propLogic77 _ _ _ fact1033 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1035 : BaireSpace (sp25) :=
  propLogic17 _ _ _ Shared03.fact1281 Shared03.fact939 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1036 : BaireSpace (sp7) :=
  propLogic78 _ _ _ Shared03.fact1280 fact1035 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1037 : T0Space (sp25) :=
  propLogic17 _ _ _ Shared03.fact1302 Shared03.fact979 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1038 : T0Space (sp7) :=
  propLogic78 _ _ _ Shared03.fact592 fact1037 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1039 : ¬(T1Space (sp23)) :=
  propLogic77 _ _ _ Shared03.fact985 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact1040 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic77 _ _ _ Shared03.fact966 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact1041 : ¬(T2Space (sp23)) :=
  propLogic77 _ _ _ Shared03.fact987 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact1042 : TopologyByExample.DSpace (sp23) :=
  propLogic78 _ _ _ Shared01.fact1206 Shared03.fact960 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact1043 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic78 _ _ _ Shared03.fact756 Shared03.fact988 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact1044 : TopologyByExample.SoberSpace (sp23) :=
  propLogic78 _ _ _ Shared03.fact755 Shared03.fact976 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact1045 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic77 _ _ _ Shared03.fact992 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact1046 : ¬(Finite (sp23)) :=
  propLogic77 _ _ _ Shared03.fact961 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact1047 : BaireSpace (sp23) :=
  propLogic78 _ _ _ Shared03.fact1280 Shared03.fact939 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp52)))
private theorem fact1048 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic12 _ _ _ Shared00.fact596 («conditional_rule.sum-t-d» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1049 : ¬(T1Space (sp4)) :=
  propLogic12 _ _ _ Shared00.fact599 («conditional_rule.sum-t1» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1050 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic12 _ _ _ Shared00.fact589 («conditional_rule.sum-kc-space» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1051 : ¬(T2Space (sp4)) :=
  propLogic12 _ _ _ Shared00.fact601 («conditional_rule.sum-t2» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1052 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic12 _ _ _ Shared00.fact578 («conditional_rule.sum-d-space» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1053 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic12 _ _ _ Shared00.fact602 («conditional_rule.sum-well-filtered» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1054 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic12 _ _ _ Shared00.fact595 («conditional_rule.sum-sober» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1055 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic12 _ _ _ Shared00.fact552 («conditional_rule.sum-alexandrov» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1056 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic12 _ _ _ Shared00.fact591 («conditional_rule.sum-scott» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1057 : TopologyByExample.BSpace (sp4) :=
  propLogic17 _ _ _ Shared03.fact927 Shared00.fact555 («conditional_rule.sum-b-space» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1058 : TopologyByExample.CSpace (sp4) :=
  propLogic17 _ _ _ Shared03.fact942 Shared00.fact562 («conditional_rule.sum-c-space» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1059 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic17 _ _ _ Shared03.fact954 Shared00.fact573 («conditional_rule.sum-core-compact» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1060 : ¬(CompactSpace (sp4)) :=
  propLogic20 _ _ _ Shared03.fact947 («conditional_rule.sum-compact» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1061 : LocallyCompactSpace (sp4) :=
  propLogic17 _ _ _ Shared03.fact967 Shared00.fact590 («conditional_rule.sum-locally-compact» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1062 : PrespectralSpace (sp4) :=
  propLogic17 _ _ _ Shared03.fact950 Shared00.fact570 («conditional_rule.sum-compact-open-basis» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1063 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic20 _ _ _ Shared03.fact944 («conditional_rule.sum-coherent» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1064 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic20 _ _ _ Shared03.fact969 («conditional_rule.sum-noetherian» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1065 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic12 _ _ _ Shared00.fact609 («conditional_rule.sum-zero-dimensional» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1066 : ¬(Finite (sp4)) :=
  propLogic12 _ _ _ Shared00.fact581 («conditional_rule.sum-finite» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1067 : ¬(Countable (sp4)) :=
  propLogic12 _ _ _ Shared00.fact576 («conditional_rule.sum-countable» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1068 : FirstCountableTopology (sp4) :=
  propLogic17 _ _ _ Shared03.fact964 Shared00.fact585 («conditional_rule.sum-first-countable» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1069 : ¬(SecondCountableTopology (sp4)) :=
  propLogic12 _ _ _ Shared00.fact593 («conditional_rule.sum-second-countable» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1070 : BaireSpace (sp4) :=
  propLogic17 _ _ _ Shared03.fact939 Shared00.fact560 («conditional_rule.sum-baire» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1071 : T0Space (sp4) :=
  propLogic17 _ _ _ Shared03.fact979 Shared00.fact597 («conditional_rule.sum-t0» (X := (sp52)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1072 : TopologyByExample.TDSpace (sp14) :=
  propLogic78 _ _ _ Shared02.fact242 Shared01.fact718 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1073 : ¬(T1Space (sp14)) :=
  propLogic77 _ _ _ Shared01.fact720 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1074 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic77 _ _ _ Shared01.fact711 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1075 : ¬(T2Space (sp14)) :=
  propLogic77 _ _ _ Shared01.fact721 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1076 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic77 _ _ _ Shared01.fact708 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1077 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic77 _ _ _ Shared01.fact722 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1078 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic77 _ _ _ Shared01.fact717 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1079 : AlexandrovDiscrete (sp14) :=
  propLogic78 _ _ _ Shared03.fact925 Shared01.fact698 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1080 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic77 _ _ _ Shared01.fact715 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1081 : TopologyByExample.BSpace (sp14) :=
  propLogic78 _ _ _ Shared03.fact926 Shared01.fact699 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1082 : TopologyByExample.CSpace (sp14) :=
  propLogic78 _ _ _ Shared03.fact941 Shared01.fact702 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1083 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic78 _ _ _ Shared03.fact953 Shared01.fact706 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1084 : ¬(CompactSpace (sp14)) :=
  propLogic79 _ _ _ Shared03.fact946 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1085 : LocallyCompactSpace (sp14) :=
  propLogic78 _ _ _ Shared03.fact933 Shared01.fact712 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1086 : PrespectralSpace (sp14) :=
  propLogic78 _ _ _ Shared03.fact949 Shared01.fact705 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1087 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic77 _ _ _ Shared01.fact703 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1088 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic79 _ _ _ Shared03.fact968 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1089 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic77 _ _ _ Shared01.fact723 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1090 : ¬(Finite (sp14)) :=
  propLogic79 _ _ _ Shared03.fact945 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1091 : ¬(Countable (sp14)) :=
  propLogic79 _ _ _ Shared03.fact955 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1092 : FirstCountableTopology (sp14) :=
  propLogic78 _ _ _ Shared03.fact963 Shared01.fact710 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1093 : ¬(SecondCountableTopology (sp14)) :=
  propLogic79 _ _ _ Shared03.fact972 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1094 : BaireSpace (sp14) :=
  propLogic78 _ _ _ Shared02.fact219 Shared01.fact701 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1095 : T0Space (sp14) :=
  propLogic78 _ _ _ Shared03.fact978 Shared01.fact719 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1096 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact151 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1097 : ¬(T1Space (sp9)) :=
  propLogic20 _ _ _ Shared03.fact400 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1098 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact398 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1099 : ¬(T2Space (sp9)) :=
  propLogic20 _ _ _ Shared03.fact401 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1100 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic12 _ _ _ fact1002 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1101 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic12 _ _ _ fact1004 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1102 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic12 _ _ _ fact1006 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1103 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic20 _ _ _ Shared03.fact152 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1104 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic17 _ _ _ Shared03.fact399 fact1009 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1105 : TopologyByExample.BSpace (sp25) :=
  propLogic17 _ _ _ Shared01.fact312 Shared03.fact927 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1106 : TopologyByExample.BSpace (sp9) :=
  propLogic17 _ _ _ Shared03.fact184 fact1105 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1107 : TopologyByExample.CSpace (sp25) :=
  propLogic17 _ _ _ Shared01.fact314 Shared03.fact942 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1108 : TopologyByExample.CSpace (sp9) :=
  propLogic17 _ _ _ Shared03.fact185 fact1107 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1109 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic17 _ _ _ Shared03.fact187 fact1013 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1110 : ¬(CompactSpace (sp9)) :=
  propLogic12 _ _ _ fact1015 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1111 : LocallyCompactSpace (sp9) :=
  propLogic17 _ _ _ Shared03.fact186 fact1017 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1112 : PrespectralSpace (sp9) :=
  propLogic17 _ _ _ Shared03.fact395 fact1019 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1113 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic12 _ _ _ fact1021 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1114 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic12 _ _ _ fact1023 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1115 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact403 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1116 : ¬(Finite (sp9)) :=
  propLogic20 _ _ _ Shared03.fact214 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1117 : ¬(Countable (sp9)) :=
  propLogic12 _ _ _ fact1029 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1118 : FirstCountableTopology (sp9) :=
  propLogic17 _ _ _ Shared03.fact397 fact1031 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1119 : ¬(SecondCountableTopology (sp9)) :=
  propLogic12 _ _ _ fact1033 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1120 : BaireSpace (sp9) :=
  propLogic17 _ _ _ Shared03.fact393 fact1035 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1121 : T0Space (sp9) :=
  propLogic17 _ _ _ Shared03.fact150 fact1037 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact1122 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact151 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1123 : ¬(T1Space (sp29)) :=
  propLogic20 _ _ _ Shared03.fact400 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1124 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact398 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1125 : ¬(T2Space (sp29)) :=
  propLogic20 _ _ _ Shared03.fact401 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1126 : TopologyByExample.DSpace (sp29) :=
  propLogic17 _ _ _ Shared03.fact390 Shared03.fact960 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1127 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic17 _ _ _ Shared03.fact392 Shared03.fact988 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1128 : TopologyByExample.SoberSpace (sp29) :=
  propLogic17 _ _ _ Shared03.fact391 Shared03.fact976 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1129 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic20 _ _ _ Shared03.fact152 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1130 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic17 _ _ _ Shared03.fact399 Shared03.fact970 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1131 : TopologyByExample.BSpace (sp29) :=
  propLogic17 _ _ _ Shared03.fact184 Shared03.fact927 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1132 : TopologyByExample.CSpace (sp29) :=
  propLogic17 _ _ _ Shared03.fact185 Shared03.fact942 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1133 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic17 _ _ _ Shared03.fact187 Shared03.fact954 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1134 : ¬(CompactSpace (sp29)) :=
  propLogic12 _ _ _ Shared03.fact947 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1135 : LocallyCompactSpace (sp29) :=
  propLogic17 _ _ _ Shared03.fact186 Shared03.fact967 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1136 : PrespectralSpace (sp29) :=
  propLogic17 _ _ _ Shared03.fact395 Shared03.fact950 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1137 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic12 _ _ _ Shared03.fact944 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1138 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic12 _ _ _ Shared03.fact969 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1139 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic20 _ _ _ Shared03.fact403 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1140 : ¬(Finite (sp29)) :=
  propLogic20 _ _ _ Shared03.fact214 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1141 : ¬(Countable (sp29)) :=
  propLogic12 _ _ _ Shared03.fact956 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1142 : FirstCountableTopology (sp29) :=
  propLogic17 _ _ _ Shared03.fact397 Shared03.fact964 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1143 : ¬(SecondCountableTopology (sp29)) :=
  propLogic12 _ _ _ Shared03.fact973 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1144 : BaireSpace (sp29) :=
  propLogic17 _ _ _ Shared03.fact393 Shared03.fact939 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1145 : T0Space (sp29) :=
  propLogic17 _ _ _ Shared03.fact150 Shared03.fact979 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1146 : TopologyByExample.TDSpace (sp25) :=
  propLogic17 _ _ _ Shared01.fact331 fact379 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1147 : AlexandrovDiscrete (sp25) :=
  propLogic17 _ _ _ Shared03.fact1291 fact384 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp52)))
private theorem fact1148 : TopologyByExample.TDSpace (sp43) :=
  propLogic17 _ _ _ Shared02.fact264 Shared02.fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1149 : T1Space (sp43) :=
  propLogic17 _ _ _ Shared02.fact258 Shared03.fact655 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1150 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic12 _ _ _ Shared02.fact64 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1151 : ¬(T2Space (sp43)) :=
  propLogic12 _ _ _ Shared02.fact69 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1152 : TopologyByExample.DSpace (sp43) :=
  propLogic17 _ _ _ Shared02.fact259 Shared03.fact678 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1153 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ Shared02.fact246 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1154 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic17 _ _ _ fact1153 Shared03.fact667 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1155 : TopologyByExample.SoberSpace (sp43) :=
  propLogic17 _ _ _ Shared02.fact261 Shared03.fact666 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1156 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic12 _ _ _ Shared03.fact658 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1157 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic12 _ _ _ Shared03.fact684 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1158 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic12 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1159 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic12 _ _ _ Shared03.fact661 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1160 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic17 _ _ _ Shared02.fact256 Shared03.fact676 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1161 : CompactSpace (sp43) :=
  propLogic17 _ _ _ Shared02.fact249 Shared03.fact673 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1162 : LocallyCompactSpace (sp43) :=
  propLogic17 _ _ _ Shared02.fact254 Shared03.fact665 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1163 : PrespectralSpace (sp43) :=
  propLogic17 _ _ _ Shared02.fact255 Shared03.fact664 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1164 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic12 _ _ _ Shared03.fact671 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1165 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic12 _ _ _ Shared02.fact65 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1166 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic12 _ _ _ Shared03.fact656 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1167 : ¬(Finite (sp43)) :=
  propLogic12 _ _ _ Shared02.fact61 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1168 : ¬(Countable (sp43)) :=
  propLogic12 _ _ _ Shared02.fact59 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1169 : FirstCountableTopology (sp43) :=
  propLogic17 _ _ _ Shared02.fact260 Shared03.fact681 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1170 : ¬(SecondCountableTopology (sp43)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1171 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ Shared02.fact249 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1172 : BaireSpace TopologyByExample.DoubleArrow :=
  propLogic16 _ _ _ fact1171 Shared02.fact253 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1173 : BaireSpace (sp43) :=
  propLogic17 _ _ _ fact1172 Shared03.fact668 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1174 : T0Space (sp43) :=
  propLogic17 _ _ _ Shared02.fact265 Shared03.fact688 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1175 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic77 _ _ _ Shared00.fact1274 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1176 : ¬(T1Space (sp21)) :=
  propLogic77 _ _ _ Shared00.fact1276 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1177 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic77 _ _ _ Shared00.fact1269 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1178 : ¬(T2Space (sp21)) :=
  propLogic77 _ _ _ Shared00.fact1277 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1179 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic77 _ _ _ Shared03.fact1289 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1180 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic77 _ _ _ Shared03.fact1309 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1181 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic77 _ _ _ Shared03.fact1305 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1182 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic77 _ _ _ Shared00.fact1255 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1183 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic78 _ _ _ Shared02.fact238 Shared03.fact1296 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1184 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic77 _ _ _ Shared00.fact1256 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1185 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic77 _ _ _ Shared00.fact1258 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1186 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic78 _ _ _ Shared03.fact953 Shared00.fact1265 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1187 : ¬(CompactSpace (sp21)) :=
  propLogic79 _ _ _ Shared03.fact946 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1188 : LocallyCompactSpace (sp21) :=
  propLogic78 _ _ _ Shared03.fact933 Shared00.fact1270 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1189 : PrespectralSpace (sp21) :=
  propLogic78 _ _ _ Shared03.fact949 Shared00.fact1264 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1190 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic78 _ _ _ Shared02.fact224 Shared03.fact1286 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1191 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic79 _ _ _ Shared03.fact968 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1192 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic77 _ _ _ Shared00.fact1279 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1193 : ¬(Finite (sp21)) :=
  propLogic79 _ _ _ Shared03.fact945 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1194 : ¬(Countable (sp21)) :=
  propLogic79 _ _ _ Shared03.fact955 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1195 : FirstCountableTopology (sp21) :=
  propLogic78 _ _ _ Shared03.fact963 Shared03.fact1293 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1196 : ¬(SecondCountableTopology (sp21)) :=
  propLogic79 _ _ _ Shared03.fact972 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1197 : BaireSpace (sp21) :=
  propLogic78 _ _ _ Shared02.fact219 Shared03.fact1282 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1198 : T0Space (sp21) :=
  propLogic78 _ _ _ Shared03.fact978 Shared03.fact1307 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1199 : TopologyByExample.DSpace (sp46) :=
  propLogic17 _ _ _ Shared03.fact959 Shared01.fact1206 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1200 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic17 _ _ _ Shared03.fact936 Shared03.fact756 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1201 : TopologyByExample.SoberSpace (sp46) :=
  propLogic17 _ _ _ Shared03.fact975 Shared03.fact755 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1202 : PrespectralSpace (sp46) :=
  propLogic17 _ _ _ Shared03.fact949 Shared03.fact753 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1203 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic17 _ _ _ Shared02.fact224 Shared03.fact568 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1204 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic77 _ _ _ Shared00.fact596 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1205 : ¬(T1Space (sp19)) :=
  propLogic77 _ _ _ Shared00.fact599 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1206 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic77 _ _ _ Shared00.fact589 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1207 : ¬(T2Space (sp19)) :=
  propLogic77 _ _ _ Shared00.fact601 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1208 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic77 _ _ _ Shared00.fact578 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1209 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic77 _ _ _ Shared00.fact602 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1210 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic77 _ _ _ Shared00.fact595 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1211 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic77 _ _ _ Shared00.fact552 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1212 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic77 _ _ _ Shared00.fact591 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1213 : TopologyByExample.BSpace (sp19) :=
  propLogic78 _ _ _ Shared03.fact926 Shared00.fact555 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1214 : TopologyByExample.CSpace (sp19) :=
  propLogic78 _ _ _ Shared03.fact941 Shared00.fact562 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1215 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic78 _ _ _ Shared03.fact953 Shared00.fact573 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1216 : ¬(CompactSpace (sp19)) :=
  propLogic79 _ _ _ Shared03.fact946 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1217 : LocallyCompactSpace (sp19) :=
  propLogic78 _ _ _ Shared03.fact933 Shared00.fact590 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1218 : PrespectralSpace (sp19) :=
  propLogic78 _ _ _ Shared03.fact949 Shared00.fact570 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1219 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic78 _ _ _ Shared02.fact224 Shared00.fact565 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1220 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic79 _ _ _ Shared03.fact968 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1221 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic77 _ _ _ Shared00.fact609 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1222 : ¬(Finite (sp19)) :=
  propLogic79 _ _ _ Shared03.fact945 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1223 : ¬(Countable (sp19)) :=
  propLogic79 _ _ _ Shared03.fact955 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1224 : FirstCountableTopology (sp19) :=
  propLogic78 _ _ _ Shared03.fact963 Shared00.fact585 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1225 : ¬(SecondCountableTopology (sp19)) :=
  propLogic79 _ _ _ Shared03.fact972 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1226 : BaireSpace (sp19) :=
  propLogic78 _ _ _ Shared02.fact219 Shared00.fact560 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1227 : T0Space (sp19) :=
  propLogic78 _ _ _ Shared03.fact978 Shared00.fact597 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1228 : TopologyByExample.TDSpace (sp41) :=
  propLogic17 _ _ _ Shared02.fact242 Shared03.fact730 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1229 : ¬(T1Space (sp41)) :=
  propLogic12 _ _ _ Shared03.fact733 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1230 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic12 _ _ _ Shared03.fact722 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1231 : ¬(T2Space (sp41)) :=
  propLogic12 _ _ _ Shared03.fact735 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1232 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic12 _ _ _ Shared03.fact713 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1233 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic12 _ _ _ Shared03.fact721 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1234 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic12 _ _ _ Shared03.fact728 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1235 : AlexandrovDiscrete (sp41) :=
  propLogic17 _ _ _ Shared03.fact925 Shared03.fact691 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1236 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic12 _ _ _ Shared03.fact715 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1237 : TopologyByExample.BSpace (sp41) :=
  propLogic17 _ _ _ Shared03.fact926 Shared03.fact693 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1238 : TopologyByExample.CSpace (sp41) :=
  propLogic17 _ _ _ Shared03.fact941 Shared03.fact698 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1239 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic17 _ _ _ Shared03.fact953 Shared03.fact708 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1240 : ¬(CompactSpace (sp41)) :=
  propLogic20 _ _ _ Shared03.fact946 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1241 : LocallyCompactSpace (sp41) :=
  propLogic17 _ _ _ Shared03.fact933 Shared03.fact707 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1242 : PrespectralSpace (sp41) :=
  propLogic17 _ _ _ Shared03.fact949 Shared03.fact705 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1243 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic17 _ _ _ Shared02.fact224 Shared01.fact185 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1244 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic20 _ _ _ Shared03.fact968 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1245 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic12 _ _ _ Shared03.fact743 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1246 : ¬(Finite (sp41)) :=
  propLogic12 _ _ _ Shared03.fact716 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1247 : ¬(Countable (sp41)) :=
  propLogic12 _ _ _ Shared03.fact711 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1248 : FirstCountableTopology (sp41) :=
  propLogic17 _ _ _ Shared03.fact963 Shared03.fact718 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1249 : ¬(SecondCountableTopology (sp41)) :=
  propLogic12 _ _ _ Shared03.fact726 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1250 : BaireSpace (sp41) :=
  propLogic17 _ _ _ Shared02.fact219 Shared03.fact752 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1251 : T0Space (sp41) :=
  propLogic17 _ _ _ Shared03.fact978 Shared03.fact720 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1252 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic20 _ _ _ Shared03.fact151 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1253 : ¬(T1Space (sp22)) :=
  propLogic20 _ _ _ Shared03.fact400 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1254 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic20 _ _ _ Shared03.fact398 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1255 : ¬(T2Space (sp22)) :=
  propLogic20 _ _ _ Shared03.fact401 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1256 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic12 _ _ _ Shared01.fact1007 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1257 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic12 _ _ _ Shared01.fact1031 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1258 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic12 _ _ _ Shared01.fact1026 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1259 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic20 _ _ _ Shared03.fact152 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1260 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic17 _ _ _ Shared03.fact399 Shared01.fact1022 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1261 : TopologyByExample.BSpace (sp48) :=
  propLogic17 _ _ _ Shared03.fact926 Shared01.fact312 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1262 : TopologyByExample.BSpace (sp22) :=
  propLogic17 _ _ _ Shared03.fact184 fact1261 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1263 : TopologyByExample.CSpace (sp48) :=
  propLogic17 _ _ _ Shared03.fact941 Shared01.fact314 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1264 : TopologyByExample.CSpace (sp22) :=
  propLogic17 _ _ _ Shared03.fact185 fact1263 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1265 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic17 _ _ _ Shared03.fact187 Shared01.fact1004 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1266 : ¬(CompactSpace (sp22)) :=
  propLogic12 _ _ _ Shared01.fact998 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1267 : LocallyCompactSpace (sp22) :=
  propLogic17 _ _ _ Shared03.fact186 Shared01.fact1010 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1268 : PrespectralSpace (sp48) :=
  propLogic17 _ _ _ Shared03.fact949 Shared01.fact318 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1269 : PrespectralSpace (sp22) :=
  propLogic17 _ _ _ Shared03.fact395 fact1268 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1270 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic17 _ _ _ Shared02.fact224 Shared03.fact1285 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1271 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic17 _ _ _ Shared03.fact169 fact1270 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1272 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic12 _ _ _ Shared01.fact1012 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1273 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic20 _ _ _ Shared03.fact403 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1274 : ¬(Finite (sp22)) :=
  propLogic20 _ _ _ Shared03.fact214 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1275 : ¬(Countable (sp22)) :=
  propLogic12 _ _ _ Shared01.fact1006 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1276 : FirstCountableTopology (sp48) :=
  propLogic17 _ _ _ Shared03.fact963 Shared03.fact1292 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1277 : FirstCountableTopology (sp22) :=
  propLogic17 _ _ _ Shared03.fact397 fact1276 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1278 : ¬(SecondCountableTopology (sp22)) :=
  propLogic12 _ _ _ Shared01.fact1025 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1279 : BaireSpace (sp22) :=
  propLogic17 _ _ _ Shared03.fact393 Shared01.fact995 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1280 : T0Space (sp22) :=
  propLogic17 _ _ _ Shared03.fact150 Shared01.fact1028 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1281 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic11 _ _ _ Shared03.fact151 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1282 : ¬(T1Space (sp51)) :=
  propLogic11 _ _ _ Shared03.fact400 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1283 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic11 _ _ _ Shared03.fact398 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1284 : ¬(T2Space (sp51)) :=
  propLogic11 _ _ _ Shared03.fact401 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1285 : TopologyByExample.DSpace (sp51) :=
  propLogic76 _ _ _ Shared03.fact390 Shared03.fact959 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1286 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic76 _ _ _ Shared03.fact392 Shared03.fact936 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1287 : TopologyByExample.SoberSpace (sp51) :=
  propLogic76 _ _ _ Shared03.fact391 Shared03.fact975 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1288 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic11 _ _ _ Shared03.fact152 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1289 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic76 _ _ _ Shared03.fact399 Shared02.fact238 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1290 : TopologyByExample.BSpace (sp51) :=
  propLogic76 _ _ _ Shared03.fact184 Shared03.fact926 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1291 : TopologyByExample.CSpace (sp51) :=
  propLogic76 _ _ _ Shared03.fact185 Shared03.fact941 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1292 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic76 _ _ _ Shared03.fact187 Shared03.fact953 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1293 : ¬(CompactSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact946 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1294 : LocallyCompactSpace (sp51) :=
  propLogic76 _ _ _ Shared03.fact186 Shared03.fact933 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1295 : PrespectralSpace (sp51) :=
  propLogic76 _ _ _ Shared03.fact395 Shared03.fact949 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1296 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic76 _ _ _ Shared03.fact169 Shared02.fact224 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1297 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact968 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1298 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic11 _ _ _ Shared03.fact403 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1299 : ¬(Finite (sp51)) :=
  propLogic26 _ _ _ Shared03.fact945 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1300 : ¬(Countable (sp51)) :=
  propLogic26 _ _ _ Shared03.fact955 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1301 : FirstCountableTopology (sp51) :=
  propLogic76 _ _ _ Shared03.fact397 Shared03.fact963 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1302 : ¬(SecondCountableTopology (sp51)) :=
  propLogic26 _ _ _ Shared03.fact972 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1303 : BaireSpace (sp51) :=
  propLogic76 _ _ _ Shared03.fact393 Shared02.fact219 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1304 : T0Space (sp51) :=
  propLogic76 _ _ _ Shared03.fact150 Shared03.fact978 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1305 : TopologyByExample.TDSpace (sp48) :=
  propLogic17 _ _ _ Shared02.fact242 Shared01.fact331 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1306 : AlexandrovDiscrete (sp48) :=
  propLogic17 _ _ _ Shared03.fact925 Shared03.fact1291 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1307 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h2716 : Nonempty ℕ := condition604
  have _h2717 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition605
  propLogic69 _ _ _ Shared02.fact64 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1308 : ¬(T2Space (sp60)) :=
  have _h2720 : Nonempty ℕ := condition604
  have _h2721 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition605
  propLogic12 _ _ _ Shared02.fact69 («conditional_rule.product-t2» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1309 : TopologyByExample.SoberSpace (sp60) :=
  propLogic27 _ _ _ Shared02.fact812 Shared03.fact666 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1310 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic4 _ _ fact1309 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp60)))
private theorem fact1311 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h2728 : Nonempty ℕ := condition604
  have _h2729 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition605
  propLogic12 _ _ _ Shared03.fact658 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1312 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h2732 : Nonempty ℕ := condition604
  have _h2733 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition605
  propLogic70 _ _ _ _ _ Shared03.fact684 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1313 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h2736 : Nonempty ℕ := condition604
  have _h2737 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition605
  propLogic12 _ _ _ Shared03.fact662 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1314 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h2740 : Nonempty ℕ := condition604
  have _h2741 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition605
  propLogic12 _ _ _ Shared03.fact661 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1315 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2744 : Nonempty ℕ := condition604
  have _h2745 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition605
  propLogic12 _ _ _ Shared03.fact656 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1316 : ¬(Finite (sp60)) :=
  have _h2748 : Nonempty ℕ := condition604
  have _h2749 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition605
  propLogic12 _ _ _ Shared02.fact61 («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1317 : BaireSpace (sp60) :=
  have _h2752 : Nonempty ℕ := condition604
  have _h2753 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition605
  propLogic65 _ _ _ _ _ _ _ Shared02.fact782 Shared03.fact665 Shared03.fact667 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1318 : TopologyByExample.TDSpace (sp26) :=
  propLogic18 _ _ fact628 («conditional_rule.closed-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1319 : Nonempty (sp47) := by
  have h2759 : Nonempty (CofiniteTopology ℕ) := condition50
  let : Nonempty (CofiniteTopology ℕ) := h2759
  have h2758 : Nonempty (sp47) := inferInstance
  exact h2758
private theorem fact1320 : ¬(T1Space (sp26)) :=
  have _h2760 : Nonempty (sp47) := condition1319
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1321 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h2763 : Nonempty (sp47) := condition1319
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1322 : ¬(T2Space (sp26)) :=
  have _h2766 : Nonempty (sp47) := condition1319
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1323 : TopologyByExample.DSpace (sp26) :=
  propLogic18 _ _ fact634 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1324 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic14 _ _ fact635 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1325 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic14 _ _ fact636 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1326 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic13 _ _ fact637 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1327 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic24 _ _ _ fact638 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1328 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic14 _ _ fact639 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1329 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic14 _ _ fact640 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1330 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic18 _ _ fact642 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1331 : ¬(CompactSpace (sp26)) :=
  propLogic14 _ _ fact644 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1332 : LocallyCompactSpace (sp26) :=
  propLogic18 _ _ fact646 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1333 : PrespectralSpace (sp26) :=
  propLogic18 _ _ fact648 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1334 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic14 _ _ fact650 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1335 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic14 _ _ fact652 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1336 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h2795 : Nonempty (sp47) := condition1319
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1337 : ¬(Finite (sp26)) :=
  propLogic14 _ _ fact654 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1338 : Countable (sp26) :=
  propLogic18 _ _ fact656 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1339 : FirstCountableTopology (sp26) :=
  propLogic18 _ _ fact658 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1340 : SecondCountableTopology (sp26) :=
  propLogic18 _ _ fact660 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1341 : BaireSpace (sp26) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1342 : T0Space (sp26) :=
  propLogic18 _ _ fact663 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1343 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic12 _ _ _ Shared03.fact1110 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1344 : ¬(T2Space (sp63)) :=
  propLogic12 _ _ _ Shared03.fact1119 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1345 : TopologyByExample.WellFilteredSpace ℕ :=
  propLogic4 _ _ Shared00.fact133 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ)))
private theorem fact1346 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic17 _ _ _ fact1345 Shared03.fact1359 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1347 : TopologyByExample.SoberSpace (sp63) :=
  propLogic17 _ _ _ Shared02.fact812 Shared03.fact1090 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1348 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic12 _ _ _ Shared03.fact1064 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1349 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic12 _ _ _ Shared03.fact1087 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1350 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic12 _ _ _ Shared03.fact1066 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1351 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic12 _ _ _ Shared03.fact1065 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1352 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic12 _ _ _ Shared03.fact1123 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1353 : ¬(Finite (sp63)) :=
  propLogic20 _ _ _ Shared02.fact790 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1354 : BaireSpace (sp63) :=
  propLogic17 _ _ _ Shared02.fact782 Shared03.fact1069 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1355 : TopologyByExample.TDSpace (sp59) :=
  propLogic17 _ _ _ Shared02.fact327 fact148 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1356 : ¬(T1Space (sp59)) :=
  propLogic20 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1357 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact1158 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1358 : ¬(T2Space (sp59)) :=
  propLogic20 _ _ _ Shared03.fact1179 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1359 : TopologyByExample.DSpace (sp59) :=
  propLogic17 _ _ _ Shared03.fact1163 fact153 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1360 : TopologyByExample.WellFilteredSpace (OnePoint (ℕ)) :=
  propLogic48 _ _ _ _ _ _ _ _ _ _ Shared02.fact786 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1361 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic17 _ _ _ Shared02.fact331 fact1360 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1362 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic46 _ _ _ _ _ _ _ _ _ _ Shared02.fact786 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1363 : TopologyByExample.SoberSpace (sp59) :=
  propLogic17 _ _ _ Shared02.fact324 fact1362 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1364 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic13 _ _ Shared02.fact791 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1365 : ¬(AlexandrovDiscrete (OnePoint (ℕ))) :=
  propLogic21 _ _ _ fact147 fact1364 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1366 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic12 _ _ _ fact1365 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1367 : ¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ))) :=
  propLogic10 _ _ _ fact148 fact1365 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1368 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic12 _ _ _ fact1367 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1369 : ¬(TopologyByExample.CSpace (OnePoint (ℕ))) :=
  propLogic10 _ _ _ fact148 fact1365 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1370 : ¬(TopologyByExample.BSpace (OnePoint (ℕ))) :=
  propLogic0 _ _ fact1369 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint (ℕ))))
private theorem fact1371 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic12 _ _ _ fact1370 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1372 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic12 _ _ _ fact1369 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1373 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic17 _ _ _ Shared03.fact190 fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1374 : ¬(CompactSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact180 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1375 : LocallyCompactSpace (sp59) :=
  propLogic17 _ _ _ Shared03.fact189 fact164 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1376 : PrespectralSpace (sp59) :=
  propLogic17 _ _ _ Shared03.fact1146 fact170 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1377 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic17 _ _ _ Shared03.fact170 fact172 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1378 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact229 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1379 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact1157 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1380 : ¬(Finite (sp59)) :=
  propLogic20 _ _ _ Shared03.fact1150 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1381 : Countable (sp59) :=
  propLogic17 _ _ _ Shared03.fact202 fact178 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1382 : FirstCountableTopology (sp59) :=
  propLogic17 _ _ _ Shared03.fact1152 fact710 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1383 : SecondCountableTopology (sp59) :=
  propLogic17 _ _ _ Shared03.fact1167 fact713 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1384 : BaireSpace (OnePoint (ℕ)) :=
  propLogic41 _ _ Shared02.fact782 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1385 : BaireSpace (sp59) :=
  propLogic17 _ _ _ Shared03.fact1183 fact1384 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1386 : T0Space (sp59) :=
  propLogic17 _ _ _ Shared03.fact252 fact183 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1387 : TopologyByExample.TDSpace (sp61) :=
  propLogic18 _ _ fact148 («conditional_rule.open-extension-t-d» (X := (OnePoint (ℕ))))
private theorem fact1388 : PreconnectedSpace (sp61) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (OnePoint (ℕ))))
private theorem fact1389 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic45 _ _ Shared02.fact814 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact1390 : TopologyByExample.ScatteredSpace (sp61) :=
  propLogic18 _ _ fact1389 («conditional_rule.open-extension-scattered» (X := (OnePoint (ℕ))))
private theorem fact1391 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic32 _ _ _ fact1389 fact147 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact1392 : TopologyByExample.HasDispersionPoint (sp61) :=
  propLogic105 _ _ fact1391 («conditional_rule.open-extension-dispersion-point» (X := (OnePoint (ℕ))))
private theorem fact1393 : TopologyByExample.HasIsolatedPoint (sp61) :=
  propLogic106 _ _ _ fact1390 fact1392 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (sp61)) (h2 := h2))
private theorem fact1394 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic50 _ _ Shared02.fact790 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact1395 : ¬(Finite (sp61)) :=
  propLogic14 _ _ fact1394 («conditional_rule.open-extension-finite» (X := (OnePoint (ℕ))))
private theorem fact1396 : ¬(Subsingleton (sp61)) :=
  propLogic1 _ _ fact1395 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp61)))
private theorem fact1397 : ¬(T1Space (sp61)) :=
  propLogic71 _ _ _ _ fact1388 fact1393 fact1396 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp61)))
private theorem fact1398 : PrespectralSpace (sp61) :=
  propLogic18 _ _ fact170 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact1399 : T2Space (OnePoint (ℕ)) :=
  propLogic107 _ _ _ Shared02.fact786 Shared00.fact153 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact1400 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (ℕ))) :=
  propLogic94 _ _ _ fact1389 fact1364 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1401 : ¬(LocallyPathConnectedSpace (OnePoint (ℕ))) :=
  propLogic10 _ _ _ fact1399 fact1400 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (OnePoint (ℕ))))
private theorem fact1402 : ¬(LocallyPathConnectedSpace (sp61)) :=
  propLogic14 _ _ fact1401 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint (ℕ))))
private theorem fact1403 : ¬(IndiscreteTopology (sp61)) :=
  propLogic0 _ _ fact1402 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp61)))
private theorem fact1404 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic31 _ _ _ fact1388 fact1403 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp61)))
private theorem fact1405 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic64 _ _ _ fact1398 fact1404 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp61)))
private theorem fact1406 : CompactSpace (sp61) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (OnePoint (ℕ))))
private theorem fact1407 : Countable (sp61) :=
  propLogic18 _ _ fact178 («conditional_rule.open-extension-countable» (X := (OnePoint (ℕ))))
private theorem fact1408 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic94 _ _ _ fact1391 fact1364 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1409 : ¬(LocallyConnectedSpace (sp61)) :=
  propLogic14 _ _ fact1408 («conditional_rule.open-extension-locally-connected» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1410 : ¬(∃ o : LinearOrder (sp61), @OrderTopology (sp61) _ o.toPreorder) := by
  have h2945 : (∃ o : LinearOrder (sp61), @OrderTopology (sp61) _ o.toPreorder) → (PreconnectedSpace (sp61)) → (LocallyConnectedSpace (sp61)) := by
    clear * -
    let X : Type _ := sp61
    intro h1 h2
    let : PreconnectedSpace (sp61) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp61))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp61))
  have h2940 : ¬(∃ o : LinearOrder (sp61), @OrderTopology (sp61) _ o.toPreorder) := propLogic64 (PreconnectedSpace (sp61)) (∃ o : LinearOrder (sp61), @OrderTopology (sp61) _ o.toPreorder) (LocallyConnectedSpace (sp61)) fact1388 fact1409 h2945
  exact h2940
private theorem fact1411 : ¬(T2Space (sp61)) :=
  propLogic71 _ _ _ _ fact1406 fact1407 fact1410 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (sp61)))
private theorem fact1412 : TopologyByExample.DSpace (sp61) :=
  propLogic18 _ _ fact153 («conditional_rule.open-extension-d-space» (X := (OnePoint (ℕ))))
private theorem fact1413 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic18 _ _ fact1360 («conditional_rule.open-extension-well-filtered» (X := (OnePoint (ℕ))))
private theorem fact1414 : TopologyByExample.SoberSpace (sp61) :=
  propLogic18 _ _ fact1362 («conditional_rule.open-extension-sober» (X := (OnePoint (ℕ))))
private theorem fact1415 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic14 _ _ fact1365 («conditional_rule.open-extension-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1416 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic14 _ _ fact1367 («conditional_rule.open-extension-scott» (X := (OnePoint (ℕ))))
private theorem fact1417 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic14 _ _ fact1370 («conditional_rule.open-extension-b-space» (X := (OnePoint (ℕ))))
private theorem fact1418 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic14 _ _ fact1369 («conditional_rule.open-extension-c-space» (X := (OnePoint (ℕ))))
private theorem fact1419 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic18 _ _ fact165 («conditional_rule.open-extension-core-compact» (X := (OnePoint (ℕ))))
private theorem fact1420 : LocallyCompactSpace (sp61) :=
  propLogic18 _ _ fact164 («conditional_rule.open-extension-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact1421 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic18 _ _ fact172 («conditional_rule.open-extension-coherent» (X := (OnePoint (ℕ))))
private theorem fact1422 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic14 _ _ fact174 («conditional_rule.open-extension-noetherian» (X := (OnePoint (ℕ))))
private theorem fact1423 : FirstCountableTopology (sp61) :=
  propLogic18 _ _ fact710 («conditional_rule.open-extension-first-countable» (X := (OnePoint (ℕ))))
private theorem fact1424 : SecondCountableTopology (sp61) :=
  propLogic18 _ _ fact713 («conditional_rule.open-extension-second-countable» (X := (OnePoint (ℕ))))
private theorem fact1425 : BaireSpace (sp61) :=
  propLogic18 _ _ fact1384 («conditional_rule.open-extension-baire» (X := (OnePoint (ℕ))))
private theorem fact1426 : T0Space (sp61) :=
  propLogic18 _ _ fact183 («conditional_rule.open-extension-t0» (X := (OnePoint (ℕ))))
private theorem fact1427 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic14 _ _ fact717 («conditional_rule.closed-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1428 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2981 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2981
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1429 : Nonempty (sp34) := by
  have h2982 : Nonempty TopologyByExample.NatTopScottSpace := condition1428
  let : Nonempty TopologyByExample.NatTopScottSpace := h2982
  have h2980 : Nonempty (sp34) := inferInstance
  exact h2980
private theorem fact1430 : ¬(T1Space (sp12)) :=
  have _h2983 : Nonempty (sp34) := condition1429
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1431 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2986 : Nonempty (sp34) := condition1429
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1432 : ¬(T2Space (sp12)) :=
  have _h2989 : Nonempty (sp34) := condition1429
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1433 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic14 _ _ fact721 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1434 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic14 _ _ fact722 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1435 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic14 _ _ fact723 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1436 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic13 _ _ fact724 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1437 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic24 _ _ _ fact725 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1438 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic14 _ _ fact726 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1439 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic14 _ _ fact727 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1440 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic18 _ _ fact728 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1441 : CompactSpace (sp12) :=
  propLogic18 _ _ fact729 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1442 : LocallyCompactSpace (sp12) :=
  propLogic18 _ _ fact730 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1443 : PrespectralSpace (sp12) :=
  propLogic18 _ _ fact731 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1444 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic18 _ _ fact732 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1445 : TopologicalSpace.NoetherianSpace (sp12) :=
  propLogic18 _ _ fact733 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1446 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h3018 : Nonempty (sp34) := condition1429
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1447 : ¬(Finite (sp12)) :=
  propLogic14 _ _ fact735 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1448 : Countable (sp12) :=
  propLogic18 _ _ fact736 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1449 : FirstCountableTopology (sp12) :=
  propLogic18 _ _ fact737 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1450 : SecondCountableTopology (sp12) :=
  propLogic18 _ _ fact738 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1451 : BaireSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1452 : T0Space (sp12) :=
  propLogic18 _ _ fact740 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1453 : TopologyByExample.TDSpace (sp36) :=
  propLogic18 _ _ Shared03.fact846 («conditional_rule.closed-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1454 : Nonempty (sp54) := by
  have h3036 : Nonempty (CofiniteTopology ℕ) := condition50
  let : Nonempty (CofiniteTopology ℕ) := h3036
  have h3037 : Nonempty TopologyByExample.NatUpperSpace := condition741
  let : Nonempty TopologyByExample.NatUpperSpace := h3037
  have h3035 : Nonempty (sp54) := inferInstance
  exact h3035
private theorem fact1455 : ¬(T1Space (sp36)) :=
  have _h3038 : Nonempty (sp54) := condition1454
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1456 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h3041 : Nonempty (sp54) := condition1454
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1457 : ¬(T2Space (sp36)) :=
  have _h3044 : Nonempty (sp54) := condition1454
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1458 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic14 _ _ Shared03.fact840 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1459 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic14 _ _ Shared03.fact848 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1460 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic14 _ _ Shared03.fact845 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1461 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic13 _ _ Shared03.fact830 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1462 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact843 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1463 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic14 _ _ Shared03.fact831 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1464 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic14 _ _ Shared03.fact833 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1465 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic18 _ _ Shared03.fact838 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1466 : CompactSpace (sp36) :=
  propLogic18 _ _ Shared03.fact836 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1467 : LocallyCompactSpace (sp36) :=
  propLogic18 _ _ Shared03.fact842 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1468 : PrespectralSpace (sp36) :=
  propLogic18 _ _ Shared03.fact837 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1469 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic18 _ _ Shared03.fact835 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1470 : TopologicalSpace.NoetherianSpace (sp36) :=
  propLogic18 _ _ Shared03.fact834 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1471 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h3073 : Nonempty (sp54) := condition1454
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1472 : ¬(Finite (sp36)) :=
  propLogic14 _ _ fact746 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1473 : Countable (sp36) :=
  propLogic18 _ _ Shared03.fact839 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1474 : FirstCountableTopology (sp36) :=
  propLogic18 _ _ Shared03.fact841 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1475 : SecondCountableTopology (sp36) :=
  propLogic18 _ _ Shared03.fact844 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1476 : BaireSpace (sp36) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1477 : T0Space (sp36) :=
  propLogic18 _ _ Shared03.fact847 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1478 : TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared02.fact817 fact148 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1479 : T1Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared02.fact802 fact147 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1480 : TopologyByExample.KCSpace (OnePoint (ℕ)) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared02.fact786 Shared02.fact806 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1481 : TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared00.fact133 fact1480 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1482 : T2Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared02.fact786 fact1399 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1483 : TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared02.fact803 fact153 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1484 : TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ fact1345 fact1360 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1485 : TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared02.fact812 fact1362 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1486 : ¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic12 _ _ _ fact1365 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1487 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic12 _ _ _ fact1367 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1488 : ¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic12 _ _ _ fact1370 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1489 : ¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic12 _ _ _ fact1369 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1490 : TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared02.fact799 fact165 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1491 : ¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic20 _ _ _ Shared02.fact791 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1492 : LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared02.fact796 fact164 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1493 : PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared02.fact797 fact170 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1494 : TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared00.fact134 fact172 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1495 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic20 _ _ _ Shared00.fact148 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1496 : ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared02.fact793 fact169 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1497 : ¬(Finite ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic20 _ _ _ Shared02.fact790 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1498 : Countable ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared00.fact141 fact178 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1499 : FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared02.fact806 fact710 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1500 : SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared02.fact805 fact713 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1501 : BaireSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared02.fact782 fact1384 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1502 : T0Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic17 _ _ _ Shared02.fact815 fact183 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1503 : TopologyByExample.BSpace ℕ :=
  propLogic4 _ _ Shared02.fact816 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (ℕ)))
private theorem fact1504 : TopologyByExample.CSpace ℕ :=
  propLogic4 _ _ fact1503 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ)))
private theorem fact1505 : TopologyByExample.ScottTopologySpace ℕ :=
  propLogic32 _ _ _ fact1504 Shared02.fact803 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (ℕ)))
private theorem fact1506 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact111 («conditional_rule.sum-t-d» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1507 : ¬(T1Space (sp28)) :=
  propLogic26 _ _ _ Shared01.fact949 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1508 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic26 _ _ _ Shared01.fact951 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1509 : ¬(T2Space (sp28)) :=
  propLogic26 _ _ _ Shared01.fact953 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1510 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
private theorem fact1511 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1510 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1512 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1511 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1513 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact1512 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1514 : TopologyByExample.DSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact1513 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1515 : TopologyByExample.DSpace (sp28) :=
  propLogic76 _ _ _ fact1514 Shared03.fact96 («conditional_rule.sum-d-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1516 : TopologyByExample.KCSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact1512 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1517 : TopologyByExample.WellFilteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1516 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1518 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic76 _ _ _ fact1517 Shared03.fact95 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1519 : TopologyByExample.SoberSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact1512 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1520 : TopologyByExample.SoberSpace (sp28) :=
  propLogic76 _ _ _ fact1519 Shared03.fact94 («conditional_rule.sum-sober» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1521 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic26 _ _ _ Shared03.fact63 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1522 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1510 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1523 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1510 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1524 : AlexandrovDiscrete TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic16 _ _ _ fact1522 fact1523 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1525 : TopologyByExample.BSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1524 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1526 : TopologyByExample.CSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1525 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1527 : TopologyByExample.ScottTopologySpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic32 _ _ _ fact1526 fact1514 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1528 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic76 _ _ _ fact1527 Shared03.fact110 («conditional_rule.sum-scott» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1529 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact72 («conditional_rule.sum-b-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1530 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact71 («conditional_rule.sum-c-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1531 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact69 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1532 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h3197 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h3197
  have h3198 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h3197
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h3198
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h3197
    let h_infinite := h3198
    exact (Infinite.not_finite))
private theorem fact1533 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic2 _ _ _ fact1510 fact1532 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1534 : ¬(CompactSpace (sp28)) :=
  propLogic11 _ _ _ fact1533 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1535 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact70 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1536 : ¬(PrespectralSpace (sp28)) :=
  propLogic26 _ _ _ Shared03.fact84 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1537 : TopologyByExample.CoherentSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact1516 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1538 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic76 _ _ _ fact1537 Shared03.fact79 («conditional_rule.sum-coherent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1539 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic1 _ _ fact1533 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1540 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic11 _ _ _ fact1539 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1541 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic26 _ _ _ Shared01.fact955 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1542 : ¬(Finite (sp28)) :=
  propLogic11 _ _ _ fact1532 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1543 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h3219 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h3219
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h3219
    exact (not_countable))
private theorem fact1544 : ¬(Countable (sp28)) :=
  propLogic11 _ _ _ fact1543 («conditional_rule.sum-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1545 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact1511 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1546 : FirstCountableTopology (sp28) :=
  propLogic76 _ _ _ fact1545 Shared03.fact103 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1547 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1510 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1548 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic33 _ _ _ fact1547 fact1543 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1549 : ¬(SecondCountableTopology (sp28)) :=
  propLogic11 _ _ _ fact1548 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1550 : ¬(BaireSpace (sp28)) :=
  propLogic26 _ _ _ Shared01.fact936 («conditional_rule.sum-baire» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1551 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1547 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1552 : T0Space (sp28) :=
  propLogic76 _ _ _ fact1551 Shared03.fact56 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
-- 10000000000111000000000: sum(telophase, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (14337 : Nat).testBit i.val) :=
  Core.mk_realises 14337 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact11) (dec_true fact12) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact23, realises36⟩
-- 10000000000111110000000: sum(either-or, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (63489 : Nat).testBit i.val) :=
  Core.mk_realises 63489 (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true fact35) (dec_true fact36) (dec_true fact37) (dec_true fact38) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63489 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact47, realises115⟩
-- 10000000000111111000000: product(cofinite-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared00.fact716, Shared00.fact719, Shared00.fact709, Shared00.fact721, Shared00.fact703, Shared00.fact722, Shared00.fact715, Shared00.fact679, Shared00.fact713, Shared00.fact686, Shared00.fact688, Shared00.fact698, Shared00.fact693, Shared00.fact710, Shared00.fact695, Shared00.fact691, Shared00.fact690, Shared00.fact725, Shared00.fact706, Shared00.fact702, Shared00.fact707, Shared00.fact714, Shared00.fact687⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (129025 : Nat).testBit i.val) :=
  Core.mk_realises 129025 (dec_true Shared00.fact716) (dec_false Shared00.fact719) (dec_false Shared00.fact709) (dec_false Shared00.fact721) (dec_false Shared00.fact703) (dec_false Shared00.fact722) (dec_false Shared00.fact715) (dec_false Shared00.fact679) (dec_false Shared00.fact713) (dec_false Shared00.fact686) (dec_false Shared00.fact688) (dec_true Shared00.fact698) (dec_true Shared00.fact693) (dec_true Shared00.fact710) (dec_true Shared00.fact695) (dec_true Shared00.fact691) (dec_true Shared00.fact690) (dec_false Shared00.fact725) (dec_false Shared00.fact706) (dec_false Shared00.fact702) (dec_false Shared00.fact707) (dec_false Shared00.fact714) (dec_false Shared00.fact687)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129025 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact718, realises123⟩
-- 10001000000111111000000: open-extension(product(cofinite-naturals, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) := ⟨fact49, fact53, fact54, fact55, fact57, fact59, fact61, fact63, fact65, fact67, fact69, fact71, fact72, fact74, fact76, fact79, fact80, fact81, fact83, fact85, fact87, fact89, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) = (fun i ↦ (129041 : Nat).testBit i.val) :=
  Core.mk_realises 129041 (dec_true fact49) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact57) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact65) (dec_false fact67) (dec_false fact69) (dec_true fact71) (dec_true fact72) (dec_true fact74) (dec_true fact76) (dec_true fact79) (dec_true fact80) (dec_false fact81) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))), inferInstance, fact93, realises125⟩
-- 11001000000111111000000: product(cofinite-naturals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (T1Space ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) := ⟨fact48, fact94, fact95, fact96, fact56, fact58, fact60, fact62, fact64, fact66, fact68, fact70, fact97, fact73, fact75, fact78, fact77, fact98, fact82, fact84, fact86, fact88, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)) = (fun i ↦ (129043 : Nat).testBit i.val) :=
  Core.mk_realises 129043 (dec_true fact48) (dec_true fact94) (dec_false fact95) (dec_false fact96) (dec_true fact56) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_false fact64) (dec_false fact66) (dec_false fact68) (dec_true fact70) (dec_true fact97) (dec_true fact73) (dec_true fact75) (dec_true fact78) (dec_true fact77) (dec_false fact98) (dec_false fact82) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (CofiniteTopology ℝ)), inferInstance, fact92, realises126⟩
-- 11001000000101100001000: sum(discrete-naturals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (TopologyByExample.TDSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (550931 : Nat).testBit i.val) :=
  Core.mk_realises 550931 (dec_true fact99) (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_true fact112) (dec_true fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_true fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550931 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact122, realises160⟩
-- 11001000000101110001000: sum(discrete-naturals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (583699 : Nat).testBit i.val) :=
  Core.mk_realises 583699 (dec_true fact123) (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_true fact136) (dec_true fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583699 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact146, realises199⟩
-- 11001000000111110001000: sum(almost-disjoint-noetherian-nat, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) := ⟨fact149, fact150, fact151, fact152, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact166, fact167, fact168, fact171, fact173, fact175, fact176, fact177, fact179, fact180, fact181, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))) = (fun i ↦ (587795 : Nat).testBit i.val) :=
  Core.mk_realises 587795 (dec_true fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact166) (dec_true fact167) (dec_true fact168) (dec_true fact171) (dec_true fact173) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587795 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))), inferInstance, fact184, realises204⟩
-- 00001000000101000000100: sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness229 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact185, fact186, fact187, fact188, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact198, fact202, fact204, fact206, fact208, fact210, fact211, fact212, fact214, fact216, fact218, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises229 : Core.studyRow (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  Core.mk_realises 1058832 (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact198) (dec_false fact202) (dec_true fact204) (dec_false fact206) (dec_false fact208) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact214) (dec_true fact216) (dec_false fact218) (dec_false fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact221, realises229⟩
-- 00000000100101000000100: sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness232 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact222, fact223, fact224, fact225, Shared02.fact517, Shared02.fact550, Shared02.fact543, fact226, Shared02.fact534, fact227, fact229, fact231, fact232, fact234, fact235, Shared02.fact513, fact236, fact237, fact238, fact239, Shared02.fact526, Shared02.fact538, fact240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises232 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  Core.mk_realises 1059072 (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false Shared02.fact517) (dec_false Shared02.fact550) (dec_false Shared02.fact543) (dec_false fact226) (dec_true Shared02.fact534) (dec_false fact227) (dec_false fact229) (dec_true fact231) (dec_false fact232) (dec_true fact234) (dec_false fact235) (dec_false Shared02.fact513) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_true Shared02.fact526) (dec_false Shared02.fact538) (dec_false fact240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, Shared02.fact548, realises232⟩
-- 00000000101101000000100: sum(real-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness234 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises234 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  Core.mk_realises 1060096 (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_true fact251) (dec_true fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow234 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact264, realises234⟩
-- 00000000100111000000100: open-extension(sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness240 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) := ⟨fact265, fact268, fact269, fact270, Shared02.fact518, Shared02.fact551, Shared02.fact544, fact271, Shared02.fact535, fact272, fact273, fact274, Shared02.fact515, fact275, fact276, Shared02.fact514, fact277, fact278, fact279, fact280, Shared02.fact527, Shared02.fact539, fact281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises240 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  Core.mk_realises 1063168 (dec_false fact265) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false Shared02.fact518) (dec_false Shared02.fact551) (dec_false Shared02.fact544) (dec_false fact271) (dec_true Shared02.fact535) (dec_false fact272) (dec_false fact273) (dec_true fact274) (dec_true Shared02.fact515) (dec_true fact275) (dec_false fact276) (dec_false Shared02.fact514) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_true Shared02.fact527) (dec_false Shared02.fact539) (dec_false fact281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow240 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, Shared02.fact549, realises240⟩
-- 00000000101111000000100: open-extension(sum(real-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness242 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact282, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises242 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1064192 : Nat).testBit i.val) :=
  Core.mk_realises 1064192 (dec_false fact282) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_true fact293) (dec_true fact294) (dec_true fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow242 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064192 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact306, realises242⟩
-- 00000000100101100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness248 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact316, fact317, fact319, fact320, fact321, fact323, fact324, fact326, fact327, fact329, fact330, fact331, fact333, fact334, fact335, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises248 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  Core.mk_realises 1075456 (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact316) (dec_true fact317) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_false fact323) (dec_true fact324) (dec_true fact326) (dec_false fact327) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact333) (dec_true fact334) (dec_false fact335) (dec_false fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow248 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact337, realises248⟩
-- 00000000011101100000100: sum(nat-top-scott, sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness249 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact338, fact339, fact340, fact341, fact343, fact345, fact347, fact348, fact350, fact352, fact354, fact356, fact358, fact360, fact362, fact364, fact366, fact367, fact368, fact370, fact372, fact374, fact376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises249 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  Core.mk_realises 1076736 (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact343) (dec_false fact345) (dec_false fact347) (dec_false fact348) (dec_false fact350) (dec_true fact352) (dec_true fact354) (dec_true fact356) (dec_false fact358) (dec_true fact360) (dec_true fact362) (dec_false fact364) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact370) (dec_true fact372) (dec_false fact374) (dec_false fact376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow249 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact378, realises249⟩
-- 10000001011101100000100: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness250 : (TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact380, fact381, fact382, fact383, fact342, fact344, fact346, fact385, fact349, fact351, fact353, fact355, fact357, fact359, fact361, fact363, fact365, fact386, fact387, fact369, fact371, fact373, fact375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises250 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  Core.mk_realises 1076865 (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact342) (dec_false fact344) (dec_false fact346) (dec_true fact385) (dec_false fact349) (dec_true fact351) (dec_true fact353) (dec_true fact355) (dec_false fact357) (dec_true fact359) (dec_true fact361) (dec_false fact363) (dec_false fact365) (dec_false fact386) (dec_false fact387) (dec_false fact369) (dec_true fact371) (dec_false fact373) (dec_false fact375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow250 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact377, realises250⟩
-- 00000000111101100000100: sum(nat-top-scott, sum(nat-upper-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness251 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact388, fact389, fact390, fact391, fact393, fact395, fact397, fact398, fact400, fact402, fact404, fact406, fact408, fact410, fact412, fact414, fact416, fact417, fact418, fact420, fact422, fact424, fact426⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises251 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1076992 : Nat).testBit i.val) :=
  Core.mk_realises 1076992 (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact393) (dec_false fact395) (dec_false fact397) (dec_false fact398) (dec_true fact400) (dec_true fact402) (dec_true fact404) (dec_true fact406) (dec_false fact408) (dec_true fact410) (dec_true fact412) (dec_false fact414) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact420) (dec_true fact422) (dec_false fact424) (dec_false fact426)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow251 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact428, realises251⟩
-- 10000001111101100000100: sum(nat-upper-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness252 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact429, fact430, fact431, fact432, fact392, fact394, fact396, fact433, fact399, fact401, fact403, fact405, fact407, fact409, fact411, fact413, fact415, fact434, fact435, fact419, fact421, fact423, fact425⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises252 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1077121 : Nat).testBit i.val) :=
  Core.mk_realises 1077121 (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact392) (dec_false fact394) (dec_false fact396) (dec_true fact433) (dec_true fact399) (dec_true fact401) (dec_true fact403) (dec_true fact405) (dec_false fact407) (dec_true fact409) (dec_true fact411) (dec_false fact413) (dec_false fact415) (dec_false fact434) (dec_false fact435) (dec_false fact419) (dec_true fact421) (dec_false fact423) (dec_false fact425)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow252 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1077121 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact427, realises252⟩
-- 11001000000111100000100: sum(double-arrow, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness257 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact447, fact449, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact462, fact463, fact464, fact465, fact466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  Core.mk_realises 1079315 (dec_true fact436) (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact447) (dec_false fact449) (dec_false fact452) (dec_false fact453) (dec_true fact454) (dec_true fact455) (dec_true fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact467, realises257⟩
-- 00000000100101110000100: sum(discrete-reals, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness300 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises300 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  Core.mk_realises 1108224 (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_true fact476) (dec_false fact477) (dec_false fact478) (dec_true fact479) (dec_false fact480) (dec_true fact481) (dec_true fact482) (dec_true fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true fact488) (dec_false fact489) (dec_false fact490)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow300 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact491, realises300⟩
-- 00000000011101110000100: sum(nat-top-scott, sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness301 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact492, fact493, fact494, fact495, fact497, fact499, fact501, fact502, fact504, fact506, fact508, fact510, fact512, fact514, fact516, fact518, fact520, fact521, fact522, fact524, fact526, fact528, fact530⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises301 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  Core.mk_realises 1109504 (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact497) (dec_false fact499) (dec_false fact501) (dec_false fact502) (dec_false fact504) (dec_true fact506) (dec_true fact508) (dec_true fact510) (dec_false fact512) (dec_true fact514) (dec_true fact516) (dec_true fact518) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact524) (dec_true fact526) (dec_false fact528) (dec_false fact530)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow301 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact532, realises301⟩
-- 10000001011101110000100: sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness302 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact533, fact534, fact535, fact536, fact496, fact498, fact500, fact537, fact503, fact505, fact507, fact509, fact511, fact513, fact515, fact517, fact519, fact538, fact539, fact523, fact525, fact527, fact529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises302 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  Core.mk_realises 1109633 (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact496) (dec_false fact498) (dec_false fact500) (dec_true fact537) (dec_false fact503) (dec_true fact505) (dec_true fact507) (dec_true fact509) (dec_false fact511) (dec_true fact513) (dec_true fact515) (dec_true fact517) (dec_false fact519) (dec_false fact538) (dec_false fact539) (dec_false fact523) (dec_true fact525) (dec_false fact527) (dec_false fact529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow302 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact531, realises302⟩
-- 00000000111101110000100: sum(nat-top-scott, sum(discrete-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness303 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact540, fact541, fact542, fact543, fact545, fact547, fact549, fact550, fact552, fact554, fact556, fact558, fact560, fact562, fact564, fact566, fact568, fact569, fact570, fact572, fact574, fact576, fact578⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises303 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  Core.mk_realises 1109760 (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact545) (dec_false fact547) (dec_false fact549) (dec_false fact550) (dec_true fact552) (dec_true fact554) (dec_true fact556) (dec_true fact558) (dec_false fact560) (dec_true fact562) (dec_true fact564) (dec_true fact566) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact572) (dec_true fact574) (dec_false fact576) (dec_false fact578)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow303 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact580, realises303⟩
-- 10000001111101110000100: sum(discrete-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness304 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact581, fact582, fact583, fact584, fact544, fact546, fact548, fact585, fact551, fact553, fact555, fact557, fact559, fact561, fact563, fact565, fact567, fact586, fact587, fact571, fact573, fact575, fact577⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises304 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  Core.mk_realises 1109889 (dec_true fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact544) (dec_false fact546) (dec_false fact548) (dec_true fact585) (dec_true fact551) (dec_true fact553) (dec_true fact555) (dec_true fact557) (dec_false fact559) (dec_true fact561) (dec_true fact563) (dec_true fact565) (dec_false fact567) (dec_false fact586) (dec_false fact587) (dec_false fact571) (dec_true fact573) (dec_false fact575) (dec_false fact577)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow304 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact579, realises304⟩
-- 11001000000101100000110: sum(cofinite-naturals, product(discrete-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness359 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact589, fact591, fact592, fact593, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact603, fact607, fact609, fact611, fact613, fact615, fact616, fact617, fact619, fact621, fact623, fact624⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises359 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  Core.mk_realises 3172371 (dec_true fact589) (dec_true fact591) (dec_false fact592) (dec_false fact593) (dec_true fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_true fact603) (dec_false fact607) (dec_true fact609) (dec_true fact611) (dec_false fact613) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact619) (dec_true fact621) (dec_true fact623) (dec_false fact624)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow359 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact626, realises359⟩
-- 11001000000101100001110: sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness438 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact628, fact630, fact631, fact632, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact642, fact644, fact646, fact648, fact650, fact652, fact653, fact654, fact656, fact658, fact660, fact661⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises438 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  Core.mk_realises 3696659 (dec_true fact628) (dec_true fact630) (dec_false fact631) (dec_false fact632) (dec_true fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_true fact642) (dec_false fact644) (dec_true fact646) (dec_true fact648) (dec_false fact650) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_true fact656) (dec_true fact658) (dec_true fact660) (dec_false fact661)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow438 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact663, realises438⟩
-- 11001000000101110001110: sum(cofinite-naturals, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness472 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) := ⟨fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises472 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (ℕ)) = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  Core.mk_realises 3729427 (dec_true fact664) (dec_true fact665) (dec_false fact666) (dec_false fact667) (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_false fact676) (dec_true fact677) (dec_true fact678) (dec_true fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_true fact684) (dec_true fact685) (dec_false fact686)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow472 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (ℕ)), inferInstance, fact687, realises472⟩
-- 11001000000111110001110: sum(cofinite-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness482 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) := ⟨fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact711, fact714, fact715⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises482 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  Core.mk_realises 3733523 (dec_true fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691) (dec_true fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_true fact700) (dec_true fact701) (dec_true fact702) (dec_true fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_true fact711) (dec_true fact714) (dec_false fact715)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow482 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact716, realises482⟩
-- 00000000000111111001110: sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness488 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises488 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  Core.mk_realises 3799040 (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_true fact728) (dec_true fact729) (dec_true fact730) (dec_true fact731) (dec_true fact732) (dec_true fact733) (dec_false fact734) (dec_false fact735) (dec_true fact736) (dec_true fact737) (dec_true fact738) (dec_false fact739)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow488 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact740, realises488⟩
-- 10000000000111111001110: product(cofinite-naturals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness489 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact846, fact742, fact743, fact744, Shared03.fact840, Shared03.fact848, Shared03.fact845, Shared03.fact830, Shared03.fact843, Shared03.fact831, Shared03.fact833, Shared03.fact838, Shared03.fact836, Shared03.fact842, Shared03.fact837, Shared03.fact835, Shared03.fact834, fact745, fact746, Shared03.fact839, Shared03.fact841, Shared03.fact844, Shared03.fact832⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises489 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  Core.mk_realises 3799041 (dec_true Shared03.fact846) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false Shared03.fact840) (dec_false Shared03.fact848) (dec_false Shared03.fact845) (dec_false Shared03.fact830) (dec_false Shared03.fact843) (dec_false Shared03.fact831) (dec_false Shared03.fact833) (dec_true Shared03.fact838) (dec_true Shared03.fact836) (dec_true Shared03.fact842) (dec_true Shared03.fact837) (dec_true Shared03.fact835) (dec_true Shared03.fact834) (dec_false fact745) (dec_false fact746) (dec_true Shared03.fact839) (dec_true Shared03.fact841) (dec_true Shared03.fact844) (dec_false Shared03.fact832)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow489 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact847, realises489⟩
-- 10000000000111000000001: closed-extension(sum(telophase, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness540 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact747, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises540 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  Core.mk_realises 4208641 (dec_true fact747) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_true fact759) (dec_true fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_true fact770)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow540 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact771, realises540⟩
-- 00001000000111000000001: sum(telophase, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness541 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises541 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  Core.mk_realises 4208656 (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_true fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_true fact783) (dec_true fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_true fact794)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow541 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact795, realises541⟩
-- 00001000000111100000001: sum(spec-reals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness567 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises567 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  Core.mk_realises 4225040 (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_true fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_true fact807) (dec_true fact808) (dec_true fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact818)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow567 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact819, realises567⟩
-- 10001000000111100000001: product(cofinite-reals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness568 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared00.fact752, Shared00.fact755, Shared00.fact747, Shared00.fact756, Shared00.fact745, Shared00.fact757, Shared00.fact749, fact821, fact822, fact823, fact824, Shared00.fact743, Shared00.fact739, Shared00.fact748, Shared00.fact741, Shared00.fact737, fact825, Shared00.fact758, fact826, Shared00.fact744, Shared00.fact746, fact827, Shared00.fact735⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises568 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  Core.mk_realises 4225041 (dec_true Shared00.fact752) (dec_false Shared00.fact755) (dec_false Shared00.fact747) (dec_false Shared00.fact756) (dec_true Shared00.fact745) (dec_false Shared00.fact757) (dec_false Shared00.fact749) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true Shared00.fact743) (dec_true Shared00.fact739) (dec_true Shared00.fact748) (dec_true Shared00.fact741) (dec_false Shared00.fact737) (dec_false fact825) (dec_false Shared00.fact758) (dec_false fact826) (dec_false Shared00.fact744) (dec_false Shared00.fact746) (dec_false fact827) (dec_true Shared00.fact735)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow568 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared00.fact753, realises568⟩
-- 11001000000111100000001: product(cofinite-reals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness569 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared02.fact770, Shared02.fact772, Shared02.fact764, Shared02.fact773, Shared02.fact761, Shared02.fact774, Shared02.fact769, Shared02.fact751, Shared02.fact767, Shared02.fact752, Shared02.fact754, Shared02.fact759, Shared02.fact757, Shared02.fact765, Shared02.fact758, Shared02.fact755, Shared02.fact766, Shared02.fact775, Shared02.fact762, Shared02.fact760, Shared02.fact763, Shared02.fact768, Shared02.fact753⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises569 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  Core.mk_realises 4225043 (dec_true Shared02.fact770) (dec_true Shared02.fact772) (dec_false Shared02.fact764) (dec_false Shared02.fact773) (dec_true Shared02.fact761) (dec_false Shared02.fact774) (dec_false Shared02.fact769) (dec_false Shared02.fact751) (dec_false Shared02.fact767) (dec_false Shared02.fact752) (dec_false Shared02.fact754) (dec_true Shared02.fact759) (dec_true Shared02.fact757) (dec_true Shared02.fact765) (dec_true Shared02.fact758) (dec_false Shared02.fact755) (dec_false Shared02.fact766) (dec_false Shared02.fact775) (dec_false Shared02.fact762) (dec_false Shared02.fact760) (dec_false Shared02.fact763) (dec_false Shared02.fact768) (dec_true Shared02.fact753)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow569 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact771, realises569⟩
-- 10000000000111110000001: closed-extension(sum(either-or, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness648 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact828, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises648 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  Core.mk_realises 4257793 (dec_true fact828) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact842) (dec_true fact843) (dec_true fact844) (dec_true fact845) (dec_true fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow648 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact854, realises648⟩
-- 00001000000111110000001: sum(either-or, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness649 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises649 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  Core.mk_realises 4257808 (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_true fact866) (dec_true fact867) (dec_true fact868) (dec_true fact869) (dec_true fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow649 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact878, realises649⟩
-- 10001000000111110000001: sum(either-or, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness650 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises650 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  Core.mk_realises 4257809 (dec_true fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact890) (dec_true fact891) (dec_true fact892) (dec_true fact893) (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow650 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact902, realises650⟩
-- 10000000000111111000001: closed-extension(product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness660 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact903, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises660 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  Core.mk_realises 4323329 (dec_true fact903) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915) (dec_true fact916) (dec_true fact917) (dec_true fact918) (dec_true fact919) (dec_true fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_true fact926)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow660 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact927, realises660⟩
-- 00001000000111111000001: product(cofinite-reals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness661 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) := ⟨Shared03.fact901, Shared03.fact905, Shared03.fact893, Shared03.fact907, Shared03.fact887, Shared03.fact908, Shared03.fact899, Shared03.fact853, Shared03.fact897, Shared03.fact860, Shared03.fact868, Shared03.fact880, Shared03.fact874, Shared03.fact894, Shared03.fact876, Shared03.fact871, Shared03.fact870, Shared03.fact911, Shared03.fact890, Shared03.fact884, Shared03.fact891, Shared03.fact898, Shared03.fact867⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises661 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  Core.mk_realises 4323344 (dec_false Shared03.fact901) (dec_false Shared03.fact905) (dec_false Shared03.fact893) (dec_false Shared03.fact907) (dec_true Shared03.fact887) (dec_false Shared03.fact908) (dec_false Shared03.fact899) (dec_false Shared03.fact853) (dec_false Shared03.fact897) (dec_false Shared03.fact860) (dec_false Shared03.fact868) (dec_true Shared03.fact880) (dec_true Shared03.fact874) (dec_true Shared03.fact894) (dec_true Shared03.fact876) (dec_true Shared03.fact871) (dec_true Shared03.fact870) (dec_false Shared03.fact911) (dec_false Shared03.fact890) (dec_false Shared03.fact884) (dec_false Shared03.fact891) (dec_false Shared03.fact898) (dec_true Shared03.fact867)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow661 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact903, realises661⟩
-- 10001000000111111000001: open-extension(cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness662 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) := ⟨Shared02.fact432, Shared02.fact435, Shared02.fact425, Shared02.fact436, Shared02.fact419, Shared02.fact437, Shared02.fact431, Shared02.fact396, Shared02.fact429, Shared02.fact403, Shared02.fact406, Shared02.fact414, fact928, Shared02.fact426, Shared02.fact411, Shared02.fact409, fact929, Shared02.fact438, Shared02.fact422, Shared02.fact418, Shared02.fact423, Shared02.fact430, Shared02.fact405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises662 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  Core.mk_realises 4323345 (dec_true Shared02.fact432) (dec_false Shared02.fact435) (dec_false Shared02.fact425) (dec_false Shared02.fact436) (dec_true Shared02.fact419) (dec_false Shared02.fact437) (dec_false Shared02.fact431) (dec_false Shared02.fact396) (dec_false Shared02.fact429) (dec_false Shared02.fact403) (dec_false Shared02.fact406) (dec_true Shared02.fact414) (dec_true fact928) (dec_true Shared02.fact426) (dec_true Shared02.fact411) (dec_true Shared02.fact409) (dec_true fact929) (dec_false Shared02.fact438) (dec_false Shared02.fact422) (dec_false Shared02.fact418) (dec_false Shared02.fact423) (dec_false Shared02.fact430) (dec_true Shared02.fact405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow662 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℝ)), inferInstance, Shared02.fact434, realises662⟩
-- 11001000000111111000001: cofinite-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness663 : (TopologyByExample.TDSpace (CofiniteTopology ℝ)) ∧ (T1Space (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℝ))) ∧ (¬(T2Space (CofiniteTopology ℝ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ)) ∧ (CompactSpace (CofiniteTopology ℝ)) ∧ (LocallyCompactSpace (CofiniteTopology ℝ)) ∧ (PrespectralSpace (CofiniteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℝ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℝ))) ∧ (¬(Finite (CofiniteTopology ℝ))) ∧ (¬(Countable (CofiniteTopology ℝ))) ∧ (¬(FirstCountableTopology (CofiniteTopology ℝ))) ∧ (¬(SecondCountableTopology (CofiniteTopology ℝ))) ∧ (BaireSpace (CofiniteTopology ℝ)) := ⟨Shared03.fact895, Shared03.fact854, Shared03.fact892, Shared03.fact906, Shared03.fact855, Shared03.fact856, Shared03.fact857, Shared03.fact850, Shared03.fact896, Shared03.fact859, Shared03.fact858, Shared03.fact878, Shared03.fact872, Shared03.fact877, Shared03.fact875, Shared02.fact408, Shared03.fact869, Shared03.fact910, Shared03.fact889, Shared03.fact883, Shared03.fact849, Shared03.fact888, Shared03.fact861⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises663 : Core.studyRow (CofiniteTopology ℝ) = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  Core.mk_realises 4323347 (dec_true Shared03.fact895) (dec_true Shared03.fact854) (dec_false Shared03.fact892) (dec_false Shared03.fact906) (dec_true Shared03.fact855) (dec_false Shared03.fact856) (dec_false Shared03.fact857) (dec_false Shared03.fact850) (dec_false Shared03.fact896) (dec_false Shared03.fact859) (dec_false Shared03.fact858) (dec_true Shared03.fact878) (dec_true Shared03.fact872) (dec_true Shared03.fact877) (dec_true Shared03.fact875) (dec_true Shared02.fact408) (dec_true Shared03.fact869) (dec_false Shared03.fact910) (dec_false Shared03.fact889) (dec_false Shared03.fact883) (dec_false Shared03.fact849) (dec_false Shared03.fact888) (dec_true Shared03.fact861)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow663 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℝ), inferInstance, Shared03.fact902, realises663⟩
-- 11111110000000010100001: cohen-modified-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness670 : (TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank) ∧ (T1Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank) ∧ (T2Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(CompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(PrespectralSpace TopologyByExample.CohenModifiedPlank)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(Finite TopologyByExample.CohenModifiedPlank)) ∧ (¬(Countable TopologyByExample.CohenModifiedPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (BaireSpace TopologyByExample.CohenModifiedPlank) := ⟨fact932, fact931, fact933, fact930, fact934, fact935, fact936, fact938, fact939, fact943, fact942, fact944, fact945, fact941, fact946, fact947, fact948, fact949, fact951, fact950, fact937, fact952, fact954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises670 : Core.studyRow (TopologyByExample.CohenModifiedPlank) = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  Core.mk_realises 4358271 (dec_true fact932) (dec_true fact931) (dec_true fact933) (dec_true fact930) (dec_true fact934) (dec_true fact935) (dec_true fact936) (dec_false fact938) (dec_false fact939) (dec_false fact943) (dec_false fact942) (dec_false fact944) (dec_false fact945) (dec_false fact941) (dec_false fact946) (dec_true fact947) (dec_false fact948) (dec_true fact949) (dec_false fact951) (dec_false fact950) (dec_false fact937) (dec_false fact952) (dec_true fact954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow670 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CohenModifiedPlank), inferInstance, fact955, realises670⟩
-- 00001000000101000000101: closed-extension(sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness758 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact956, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises758 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  Core.mk_realises 5253136 (dec_false fact956) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_true fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_true fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_false fact979) (dec_true fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow758 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact981, realises758⟩
-- 11001110000101000000101: product(telophase, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness762 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) := ⟨fact982, fact983, fact984, fact985, fact189, fact987, fact986, fact988, fact989, fact990, fact991, fact197, fact201, fact203, fact205, fact207, fact209, fact992, fact993, fact213, fact215, fact217, fact994⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises762 : Core.studyRow ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  Core.mk_realises 5253235 (dec_true fact982) (dec_true fact983) (dec_false fact984) (dec_false fact985) (dec_true fact189) (dec_true fact987) (dec_true fact986) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_true fact197) (dec_false fact201) (dec_true fact203) (dec_false fact205) (dec_false fact207) (dec_false fact209) (dec_false fact992) (dec_false fact993) (dec_false fact213) (dec_true fact215) (dec_false fact217) (dec_true fact994)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow762 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)), inferInstance, fact220, realises762⟩
-- 00000000100101100000101: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness787 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact995, fact997, fact999, fact1001, fact1003, fact1005, fact1007, fact1008, fact1010, fact1011, fact1012, fact1014, fact1016, fact1018, fact1020, fact1022, fact1024, fact1026, fact1028, fact1030, fact1032, fact1034, fact1036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises787 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  Core.mk_realises 5269760 (dec_false fact995) (dec_false fact997) (dec_false fact999) (dec_false fact1001) (dec_false fact1003) (dec_false fact1005) (dec_false fact1007) (dec_false fact1008) (dec_true fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1014) (dec_false fact1016) (dec_true fact1018) (dec_true fact1020) (dec_false fact1022) (dec_false fact1024) (dec_false fact1026) (dec_false fact1028) (dec_false fact1030) (dec_true fact1032) (dec_false fact1034) (dec_true fact1036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow787 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1038, realises787⟩
-- 00001110100101100000101: sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness788 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact307, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact315, Shared02.fact533, fact318, fact228, fact230, fact322, fact233, fact325, Shared02.fact512, fact328, fact1045, fact1046, fact332, Shared02.fact525, Shared02.fact537, fact1047⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises788 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  Core.mk_realises 5269872 (dec_false fact307) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042) (dec_true fact1043) (dec_true fact1044) (dec_false fact315) (dec_true Shared02.fact533) (dec_false fact318) (dec_false fact228) (dec_true fact230) (dec_false fact322) (dec_true fact233) (dec_true fact325) (dec_false Shared02.fact512) (dec_false fact328) (dec_false fact1045) (dec_false fact1046) (dec_false fact332) (dec_true Shared02.fact525) (dec_false Shared02.fact537) (dec_true fact1047)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow788 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, Shared02.fact547, realises788⟩
-- 00000000011101100000101: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness789 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises789 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  Core.mk_realises 5271040 (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_true fact1057) (dec_true fact1058) (dec_true fact1059) (dec_false fact1060) (dec_true fact1061) (dec_true fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_false fact1069) (dec_true fact1070)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow789 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1071, realises789⟩
-- 10000001011101100000101: sum(discrete-reals, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness790 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises790 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  Core.mk_realises 5271169 (dec_true fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_false fact1080) (dec_true fact1081) (dec_true fact1082) (dec_true fact1083) (dec_false fact1084) (dec_true fact1085) (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true fact1092) (dec_false fact1093) (dec_true fact1094)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow790 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1095, realises790⟩
-- 00000000111101100000101: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness791 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1106, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises791 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  Core.mk_realises 5271296 (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104) (dec_true fact1106) (dec_true fact1108) (dec_true fact1109) (dec_false fact1110) (dec_true fact1111) (dec_true fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_true fact1118) (dec_false fact1119) (dec_true fact1120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow791 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1121, realises791⟩
-- 00001110111101100000101: sum(nat-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness792 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises792 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  Core.mk_realises 5271408 (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_true fact1126) (dec_true fact1127) (dec_true fact1128) (dec_false fact1129) (dec_true fact1130) (dec_true fact1131) (dec_true fact1132) (dec_true fact1133) (dec_false fact1134) (dec_true fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_false fact1143) (dec_true fact1144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow792 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1145, realises792⟩
-- 10000001111101100000101: sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness793 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1146, fact996, fact998, fact1000, fact1002, fact1004, fact1006, fact1147, fact1009, fact1105, fact1107, fact1013, fact1015, fact1017, fact1019, fact1021, fact1023, fact1025, fact1027, fact1029, fact1031, fact1033, fact1035⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises793 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  Core.mk_realises 5271425 (dec_true fact1146) (dec_false fact996) (dec_false fact998) (dec_false fact1000) (dec_false fact1002) (dec_false fact1004) (dec_false fact1006) (dec_true fact1147) (dec_true fact1009) (dec_true fact1105) (dec_true fact1107) (dec_true fact1013) (dec_false fact1015) (dec_true fact1017) (dec_true fact1019) (dec_false fact1021) (dec_false fact1023) (dec_false fact1025) (dec_false fact1027) (dec_false fact1029) (dec_true fact1031) (dec_false fact1033) (dec_true fact1035)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow793 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1037, realises793⟩
-- 10001111111101100000101: product(poset-two-zeros, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness794 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) := ⟨fact379, Shared03.fact985, Shared03.fact966, Shared03.fact987, Shared03.fact960, Shared03.fact988, Shared03.fact976, fact384, Shared03.fact970, Shared03.fact927, Shared03.fact942, Shared03.fact954, Shared03.fact947, Shared03.fact967, Shared03.fact950, Shared03.fact944, Shared03.fact969, Shared03.fact992, Shared03.fact961, Shared03.fact956, Shared03.fact964, Shared03.fact973, Shared03.fact939⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises794 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  Core.mk_realises 5271537 (dec_true fact379) (dec_false Shared03.fact985) (dec_false Shared03.fact966) (dec_false Shared03.fact987) (dec_true Shared03.fact960) (dec_true Shared03.fact988) (dec_true Shared03.fact976) (dec_true fact384) (dec_true Shared03.fact970) (dec_true Shared03.fact927) (dec_true Shared03.fact942) (dec_true Shared03.fact954) (dec_false Shared03.fact947) (dec_true Shared03.fact967) (dec_true Shared03.fact950) (dec_false Shared03.fact944) (dec_false Shared03.fact969) (dec_false Shared03.fact992) (dec_false Shared03.fact961) (dec_false Shared03.fact956) (dec_true Shared03.fact964) (dec_false Shared03.fact973) (dec_true Shared03.fact939)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow794 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)), inferInstance, Shared03.fact979, realises794⟩
-- 11001110000111100000101: sum(double-arrow, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness801 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1148, fact1149, fact1150, fact1151, fact1152, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises801 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  Core.mk_realises 5273715 (dec_true fact1148) (dec_true fact1149) (dec_false fact1150) (dec_false fact1151) (dec_true fact1152) (dec_true fact1154) (dec_true fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_true fact1161) (dec_true fact1162) (dec_true fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169) (dec_false fact1170) (dec_true fact1173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow801 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1174, realises801⟩
-- 00000000100101110000101: sum(discrete-reals, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness855 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises855 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  Core.mk_realises 5302528 (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_true fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_false fact1187) (dec_true fact1188) (dec_true fact1189) (dec_true fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_true fact1195) (dec_false fact1196) (dec_true fact1197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow855 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1198, realises855⟩
-- 00001110100101110000101: sum(discrete-reals, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness856 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared00.fact1078, Shared00.fact1082, Shared00.fact1060, Shared00.fact1084, fact1199, fact1200, fact1201, Shared00.fact1028, Shared00.fact1074, Shared00.fact1031, Shared00.fact1037, Shared00.fact1050, Shared00.fact1040, Shared00.fact1061, fact1202, fact1203, Shared00.fact1063, Shared00.fact1087, Shared00.fact1053, Shared00.fact1052, Shared00.fact1057, Shared00.fact1077, Shared00.fact1036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises856 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  Core.mk_realises 5302640 (dec_false Shared00.fact1078) (dec_false Shared00.fact1082) (dec_false Shared00.fact1060) (dec_false Shared00.fact1084) (dec_true fact1199) (dec_true fact1200) (dec_true fact1201) (dec_false Shared00.fact1028) (dec_true Shared00.fact1074) (dec_false Shared00.fact1031) (dec_false Shared00.fact1037) (dec_true Shared00.fact1050) (dec_false Shared00.fact1040) (dec_true Shared00.fact1061) (dec_true fact1202) (dec_true fact1203) (dec_false Shared00.fact1063) (dec_false Shared00.fact1087) (dec_false Shared00.fact1053) (dec_false Shared00.fact1052) (dec_true Shared00.fact1057) (dec_false Shared00.fact1077) (dec_true Shared00.fact1036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow856 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared00.fact1080, realises856⟩
-- 00000000011101110000101: sum(discrete-reals, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness857 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises857 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  Core.mk_realises 5303808 (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_true fact1213) (dec_true fact1214) (dec_true fact1215) (dec_false fact1216) (dec_true fact1217) (dec_true fact1218) (dec_true fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_false fact1225) (dec_true fact1226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow857 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1227, realises857⟩
-- 10000001011101110000101: sum(discrete-reals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness858 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises858 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  Core.mk_realises 5303937 (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_true fact1237) (dec_true fact1238) (dec_true fact1239) (dec_false fact1240) (dec_true fact1241) (dec_true fact1242) (dec_true fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_true fact1248) (dec_false fact1249) (dec_true fact1250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow858 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1251, realises858⟩
-- 00000000111101110000101: sum(nat-top-scott, sum(discrete-reals, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness859 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1262, fact1264, fact1265, fact1266, fact1267, fact1269, fact1271, fact1272, fact1273, fact1274, fact1275, fact1277, fact1278, fact1279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises859 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  Core.mk_realises 5304064 (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_true fact1260) (dec_true fact1262) (dec_true fact1264) (dec_true fact1265) (dec_false fact1266) (dec_true fact1267) (dec_true fact1269) (dec_true fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1277) (dec_false fact1278) (dec_true fact1279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow859 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1280, realises859⟩
-- 00001110111101110000101: sum(nat-top-scott, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness860 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises860 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  Core.mk_realises 5304176 (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_true fact1286) (dec_true fact1287) (dec_false fact1288) (dec_true fact1289) (dec_true fact1290) (dec_true fact1291) (dec_true fact1292) (dec_false fact1293) (dec_true fact1294) (dec_true fact1295) (dec_true fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_false fact1302) (dec_true fact1303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow860 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1304, realises860⟩
-- 10000001111101110000101: sum(discrete-reals, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness861 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1305, Shared01.fact1029, Shared01.fact1009, Shared01.fact1030, Shared01.fact1007, Shared01.fact1031, Shared01.fact1026, fact1306, Shared01.fact1022, fact1261, fact1263, Shared01.fact1004, Shared01.fact998, Shared01.fact1010, fact1268, fact1270, Shared01.fact1012, Shared01.fact1032, Shared01.fact1008, Shared01.fact1006, fact1276, Shared01.fact1025, Shared01.fact995⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises861 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  Core.mk_realises 5304193 (dec_true fact1305) (dec_false Shared01.fact1029) (dec_false Shared01.fact1009) (dec_false Shared01.fact1030) (dec_false Shared01.fact1007) (dec_false Shared01.fact1031) (dec_false Shared01.fact1026) (dec_true fact1306) (dec_true Shared01.fact1022) (dec_true fact1261) (dec_true fact1263) (dec_true Shared01.fact1004) (dec_false Shared01.fact998) (dec_true Shared01.fact1010) (dec_true fact1268) (dec_true fact1270) (dec_false Shared01.fact1012) (dec_false Shared01.fact1032) (dec_false Shared01.fact1008) (dec_false Shared01.fact1006) (dec_true fact1276) (dec_false Shared01.fact1025) (dec_true Shared01.fact995)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow861 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared01.fact1028, realises861⟩
-- 11111111111101110100101: discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness886 : (TopologyByExample.TDSpace (WithDiscreteTopology ℝ)) ∧ (T1Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (WithDiscreteTopology ℝ)) ∧ (T2Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (WithDiscreteTopology ℝ)) ∧ (AlexandrovDiscrete (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.BSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ)) ∧ (¬(CompactSpace (WithDiscreteTopology ℝ))) ∧ (LocallyCompactSpace (WithDiscreteTopology ℝ)) ∧ (PrespectralSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) ∧ (¬(Finite (WithDiscreteTopology ℝ))) ∧ (¬(Countable (WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (WithDiscreteTopology ℝ))) ∧ (BaireSpace (WithDiscreteTopology ℝ)) := ⟨Shared02.fact242, Shared03.fact958, Shared03.fact935, Shared03.fact934, Shared03.fact959, Shared03.fact936, Shared03.fact975, Shared03.fact925, Shared02.fact238, Shared03.fact926, Shared03.fact941, Shared03.fact953, Shared03.fact946, Shared03.fact933, Shared03.fact949, Shared02.fact224, Shared03.fact968, Shared03.fact924, Shared03.fact945, Shared03.fact955, Shared03.fact963, Shared03.fact972, Shared02.fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises886 : Core.studyRow (WithDiscreteTopology ℝ) = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  Core.mk_realises 5435391 (dec_true Shared02.fact242) (dec_true Shared03.fact958) (dec_true Shared03.fact935) (dec_true Shared03.fact934) (dec_true Shared03.fact959) (dec_true Shared03.fact936) (dec_true Shared03.fact975) (dec_true Shared03.fact925) (dec_true Shared02.fact238) (dec_true Shared03.fact926) (dec_true Shared03.fact941) (dec_true Shared03.fact953) (dec_false Shared03.fact946) (dec_true Shared03.fact933) (dec_true Shared03.fact949) (dec_true Shared02.fact224) (dec_false Shared03.fact968) (dec_true Shared03.fact924) (dec_false Shared03.fact945) (dec_false Shared03.fact955) (dec_true Shared03.fact963) (dec_false Shared03.fact972) (dec_true Shared02.fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow886 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  ⟨(WithDiscreteTopology ℝ), inferInstance, Shared03.fact978, realises886⟩
-- 11111110000111110100101: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness887 : (TopologyByExample.TDSpace TopologyByExample.DoubleArrow) ∧ (T1Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleArrow) ∧ (T2Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.SoberSpace TopologyByExample.DoubleArrow) ∧ (¬(AlexandrovDiscrete TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace TopologyByExample.DoubleArrow) ∧ (LocallyCompactSpace TopologyByExample.DoubleArrow) ∧ (PrespectralSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (¬(SecondCountableTopology TopologyByExample.DoubleArrow)) ∧ (BaireSpace TopologyByExample.DoubleArrow) := ⟨Shared02.fact264, Shared02.fact258, Shared02.fact246, Shared02.fact245, Shared02.fact259, fact1153, Shared02.fact261, fact446, fact448, fact451, fact450, Shared02.fact256, Shared02.fact249, Shared02.fact254, Shared02.fact255, Shared02.fact247, Shared02.fact262, Shared02.fact252, fact461, Shared02.fact257, Shared02.fact260, Shared02.fact263, fact1172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises887 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  Core.mk_realises 5437567 (dec_true Shared02.fact264) (dec_true Shared02.fact258) (dec_true Shared02.fact246) (dec_true Shared02.fact245) (dec_true Shared02.fact259) (dec_true fact1153) (dec_true Shared02.fact261) (dec_false fact446) (dec_false fact448) (dec_false fact451) (dec_false fact450) (dec_true Shared02.fact256) (dec_true Shared02.fact249) (dec_true Shared02.fact254) (dec_true Shared02.fact255) (dec_true Shared02.fact247) (dec_false Shared02.fact262) (dec_true Shared02.fact252) (dec_false fact461) (dec_false Shared02.fact257) (dec_true Shared02.fact260) (dec_false Shared02.fact263) (dec_true fact1172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow887 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, Shared02.fact265, realises887⟩
-- 11001110000101100000111: product(discrete-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness933 : (TopologyByExample.TDSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact588, fact590, fact1307, fact1308, fact594, fact1310, fact1309, fact1311, fact1312, fact1313, fact1314, fact602, fact606, fact608, fact610, fact612, fact614, fact1315, fact1316, fact618, fact620, fact622, fact1317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises933 : Core.studyRow ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  Core.mk_realises 7366771 (dec_true fact588) (dec_true fact590) (dec_false fact1307) (dec_false fact1308) (dec_true fact594) (dec_true fact1310) (dec_true fact1309) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact602) (dec_false fact606) (dec_true fact608) (dec_true fact610) (dec_false fact612) (dec_false fact614) (dec_false fact1315) (dec_false fact1316) (dec_false fact618) (dec_true fact620) (dec_true fact622) (dec_true fact1317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow933 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact625, realises933⟩
-- 10001000000101100001111: closed-extension(sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1031 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact1318, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1031 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  Core.mk_realises 7890961 (dec_true fact1318) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_true fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_true fact1330) (dec_false fact1331) (dec_true fact1332) (dec_true fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact1338) (dec_true fact1339) (dec_true fact1340) (dec_true fact1341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1031 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))), inferInstance, fact1342, realises1031⟩
-- 11001110000101100001111: sum(discrete-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1034 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact627, fact629, fact1343, fact1344, fact633, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact641, fact643, fact645, fact647, fact649, fact651, fact1352, fact1353, fact655, fact657, fact659, fact1354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1034 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  Core.mk_realises 7891059 (dec_true fact627) (dec_true fact629) (dec_false fact1343) (dec_false fact1344) (dec_true fact633) (dec_true fact1346) (dec_true fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact641) (dec_false fact643) (dec_true fact645) (dec_true fact647) (dec_false fact649) (dec_false fact651) (dec_false fact1352) (dec_false fact1353) (dec_true fact655) (dec_true fact657) (dec_true fact659) (dec_true fact1354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1034 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact662, realises1034⟩
-- 10001110000101110001111: sum(khalimsky-line, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1076 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) := ⟨fact1355, fact1356, fact1357, fact1358, fact1359, fact1361, fact1363, fact1366, fact1368, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1076 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))) = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  Core.mk_realises 7923825 (dec_true fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_true fact1359) (dec_true fact1361) (dec_true fact1363) (dec_false fact1366) (dec_false fact1368) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_false fact1374) (dec_true fact1375) (dec_true fact1376) (dec_true fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383) (dec_true fact1385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1076 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))), inferInstance, fact1386, realises1076⟩
-- 10001110000111110001111: open-extension(one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1090 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) := ⟨fact1387, fact1397, fact1405, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1406, fact1420, fact1398, fact1421, fact1422, fact1404, fact1395, fact1407, fact1423, fact1424, fact1425⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1090 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint (ℕ))) = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  Core.mk_realises 7927921 (dec_true fact1387) (dec_false fact1397) (dec_false fact1405) (dec_false fact1411) (dec_true fact1412) (dec_true fact1413) (dec_true fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_true fact1419) (dec_true fact1406) (dec_true fact1420) (dec_true fact1398) (dec_true fact1421) (dec_false fact1422) (dec_false fact1404) (dec_false fact1395) (dec_true fact1407) (dec_true fact1423) (dec_true fact1424) (dec_true fact1425)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1090 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint (ℕ))), inferInstance, fact1426, realises1090⟩
-- 00000000000111111001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1099 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1427, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1099 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  Core.mk_realises 7993344 (dec_false fact1427) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442) (dec_true fact1443) (dec_true fact1444) (dec_true fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1099 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1452, realises1099⟩
-- 10000000000111111001111: closed-extension(product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1100 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1453, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1100 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  Core.mk_realises 7993345 (dec_true fact1453) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_true fact1466) (dec_true fact1467) (dec_true fact1468) (dec_true fact1469) (dec_true fact1470) (dec_false fact1471) (dec_false fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475) (dec_true fact1476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1477, realises1100⟩
-- 11111110000101110101111: sum(discrete-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1112 : (TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T2Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(Finite ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((ℕ) ⊕ (OnePoint (ℕ)))) := ⟨fact1478, fact1479, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1112 : Core.studyRow ((ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  Core.mk_realises 8054911 (dec_true fact1478) (dec_true fact1479) (dec_true fact1481) (dec_true fact1482) (dec_true fact1483) (dec_true fact1484) (dec_true fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_true fact1490) (dec_false fact1491) (dec_true fact1492) (dec_true fact1493) (dec_true fact1494) (dec_false fact1495) (dec_true fact1496) (dec_false fact1497) (dec_true fact1498) (dec_true fact1499) (dec_true fact1500) (dec_true fact1501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact1502, realises1112⟩
-- 11111111111101110101111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1113 : (TopologyByExample.TDSpace ℕ) ∧ (T1Space ℕ) ∧ (TopologyByExample.KCSpace ℕ) ∧ (T2Space ℕ) ∧ (TopologyByExample.DSpace ℕ) ∧ (TopologyByExample.WellFilteredSpace ℕ) ∧ (TopologyByExample.SoberSpace ℕ) ∧ (AlexandrovDiscrete ℕ) ∧ (TopologyByExample.ScottTopologySpace ℕ) ∧ (TopologyByExample.BSpace ℕ) ∧ (TopologyByExample.CSpace ℕ) ∧ (TopologyByExample.CoreCompactSpace ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (PrespectralSpace ℕ) ∧ (TopologyByExample.CoherentSpace ℕ) ∧ (¬(TopologicalSpace.NoetherianSpace ℕ)) ∧ (ZeroDimensionalSpace ℕ) ∧ (¬(Finite ℕ)) ∧ (Countable ℕ) ∧ (FirstCountableTopology ℕ) ∧ (SecondCountableTopology ℕ) ∧ (BaireSpace ℕ) := ⟨Shared02.fact817, Shared02.fact802, Shared00.fact133, Shared02.fact786, Shared02.fact803, fact1345, Shared02.fact812, Shared02.fact816, fact1505, fact1503, fact1504, Shared02.fact799, Shared02.fact791, Shared02.fact796, Shared02.fact797, Shared00.fact134, Shared00.fact148, Shared02.fact793, Shared02.fact790, Shared00.fact141, Shared02.fact806, Shared02.fact805, Shared02.fact782⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1113 : Core.studyRow (ℕ) = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  Core.mk_realises 8056831 (dec_true Shared02.fact817) (dec_true Shared02.fact802) (dec_true Shared00.fact133) (dec_true Shared02.fact786) (dec_true Shared02.fact803) (dec_true fact1345) (dec_true Shared02.fact812) (dec_true Shared02.fact816) (dec_true fact1505) (dec_true fact1503) (dec_true fact1504) (dec_true Shared02.fact799) (dec_false Shared02.fact791) (dec_true Shared02.fact796) (dec_true Shared02.fact797) (dec_true Shared00.fact134) (dec_false Shared00.fact148) (dec_true Shared02.fact793) (dec_false Shared02.fact790) (dec_true Shared00.fact141) (dec_true Shared02.fact806) (dec_true Shared02.fact805) (dec_true Shared02.fact782)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared02.fact815, realises1113⟩
-- 11111110000111110101111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1114 : (TopologyByExample.TDSpace (OnePoint (ℕ))) ∧ (T1Space (OnePoint (ℕ))) ∧ (TopologyByExample.KCSpace (OnePoint (ℕ))) ∧ (T2Space (OnePoint (ℕ))) ∧ (TopologyByExample.DSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (ℕ))) ∧ (TopologyByExample.SoberSpace (OnePoint (ℕ))) ∧ (¬(AlexandrovDiscrete (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint (ℕ))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (PrespectralSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CoherentSpace (OnePoint (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (SecondCountableTopology (OnePoint (ℕ))) ∧ (BaireSpace (OnePoint (ℕ))) := ⟨fact148, fact147, fact1480, fact1399, fact153, fact1360, fact1362, fact1365, fact1367, fact1370, fact1369, fact165, fact162, fact164, fact170, fact172, fact174, fact169, fact1394, fact178, fact710, fact713, fact1384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1114 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  Core.mk_realises 8059007 (dec_true fact148) (dec_true fact147) (dec_true fact1480) (dec_true fact1399) (dec_true fact153) (dec_true fact1360) (dec_true fact1362) (dec_false fact1365) (dec_false fact1367) (dec_false fact1370) (dec_false fact1369) (dec_true fact165) (dec_true fact162) (dec_true fact164) (dec_true fact170) (dec_true fact172) (dec_false fact174) (dec_true fact169) (dec_false fact1394) (dec_true fact178) (dec_true fact710) (dec_true fact713) (dec_true fact1384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, fact183, realises1114⟩
-- 00001110100000010000100: sum(discrete-ordinal-limit-successors, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1140 : (¬(TopologyByExample.TDSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1506, fact1507, fact1508, fact1509, fact1515, fact1518, fact1520, fact1521, fact1528, fact1529, fact1530, fact1531, fact1534, fact1535, fact1536, fact1538, fact1540, fact1541, fact1542, fact1544, fact1546, fact1549, fact1550⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1140 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (1081712 : Nat).testBit i.val) :=
  Core.mk_realises 1081712 (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1515) (dec_true fact1518) (dec_true fact1520) (dec_false fact1521) (dec_true fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_true fact1538) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1544) (dec_true fact1546) (dec_false fact1549) (dec_false fact1550)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1552, realises1140⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
