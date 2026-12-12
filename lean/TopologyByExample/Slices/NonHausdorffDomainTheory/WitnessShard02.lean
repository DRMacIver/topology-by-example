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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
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
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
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
private noncomputable abbrev sp0 := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp1 := (TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp4 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp5 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp6 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp7 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp8 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp9 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp11 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp12 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp13 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp14 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp16 := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp17 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp18 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp19 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp21 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp22 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp23 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))
private noncomputable abbrev sp26 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp28 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp29 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp30 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp31 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp32 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := (ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp34 := TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp35 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp36 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp37 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev sp38 := (WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp39 := TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))
private noncomputable abbrev sp40 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp41 := (CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp42 := (CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp43 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp44 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp45 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp46 := (CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp47 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp48 := (CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp49 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp50 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))
private noncomputable abbrev sp52 := (TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp53 := (TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp54 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp55 := (CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp56 := (CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp57 := (TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp58 := (ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension (CofiniteTopology ℝ)
private noncomputable abbrev sp60 := (TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp61 := (ℕ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (OnePoint (ℕ))
private noncomputable abbrev sp63 := (CofiniteTopology ℕ) × (CofiniteTopology ℝ)
private noncomputable abbrev sp64 := (ℕ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp65 := (CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp66 := (ℝ × ℝ) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev sp67 := (CofiniteTopology ℕ) ⊕ (ℕ)
private theorem fact0 : TopologyByExample.TDSpace (sp35) :=
  propLogic24 _ _ _ Shared03.fact1041 Shared02.fact925 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact1 : ¬(T1Space (sp35)) :=
  propLogic18 _ _ _ Shared02.fact928 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic18 _ _ _ Shared02.fact918 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact3 : ¬(T2Space (sp35)) :=
  propLogic18 _ _ _ Shared02.fact930 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic18 _ _ _ Shared02.fact912 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic18 _ _ _ Shared02.fact931 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic18 _ _ _ Shared02.fact924 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic18 _ _ _ Shared02.fact887 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic18 _ _ _ Shared02.fact922 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic18 _ _ _ Shared02.fact894 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic18 _ _ _ Shared02.fact897 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact11 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic24 _ _ _ Shared03.fact1051 Shared02.fact907 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact12 : CompactSpace (sp35) :=
  propLogic24 _ _ _ Shared03.fact1047 Shared02.fact902 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact13 : LocallyCompactSpace (sp35) :=
  propLogic24 _ _ _ Shared03.fact1050 Shared02.fact919 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact14 : ¬(PrespectralSpace (sp35)) :=
  propLogic14 _ _ _ Shared03.fact1035 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic14 _ _ _ Shared03.fact1045 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic14 _ _ _ Shared03.fact1067 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic18 _ _ _ Shared02.fact934 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact18 : ¬(Finite (sp35)) :=
  propLogic18 _ _ _ Shared02.fact915 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact19 : ¬(Countable (sp35)) :=
  propLogic18 _ _ _ Shared02.fact911 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact20 : ¬(FirstCountableTopology (sp35)) :=
  propLogic18 _ _ _ Shared02.fact916 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact21 : ¬(SecondCountableTopology (sp35)) :=
  propLogic18 _ _ _ Shared02.fact923 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact22 : ¬(BaireSpace (sp35)) :=
  propLogic18 _ _ _ Shared02.fact896 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact23 : T0Space (sp35) :=
  propLogic24 _ _ _ Shared03.fact1075 Shared02.fact927 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp55)))
private theorem fact24 : TopologyByExample.TDSpace (sp44) :=
  propLogic24 _ _ _ Shared03.fact700 Shared02.fact925 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact25 : ¬(T1Space (sp44)) :=
  propLogic18 _ _ _ Shared02.fact928 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic18 _ _ _ Shared02.fact918 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact27 : ¬(T2Space (sp44)) :=
  propLogic18 _ _ _ Shared02.fact930 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact28 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic18 _ _ _ Shared02.fact912 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic18 _ _ _ Shared02.fact931 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic18 _ _ _ Shared02.fact924 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact31 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic14 _ _ _ Shared03.fact658 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic14 _ _ _ Shared03.fact696 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic14 _ _ _ Shared03.fact665 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic14 _ _ _ Shared03.fact674 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact35 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic24 _ _ _ Shared03.fact681 Shared02.fact907 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact36 : ¬(CompactSpace (sp44)) :=
  propLogic14 _ _ _ Shared03.fact678 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact37 : LocallyCompactSpace (sp44) :=
  propLogic24 _ _ _ Shared03.fact692 Shared02.fact919 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact38 : ¬(PrespectralSpace (sp44)) :=
  propLogic14 _ _ _ Shared03.fact679 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact39 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic24 _ _ _ Shared03.fact677 Shared02.fact900 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic14 _ _ _ Shared03.fact694 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic14 _ _ _ Shared03.fact705 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact42 : ¬(Finite (sp44)) :=
  propLogic14 _ _ _ Shared03.fact688 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact43 : ¬(Countable (sp44)) :=
  propLogic14 _ _ _ Shared03.fact684 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact44 : ¬(FirstCountableTopology (sp44)) :=
  propLogic18 _ _ _ Shared02.fact916 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact45 : ¬(SecondCountableTopology (sp44)) :=
  propLogic18 _ _ _ Shared02.fact923 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact46 : ¬(BaireSpace (sp44)) :=
  propLogic18 _ _ _ Shared02.fact896 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact47 : T0Space (sp44) :=
  propLogic24 _ _ _ Shared03.fact702 Shared02.fact927 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact48 : TopologyByExample.TDSpace (sp13) :=
  propLogic24 _ _ _ Shared03.fact333 Shared02.fact925 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact49 : ¬(T1Space (sp13)) :=
  propLogic14 _ _ _ Shared03.fact335 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic14 _ _ _ Shared03.fact315 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact51 : ¬(T2Space (sp13)) :=
  propLogic14 _ _ _ Shared03.fact337 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact52 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic18 _ _ _ Shared02.fact912 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic18 _ _ _ Shared02.fact931 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic18 _ _ _ Shared02.fact924 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact55 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic18 _ _ _ Shared02.fact887 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic18 _ _ _ Shared02.fact922 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic18 _ _ _ Shared02.fact894 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic18 _ _ _ Shared02.fact897 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact59 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic24 _ _ _ Shared03.fact300 Shared02.fact907 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact60 : CompactSpace (sp13) :=
  propLogic24 _ _ _ Shared03.fact291 Shared02.fact902 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact61 : LocallyCompactSpace (sp13) :=
  propLogic24 _ _ _ Shared03.fact316 Shared02.fact919 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact62 : PrespectralSpace (sp13) :=
  propLogic24 _ _ _ Shared03.fact295 Shared02.fact904 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact63 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic24 _ _ _ Shared03.fact288 Shared02.fact900 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic14 _ _ _ Shared03.fact304 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic14 _ _ _ Shared03.fact348 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact66 : ¬(Finite (sp13)) :=
  propLogic14 _ _ _ Shared03.fact305 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact67 : ¬(Countable (sp13)) :=
  propLogic14 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact68 : ¬(FirstCountableTopology (sp13)) :=
  propLogic18 _ _ _ Shared02.fact916 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact69 : ¬(SecondCountableTopology (sp13)) :=
  propLogic14 _ _ _ Shared03.fact322 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact70 : ¬(BaireSpace (sp13)) :=
  propLogic18 _ _ _ Shared02.fact896 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact71 : T0Space (sp13) :=
  propLogic24 _ _ _ Shared03.fact334 Shared02.fact927 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact72 : TopologyByExample.TDSpace (sp63) :=
  propLogic3 _ _ _ Shared03.fact571 Shared03.fact266 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact73 : TopologyByExample.TDSpace (sp39) :=
  propLogic25 _ _ fact72 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition74 : Nonempty (CofiniteTopology ℕ) := by
  have h152 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h152
  have h151 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h152
    exact (inferInstance))
  exact h151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition75 : Nonempty (CofiniteTopology ℝ) := by
  have h155 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h156 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h155
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h156
  have h157 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h155
    let h_uncountable := h156
    exact (inferInstance))
  let : Infinite ℝ := h157
  have h154 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h155
    let h_uncountable := h156
    let h_infinite := h157
    exact (inferInstance))
  exact h154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition76 : Nonempty (sp63) := by
  have h153 : Nonempty (CofiniteTopology ℕ) := condition74
  let : Nonempty (CofiniteTopology ℕ) := h153
  have h158 : Nonempty (CofiniteTopology ℝ) := condition75
  let : Nonempty (CofiniteTopology ℝ) := h158
  have h150 : Nonempty (sp63) := inferInstance
  exact h150
private theorem fact77 : ¬(T1Space (sp39)) :=
  have _h159 : Nonempty (sp63) := condition76
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact78 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h162 : Nonempty (sp63) := condition76
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact79 : ¬(T2Space (sp39)) :=
  have _h165 : Nonempty (sp63) := condition76
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact80 : TopologyByExample.DSpace (sp63) :=
  propLogic3 _ _ _ Shared03.fact544 Shared03.fact248 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact81 : TopologyByExample.DSpace (sp39) :=
  propLogic25 _ _ fact80 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact82 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  have _h173 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h174 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic29 _ _ _ _ _ Shared03.fact567 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact83 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic19 _ _ fact82 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact84 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  have _h179 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h180 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic16 _ _ _ Shared03.fact568 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact85 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic19 _ _ fact84 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact86 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h185 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h186 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic16 _ _ _ Shared03.fact849 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact87 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic19 _ _ fact86 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h191 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h192 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic29 _ _ _ _ _ Shared03.fact876 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact89 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic19 _ _ fact88 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact90 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h197 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h198 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic16 _ _ _ Shared03.fact852 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact91 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic19 _ _ fact90 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact92 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h203 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h204 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic16 _ _ _ Shared03.fact851 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact93 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic19 _ _ fact92 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact94 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic3 _ _ _ Shared03.fact864 Shared03.fact259 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact95 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic25 _ _ fact94 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact96 : CompactSpace (sp39) :=
  propLogic20 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact97 : LocallyCompactSpace (sp63) :=
  propLogic3 _ _ _ Shared03.fact863 Shared03.fact258 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact98 : LocallyCompactSpace (sp39) :=
  propLogic25 _ _ fact97 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact99 : PrespectralSpace (sp63) :=
  propLogic3 _ _ _ Shared03.fact861 Shared03.fact257 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact100 : PrespectralSpace (sp39) :=
  propLogic25 _ _ fact99 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact101 : TopologicalSpace.NoetherianSpace (sp63) :=
  propLogic3 _ _ _ Shared03.fact856 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact102 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp63)))
private theorem fact103 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic25 _ _ fact102 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact104 : TopologicalSpace.NoetherianSpace (sp39) :=
  propLogic25 _ _ fact101 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact105 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h230 : Nonempty (sp63) := condition76
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact106 : ¬(Finite (sp63)) :=
  have _h234 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h235 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic16 _ _ _ Shared03.fact870 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact107 : ¬(Finite (sp39)) :=
  propLogic19 _ _ fact106 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact108 : ¬(Countable (sp63)) :=
  have _h240 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h241 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic26 _ _ _ Shared03.fact262 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact109 : ¬(Countable (sp39)) :=
  propLogic19 _ _ fact108 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact110 : ¬(FirstCountableTopology (sp63)) :=
  have _h246 : Nonempty (CofiniteTopology ℕ) := condition74
  propLogic27 _ _ Shared03.fact245 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact111 : ¬(FirstCountableTopology (sp39)) :=
  propLogic19 _ _ fact110 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact112 : ¬(SecondCountableTopology (sp63)) :=
  have _h251 : Nonempty (CofiniteTopology ℕ) := condition74
  propLogic27 _ _ Shared03.fact263 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact113 : ¬(SecondCountableTopology (sp39)) :=
  propLogic19 _ _ fact112 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact114 : ¬(BaireSpace (sp63)) :=
  have _h256 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h257 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic52 _ _ _ _ _ _ _ Shared03.fact533 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact115 : ¬(BaireSpace (sp39)) :=
  propLogic19 _ _ fact114 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact116 : T0Space (sp63) :=
  propLogic3 _ _ _ Shared03.fact575 Shared03.fact268 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact117 : T0Space (sp39) :=
  propLogic25 _ _ fact116 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact118 : T1Space (sp63) :=
  propLogic3 _ _ _ Shared03.fact530 Shared03.fact247 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact119 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h267 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h268 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic53 _ _ _ Shared03.fact873 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact120 : ¬(T2Space (sp63)) :=
  have _h271 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h272 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic16 _ _ _ Shared03.fact884 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact121 : CompactSpace (sp63) :=
  propLogic3 _ _ _ Shared03.fact859 Shared03.fact256 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact122 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h277 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h278 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic16 _ _ _ Shared03.fact888 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact123 : TopologyByExample.TDSpace (sp33) :=
  propLogic24 _ _ _ Shared03.fact1013 Shared01.fact766 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact124 : T1Space (sp33) :=
  propLogic24 _ _ _ Shared00.fact199 Shared01.fact769 («conditional_rule.sum-t1» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact125 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic18 _ _ _ Shared01.fact757 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact126 : ¬(T2Space (sp33)) :=
  propLogic18 _ _ _ Shared01.fact772 («conditional_rule.sum-t2» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact127 : TopologyByExample.DSpace (sp33) :=
  propLogic24 _ _ _ Shared00.fact200 Shared01.fact753 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact128 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic18 _ _ _ Shared01.fact773 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact129 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic18 _ _ _ Shared01.fact763 («conditional_rule.sum-sober» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact130 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic18 _ _ _ Shared01.fact733 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact131 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic18 _ _ _ Shared01.fact761 («conditional_rule.sum-scott» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact132 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic18 _ _ _ Shared01.fact734 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact133 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic18 _ _ _ Shared01.fact736 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact134 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic24 _ _ _ Shared03.fact993 Shared01.fact745 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact135 : ¬(CompactSpace (sp33)) :=
  propLogic14 _ _ _ Shared03.fact982 («conditional_rule.sum-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact136 : LocallyCompactSpace (sp33) :=
  propLogic24 _ _ _ Shared03.fact987 Shared01.fact758 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact137 : PrespectralSpace (sp33) :=
  propLogic24 _ _ _ Shared03.fact988 Shared01.fact742 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact138 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic18 _ _ _ Shared01.fact738 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic14 _ _ _ Shared00.fact203 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic18 _ _ _ Shared01.fact776 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact141 : ¬(Finite (sp33)) :=
  propLogic14 _ _ _ Shared03.fact981 («conditional_rule.sum-finite» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact142 : Countable (sp33) :=
  propLogic24 _ _ _ Shared02.fact1234 Shared01.fact749 («conditional_rule.sum-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact143 : ¬(FirstCountableTopology (sp33)) :=
  propLogic18 _ _ _ Shared01.fact755 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact144 : ¬(SecondCountableTopology (sp33)) :=
  propLogic18 _ _ _ Shared01.fact762 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact145 : ¬(BaireSpace (sp33)) :=
  propLogic18 _ _ _ Shared01.fact735 («conditional_rule.sum-baire» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact146 : T0Space (sp33) :=
  propLogic24 _ _ _ Shared03.fact1011 Shared01.fact768 («conditional_rule.sum-t0» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact147 : TopologyByExample.TDSpace (sp58) :=
  propLogic23 _ _ _ Shared03.fact1013 Shared03.fact21 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : T1Space (sp58) :=
  propLogic23 _ _ _ Shared00.fact199 Shared03.fact12 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(T2Space (sp58)) :=
  propLogic17 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : TopologyByExample.DSpace (sp58) :=
  propLogic23 _ _ _ Shared00.fact200 Shared03.fact13 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic17 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact155 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact157 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic23 _ _ _ Shared03.fact993 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : ¬(CompactSpace (sp58)) :=
  propLogic22 _ _ _ Shared03.fact982 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact160 : LocallyCompactSpace (sp58) :=
  propLogic23 _ _ _ Shared03.fact987 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact161 : PrespectralSpace (sp58) :=
  propLogic23 _ _ _ Shared03.fact988 Shared03.fact8 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact162 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic23 _ _ _ Shared00.fact189 Shared03.fact6 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact163 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic22 _ _ _ Shared00.fact203 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact164 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact165 : ¬(Finite (sp58)) :=
  propLogic17 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact166 : Countable (sp58) :=
  propLogic23 _ _ _ Shared02.fact1234 Shared03.fact11 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact167 : ¬(FirstCountableTopology (sp58)) :=
  propLogic17 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact168 : ¬(SecondCountableTopology (sp58)) :=
  propLogic17 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact169 : ¬(BaireSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact170 : T0Space (sp58) :=
  propLogic23 _ _ _ Shared03.fact1011 Shared03.fact22 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact171 : T1Space (OnePoint (ℕ)) :=
  propLogic46 _ _ Shared00.fact199 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact172 : TopologyByExample.TDSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint (ℕ))))
private theorem fact173 : TopologyByExample.TDSpace (sp49) :=
  propLogic23 _ _ _ Shared03.fact21 fact172 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact174 : T1Space (sp49) :=
  propLogic23 _ _ _ Shared03.fact12 fact171 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact175 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact176 : ¬(T2Space (sp49)) :=
  propLogic22 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact177 : TopologyByExample.DSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint (ℕ))))
private theorem fact178 : TopologyByExample.DSpace (sp49) :=
  propLogic23 _ _ _ Shared03.fact13 fact177 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact179 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact180 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact181 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic22 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact182 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact183 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact184 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact185 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic45 _ _ _ _ Shared02.fact1223 Shared03.fact993 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
private theorem fact186 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic23 _ _ _ Shared03.fact10 fact185 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact187 : CompactSpace (OnePoint (ℕ)) :=
  propLogic20 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact188 : CompactSpace (sp49) :=
  propLogic23 _ _ _ Shared03.fact7 fact187 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact189 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic87 _ _ _ _ _ _ _ _ _ _ Shared03.fact976 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact190 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic31 _ _ _ fact189 fact185 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact191 : LocallyCompactSpace (sp49) :=
  propLogic23 _ _ _ Shared03.fact9 fact190 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact192 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ Shared03.fact965 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem fact193 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic50 _ _ _ Shared03.fact984 fact192 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact194 : PrespectralSpace (OnePoint (ℕ)) :=
  propLogic32 _ _ _ fact193 fact190 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact195 : PrespectralSpace (sp49) :=
  propLogic23 _ _ _ Shared03.fact8 fact194 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact196 : TopologyByExample.CoherentSpace (OnePoint (ℕ)) :=
  propLogic84 _ _ _ _ _ _ _ _ _ _ Shared03.fact976 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact197 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic23 _ _ _ Shared03.fact6 fact196 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact198 : ¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ))) :=
  propLogic27 _ _ Shared00.fact203 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℕ)))
private theorem fact199 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic17 _ _ _ fact198 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact200 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact201 : ¬(Finite (sp49)) :=
  propLogic22 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact202 : Countable (OnePoint (ℕ)) :=
  propLogic46 _ _ Shared02.fact1234 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact203 : Countable (sp49) :=
  propLogic23 _ _ _ Shared03.fact11 fact202 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact204 : ¬(FirstCountableTopology (sp49)) :=
  propLogic22 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact205 : ¬(SecondCountableTopology (sp49)) :=
  propLogic22 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact206 : ¬(BaireSpace (sp49)) :=
  propLogic22 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact207 : T0Space (OnePoint (ℕ)) :=
  propLogic46 _ _ Shared03.fact1011 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact208 : T0Space (sp49) :=
  propLogic23 _ _ _ Shared03.fact22 fact207 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact209 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic17 _ _ _ Shared03.fact880 («conditional_rule.sum-t-d» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact210 : ¬(T1Space (sp16)) :=
  propLogic17 _ _ _ Shared03.fact883 («conditional_rule.sum-t1» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic17 _ _ _ Shared03.fact874 («conditional_rule.sum-kc-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact212 : ¬(T2Space (sp16)) :=
  propLogic17 _ _ _ Shared03.fact885 («conditional_rule.sum-t2» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact213 : TopologyByExample.DSpace (sp57) :=
  propLogic3 _ _ _ Shared03.fact1058 Shared03.fact1303 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact214 : TopologyByExample.DSpace (sp16) :=
  propLogic23 _ _ _ fact213 Shared03.fact867 («conditional_rule.sum-d-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact215 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic17 _ _ _ Shared03.fact886 («conditional_rule.sum-well-filtered» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact216 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic17 _ _ _ Shared03.fact879 («conditional_rule.sum-sober» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact217 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic17 _ _ _ Shared03.fact850 («conditional_rule.sum-alexandrov» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact218 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic17 _ _ _ Shared03.fact877 («conditional_rule.sum-scott» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact219 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic17 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact220 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic17 _ _ _ Shared03.fact855 («conditional_rule.sum-c-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact221 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic3 _ _ _ Shared03.fact1051 Shared02.fact971 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact222 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic23 _ _ _ fact221 Shared03.fact865 («conditional_rule.sum-core-compact» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition223 : Nonempty TopologyByExample.Telophase := by
  have h482 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition224 : Nonempty (WithDiscreteTopology ℝ) := by
  have h485 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h485
  have h486 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h485
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h486
  have h484 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h485
    let h_infinite := h486
    exact (inferInstance))
  exact h484
private theorem fact225 : ¬(CompactSpace (sp57)) :=
  have _h483 : Nonempty TopologyByExample.Telophase := condition223
  have _h487 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic26 _ _ _ Shared02.fact964 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact226 : ¬(CompactSpace (sp16)) :=
  propLogic22 _ _ _ fact225 («conditional_rule.sum-compact» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : LocallyCompactSpace (sp57) :=
  propLogic3 _ _ _ Shared03.fact1050 Shared02.fact959 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact228 : LocallyCompactSpace (sp16) :=
  propLogic23 _ _ _ fact227 Shared03.fact875 («conditional_rule.sum-locally-compact» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact229 : ¬(PrespectralSpace (sp57)) :=
  have _h496 : Nonempty TopologyByExample.Telophase := condition223
  have _h497 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic16 _ _ _ Shared03.fact1035 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact230 : ¬(PrespectralSpace (sp16)) :=
  propLogic22 _ _ _ fact229 («conditional_rule.sum-compact-open-basis» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact231 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  have _h502 : Nonempty TopologyByExample.Telophase := condition223
  have _h503 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic56 _ _ _ _ _ Shared03.fact1045 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact232 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic22 _ _ _ fact231 («conditional_rule.sum-coherent» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact233 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have _h508 : Nonempty TopologyByExample.Telophase := condition223
  have _h509 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic26 _ _ _ Shared02.fact978 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact234 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic22 _ _ _ fact233 («conditional_rule.sum-noetherian» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact235 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic17 _ _ _ Shared03.fact889 («conditional_rule.sum-zero-dimensional» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact236 : ¬(Finite (sp16)) :=
  propLogic17 _ _ _ Shared03.fact871 («conditional_rule.sum-finite» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact237 : ¬(Countable (sp57)) :=
  have _h518 : Nonempty TopologyByExample.Telophase := condition223
  have _h519 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic26 _ _ _ Shared03.fact1309 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact238 : ¬(Countable (sp16)) :=
  propLogic22 _ _ _ fact237 («conditional_rule.sum-countable» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact239 : FirstCountableTopology (sp57) :=
  propLogic3 _ _ _ Shared03.fact1062 Shared03.fact1291 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact240 : FirstCountableTopology (sp16) :=
  propLogic23 _ _ _ fact239 Shared03.fact872 («conditional_rule.sum-first-countable» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact241 : ¬(SecondCountableTopology (sp57)) :=
  have _h528 : Nonempty TopologyByExample.Telophase := condition223
  propLogic27 _ _ Shared03.fact1310 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact242 : ¬(SecondCountableTopology (sp16)) :=
  propLogic22 _ _ _ fact241 («conditional_rule.sum-second-countable» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact243 : ¬(BaireSpace (sp16)) :=
  propLogic17 _ _ _ Shared03.fact854 («conditional_rule.sum-baire» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact244 : T0Space (sp57) :=
  propLogic3 _ _ _ Shared03.fact1075 Shared03.fact1315 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact245 : T0Space (sp16) :=
  propLogic23 _ _ _ fact244 Shared03.fact881 («conditional_rule.sum-t0» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact246 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic14 _ _ _ Shared02.fact1108 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact247 : ¬(T1Space (sp30)) :=
  propLogic18 _ _ _ Shared02.fact988 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact248 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic18 _ _ _ Shared02.fact976 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact249 : ¬(T2Space (sp30)) :=
  propLogic18 _ _ _ Shared02.fact990 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact250 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact589 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact251 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact616 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact252 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact617 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact253 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic14 _ _ _ Shared02.fact1097 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact254 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic24 _ _ _ Shared03.fact601 Shared03.fact1305 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact255 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic14 _ _ _ Shared02.fact1099 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact256 : TopologyByExample.CSpace (sp30) :=
  propLogic24 _ _ _ Shared02.fact1101 Shared03.fact1300 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact257 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic24 _ _ _ Shared02.fact1104 Shared02.fact972 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact258 : ¬(CompactSpace (sp30)) :=
  propLogic18 _ _ _ Shared02.fact965 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact259 : LocallyCompactSpace (sp30) :=
  propLogic24 _ _ _ Shared02.fact1103 Shared02.fact977 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact260 : ¬(PrespectralSpace (sp30)) :=
  propLogic14 _ _ _ Shared02.fact1098 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact261 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic18 _ _ _ Shared03.fact1285 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact262 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic18 _ _ _ Shared02.fact979 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic18 _ _ _ Shared02.fact996 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact264 : ¬(Finite (sp30)) :=
  propLogic18 _ _ _ Shared02.fact974 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact265 : ¬(Countable (sp30)) :=
  propLogic18 _ _ _ Shared02.fact973 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact266 : FirstCountableTopology (sp30) :=
  propLogic24 _ _ _ Shared03.fact593 Shared03.fact1292 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact267 : ¬(SecondCountableTopology (sp30)) :=
  propLogic18 _ _ _ Shared03.fact1311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact268 : ¬(BaireSpace (sp30)) :=
  propLogic14 _ _ _ Shared02.fact1100 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact269 : T0Space (sp30) :=
  propLogic24 _ _ _ Shared03.fact615 Shared03.fact1316 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp53)))
private theorem fact270 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic19 _ _ fact246 («conditional_rule.open-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition271 : Nonempty TopologyByExample.RealScottSpace := by
  have h589 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition272 : Nonempty (sp30) := by
  have h590 : Nonempty TopologyByExample.RealScottSpace := condition271
  let : Nonempty TopologyByExample.RealScottSpace := h590
  have h588 : Nonempty (sp30) := inferInstance
  exact h588
private theorem fact273 : ¬(T1Space (sp11)) :=
  have _h591 : Nonempty (sp30) := condition272
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact274 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h594 : Nonempty (sp30) := condition272
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact275 : ¬(T2Space (sp11)) :=
  have _h597 : Nonempty (sp30) := condition272
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact276 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic19 _ _ fact250 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact277 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic19 _ _ fact251 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact278 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic19 _ _ fact252 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact279 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic19 _ _ fact253 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact280 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic25 _ _ fact254 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact281 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic19 _ _ fact255 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact282 : TopologyByExample.CSpace (sp11) :=
  propLogic25 _ _ fact256 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact283 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic25 _ _ fact257 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact284 : CompactSpace (sp11) :=
  propLogic20 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact285 : LocallyCompactSpace (sp11) :=
  propLogic25 _ _ fact259 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact286 : ¬(PrespectralSpace (sp11)) :=
  propLogic19 _ _ fact260 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact287 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic19 _ _ fact261 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact288 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic19 _ _ fact262 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact289 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h626 : Nonempty (sp30) := condition272
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact290 : ¬(Finite (sp11)) :=
  propLogic19 _ _ fact264 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact291 : ¬(Countable (sp11)) :=
  propLogic19 _ _ fact265 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact292 : FirstCountableTopology (sp11) :=
  propLogic25 _ _ fact266 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact293 : ¬(SecondCountableTopology (sp11)) :=
  propLogic19 _ _ fact267 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact294 : ¬(BaireSpace (sp11)) :=
  propLogic19 _ _ fact268 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact295 : T0Space (sp11) :=
  propLogic25 _ _ fact269 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact296 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic14 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact297 : ¬(T1Space (sp1)) :=
  propLogic14 _ _ _ Shared03.fact882 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact298 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic14 _ _ _ Shared03.fact1064 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact299 : ¬(T2Space (sp1)) :=
  propLogic14 _ _ _ Shared03.fact1078 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact300 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic17 _ _ _ Shared03.fact832 («conditional_rule.sum-d-space» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact301 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic18 _ _ _ fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact302 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic17 _ _ _ Shared03.fact844 («conditional_rule.sum-well-filtered» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact303 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic18 _ _ _ fact302 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact304 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic17 _ _ _ Shared03.fact839 («conditional_rule.sum-sober» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact305 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic18 _ _ _ fact304 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact306 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic14 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact307 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic17 _ _ _ Shared03.fact837 («conditional_rule.sum-scott» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact308 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic18 _ _ _ fact307 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact309 : TopologyByExample.BSpace (sp6) :=
  propLogic23 _ _ _ Shared02.fact955 Shared03.fact822 («conditional_rule.sum-b-space» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact310 : TopologyByExample.BSpace (sp1) :=
  propLogic24 _ _ _ Shared03.fact143 fact309 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact311 : TopologyByExample.CSpace (sp6) :=
  propLogic23 _ _ _ Shared03.fact1300 Shared03.fact825 («conditional_rule.sum-c-space» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact312 : TopologyByExample.CSpace (sp1) :=
  propLogic24 _ _ _ Shared03.fact144 fact311 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact313 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic23 _ _ _ Shared02.fact972 Shared03.fact830 («conditional_rule.sum-core-compact» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact314 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic24 _ _ _ Shared03.fact146 fact313 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact315 : ¬(CompactSpace (sp6)) :=
  propLogic22 _ _ _ Shared02.fact965 («conditional_rule.sum-compact» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact316 : ¬(CompactSpace (sp1)) :=
  propLogic18 _ _ _ fact315 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact317 : LocallyCompactSpace (sp6) :=
  propLogic23 _ _ _ Shared02.fact977 Shared03.fact836 («conditional_rule.sum-locally-compact» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : LocallyCompactSpace (sp1) :=
  propLogic24 _ _ _ Shared03.fact145 fact317 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact319 : PrespectralSpace (sp6) :=
  propLogic23 _ _ _ Shared02.fact968 Shared03.fact829 («conditional_rule.sum-compact-open-basis» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact320 : PrespectralSpace (sp1) :=
  propLogic24 _ _ _ Shared03.fact741 fact319 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact321 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic22 _ _ _ Shared03.fact1285 («conditional_rule.sum-coherent» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact322 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic18 _ _ _ fact321 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact323 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic22 _ _ _ Shared02.fact979 («conditional_rule.sum-noetherian» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact324 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic18 _ _ _ fact323 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact325 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic14 _ _ _ Shared03.fact1083 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact326 : ¬(Finite (sp1)) :=
  propLogic14 _ _ _ Shared03.fact169 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact327 : ¬(Countable (sp6)) :=
  propLogic17 _ _ _ Shared03.fact831 («conditional_rule.sum-countable» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact328 : ¬(Countable (sp1)) :=
  propLogic18 _ _ _ fact327 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact329 : FirstCountableTopology (sp6) :=
  propLogic23 _ _ _ Shared03.fact1292 Shared03.fact834 («conditional_rule.sum-first-countable» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact330 : FirstCountableTopology (sp1) :=
  propLogic24 _ _ _ Shared03.fact747 fact329 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact331 : ¬(SecondCountableTopology (sp6)) :=
  propLogic17 _ _ _ Shared03.fact838 («conditional_rule.sum-second-countable» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact332 : ¬(SecondCountableTopology (sp1)) :=
  propLogic18 _ _ _ fact331 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact333 : ¬(BaireSpace (sp6)) :=
  propLogic17 _ _ _ Shared03.fact824 («conditional_rule.sum-baire» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact334 : ¬(BaireSpace (sp1)) :=
  propLogic18 _ _ _ fact333 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact335 : T0Space (sp6) :=
  propLogic23 _ _ _ Shared03.fact1316 Shared03.fact841 («conditional_rule.sum-t0» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact336 : T0Space (sp1) :=
  propLogic24 _ _ _ Shared03.fact112 fact335 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp6)))
private theorem fact337 : TopologyByExample.TDSpace (sp53) :=
  propLogic3 _ _ _ Shared03.fact720 Shared01.fact232 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact338 : TopologyByExample.TDSpace (sp6) :=
  propLogic23 _ _ _ fact337 Shared03.fact840 («conditional_rule.sum-t-d» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact339 : ¬(T1Space (sp6)) :=
  propLogic17 _ _ _ Shared03.fact842 («conditional_rule.sum-t1» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact340 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic17 _ _ _ Shared03.fact835 («conditional_rule.sum-kc-space» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact341 : ¬(T2Space (sp6)) :=
  propLogic17 _ _ _ Shared03.fact843 («conditional_rule.sum-t2» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact342 : AlexandrovDiscrete (sp53) :=
  propLogic3 _ _ _ Shared03.fact594 Shared03.fact1297 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact343 : AlexandrovDiscrete (sp6) :=
  propLogic23 _ _ _ fact342 Shared03.fact821 («conditional_rule.sum-alexandrov» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact344 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic17 _ _ _ Shared03.fact845 («conditional_rule.sum-zero-dimensional» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact345 : ¬(Finite (sp6)) :=
  propLogic17 _ _ _ Shared03.fact833 («conditional_rule.sum-finite» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact346 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic22 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact347 : ¬(T1Space (sp9)) :=
  propLogic22 _ _ _ Shared03.fact882 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact348 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic22 _ _ _ Shared03.fact1064 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact349 : ¬(T2Space (sp9)) :=
  propLogic22 _ _ _ Shared03.fact1078 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact350 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic22 _ _ _ Shared03.fact164 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact351 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic17 _ _ _ fact350 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact352 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic22 _ _ _ Shared03.fact460 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact353 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic17 _ _ _ fact352 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact354 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic22 _ _ _ Shared03.fact461 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact355 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic17 _ _ _ fact354 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact356 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic22 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact357 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic23 _ _ _ Shared03.fact458 Shared03.fact1305 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact358 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic23 _ _ _ Shared01.fact255 fact357 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact359 : TopologyByExample.BSpace (sp31) :=
  propLogic23 _ _ _ Shared03.fact449 Shared02.fact955 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact360 : TopologyByExample.BSpace (sp9) :=
  propLogic23 _ _ _ Shared03.fact143 fact359 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact361 : TopologyByExample.CSpace (sp31) :=
  propLogic23 _ _ _ Shared03.fact451 Shared03.fact1300 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact362 : TopologyByExample.CSpace (sp9) :=
  propLogic23 _ _ _ Shared03.fact144 fact361 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact363 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic23 _ _ _ Shared03.fact152 Shared02.fact972 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact364 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic23 _ _ _ Shared03.fact146 fact363 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact365 : ¬(CompactSpace (sp31)) :=
  propLogic17 _ _ _ Shared02.fact965 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact366 : ¬(CompactSpace (sp9)) :=
  propLogic17 _ _ _ fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact367 : LocallyCompactSpace (sp31) :=
  propLogic23 _ _ _ Shared03.fact151 Shared02.fact977 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact368 : LocallyCompactSpace (sp9) :=
  propLogic23 _ _ _ Shared03.fact145 fact367 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact369 : PrespectralSpace (sp31) :=
  propLogic23 _ _ _ Shared03.fact454 Shared02.fact968 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact370 : PrespectralSpace (sp9) :=
  propLogic23 _ _ _ Shared03.fact741 fact369 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact371 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic17 _ _ _ Shared03.fact1285 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact372 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic17 _ _ _ fact371 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact373 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic17 _ _ _ Shared02.fact979 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact374 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic17 _ _ _ fact373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact375 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic22 _ _ _ Shared03.fact1083 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact376 : ¬(Finite (sp9)) :=
  propLogic22 _ _ _ Shared03.fact169 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact377 : ¬(Countable (sp31)) :=
  propLogic17 _ _ _ Shared02.fact973 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact378 : ¬(Countable (sp9)) :=
  propLogic17 _ _ _ fact377 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact379 : FirstCountableTopology (sp31) :=
  propLogic23 _ _ _ Shared03.fact456 Shared03.fact1292 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact380 : FirstCountableTopology (sp9) :=
  propLogic23 _ _ _ Shared03.fact747 fact379 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact381 : ¬(SecondCountableTopology (sp31)) :=
  propLogic17 _ _ _ Shared03.fact1311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact382 : ¬(SecondCountableTopology (sp9)) :=
  propLogic17 _ _ _ fact381 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact383 : ¬(BaireSpace (sp31)) :=
  propLogic22 _ _ _ Shared03.fact450 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact384 : ¬(BaireSpace (sp9)) :=
  propLogic17 _ _ _ fact383 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact385 : T0Space (sp31) :=
  propLogic23 _ _ _ Shared03.fact203 Shared03.fact1316 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact386 : T0Space (sp9) :=
  propLogic23 _ _ _ Shared03.fact112 fact385 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp31)))
private theorem fact387 : TopologyByExample.TDSpace (sp31) :=
  propLogic23 _ _ _ Shared03.fact462 fact337 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact388 : ¬(T1Space (sp31)) :=
  propLogic22 _ _ _ Shared03.fact463 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact389 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic22 _ _ _ Shared03.fact457 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact390 : ¬(T2Space (sp31)) :=
  propLogic22 _ _ _ Shared03.fact464 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact391 : AlexandrovDiscrete (sp31) :=
  propLogic23 _ _ _ Shared03.fact150 fact342 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact392 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic22 _ _ _ Shared03.fact466 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact393 : ¬(Finite (sp31)) :=
  propLogic22 _ _ _ Shared03.fact455 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp53)))
private theorem fact394 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic18 _ _ _ Shared01.fact1099 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact395 : ¬(T1Space (sp22)) :=
  propLogic18 _ _ _ Shared01.fact1101 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact396 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic18 _ _ _ Shared01.fact1094 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact397 : ¬(T2Space (sp22)) :=
  propLogic18 _ _ _ Shared01.fact1102 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact398 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic18 _ _ _ Shared01.fact1092 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact399 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic18 _ _ _ Shared01.fact1103 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact400 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic18 _ _ _ Shared01.fact1098 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact401 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic18 _ _ _ Shared01.fact1082 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact402 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic24 _ _ _ Shared02.fact1285 Shared01.fact1096 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact403 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic18 _ _ _ Shared01.fact1083 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact404 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic18 _ _ _ Shared01.fact1085 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact405 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic24 _ _ _ Shared02.fact971 Shared01.fact1091 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact406 : ¬(CompactSpace (sp22)) :=
  propLogic14 _ _ _ Shared02.fact964 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact407 : LocallyCompactSpace (sp22) :=
  propLogic24 _ _ _ Shared02.fact959 Shared01.fact1095 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact408 : PrespectralSpace (sp22) :=
  propLogic24 _ _ _ Shared02.fact967 Shared01.fact1090 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact409 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic24 _ _ _ Shared02.fact1275 Shared01.fact1087 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact410 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic14 _ _ _ Shared02.fact978 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact411 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic18 _ _ _ Shared01.fact1104 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact412 : ¬(Finite (sp22)) :=
  propLogic14 _ _ _ Shared02.fact963 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact413 : ¬(Countable (sp22)) :=
  propLogic14 _ _ _ Shared03.fact1309 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact414 : FirstCountableTopology (sp22) :=
  propLogic24 _ _ _ Shared03.fact1291 Shared01.fact1093 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact415 : ¬(SecondCountableTopology (sp22)) :=
  propLogic14 _ _ _ Shared03.fact1310 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact416 : ¬(BaireSpace (sp22)) :=
  propLogic18 _ _ _ Shared01.fact1084 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact417 : T0Space (sp22) :=
  propLogic24 _ _ _ Shared03.fact1315 Shared01.fact1100 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact418 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic22 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact419 : ¬(T1Space (sp5)) :=
  propLogic22 _ _ _ Shared03.fact882 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact420 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic22 _ _ _ Shared03.fact1064 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact421 : ¬(T2Space (sp5)) :=
  propLogic22 _ _ _ Shared03.fact1078 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact422 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic18 _ _ _ Shared03.fact832 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact423 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic17 _ _ _ fact422 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact424 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic18 _ _ _ Shared03.fact844 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact425 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic17 _ _ _ fact424 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact426 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic18 _ _ _ Shared03.fact839 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact427 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic17 _ _ _ fact426 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact428 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic22 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact429 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic18 _ _ _ Shared03.fact837 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact430 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic17 _ _ _ fact429 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact431 : TopologyByExample.BSpace (sp18) :=
  propLogic24 _ _ _ Shared03.fact1298 Shared03.fact822 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact432 : TopologyByExample.BSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact143 fact431 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact433 : TopologyByExample.CSpace (sp18) :=
  propLogic24 _ _ _ Shared03.fact1299 Shared03.fact825 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact434 : TopologyByExample.CSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact144 fact433 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact435 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic24 _ _ _ Shared02.fact971 Shared03.fact830 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact436 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact146 fact435 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact437 : ¬(CompactSpace (sp18)) :=
  propLogic14 _ _ _ Shared02.fact964 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact438 : ¬(CompactSpace (sp5)) :=
  propLogic17 _ _ _ fact437 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact439 : LocallyCompactSpace (sp18) :=
  propLogic24 _ _ _ Shared02.fact959 Shared03.fact836 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact440 : LocallyCompactSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact145 fact439 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact441 : PrespectralSpace (sp18) :=
  propLogic24 _ _ _ Shared02.fact967 Shared03.fact829 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact442 : PrespectralSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact741 fact441 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact443 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic24 _ _ _ Shared02.fact1275 Shared03.fact827 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact444 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact129 fact443 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact445 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic14 _ _ _ Shared02.fact978 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic17 _ _ _ fact445 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact447 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic22 _ _ _ Shared03.fact1083 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact448 : ¬(Finite (sp5)) :=
  propLogic22 _ _ _ Shared03.fact169 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact449 : ¬(Countable (sp18)) :=
  propLogic14 _ _ _ Shared03.fact1309 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(Countable (sp5)) :=
  propLogic17 _ _ _ fact449 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact451 : FirstCountableTopology (sp18) :=
  propLogic24 _ _ _ Shared03.fact1291 Shared03.fact834 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : FirstCountableTopology (sp5) :=
  propLogic23 _ _ _ Shared03.fact747 fact451 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact453 : ¬(SecondCountableTopology (sp18)) :=
  propLogic14 _ _ _ Shared03.fact1310 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : ¬(SecondCountableTopology (sp5)) :=
  propLogic17 _ _ _ fact453 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact455 : ¬(BaireSpace (sp18)) :=
  propLogic18 _ _ _ Shared03.fact824 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : ¬(BaireSpace (sp5)) :=
  propLogic17 _ _ _ fact455 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact457 : T0Space (sp18) :=
  propLogic24 _ _ _ Shared03.fact1315 Shared03.fact841 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : T0Space (sp5) :=
  propLogic23 _ _ _ Shared03.fact112 fact457 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp18)))
private theorem fact459 : TopologyByExample.TDSpace (sp18) :=
  propLogic24 _ _ _ Shared01.fact232 Shared03.fact840 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : ¬(T1Space (sp18)) :=
  propLogic18 _ _ _ Shared03.fact842 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact461 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic18 _ _ _ Shared03.fact835 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact462 : ¬(T2Space (sp18)) :=
  propLogic18 _ _ _ Shared03.fact843 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact463 : AlexandrovDiscrete (sp18) :=
  propLogic24 _ _ _ Shared03.fact1297 Shared03.fact821 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact464 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic18 _ _ _ Shared03.fact845 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact465 : ¬(Finite (sp18)) :=
  propLogic14 _ _ _ Shared02.fact963 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact466 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact467 : ¬(T1Space (sp29)) :=
  propLogic22 _ _ _ Shared03.fact882 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact468 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact1064 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact469 : ¬(T2Space (sp29)) :=
  propLogic22 _ _ _ Shared03.fact1078 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact470 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic17 _ _ _ Shared03.fact164 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact471 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic17 _ _ _ fact470 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact472 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic17 _ _ _ Shared03.fact460 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact473 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic17 _ _ _ fact472 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact474 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic17 _ _ _ Shared03.fact461 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact475 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic17 _ _ _ fact474 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact476 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic22 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact477 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic23 _ _ _ Shared02.fact1285 Shared03.fact458 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact478 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic23 _ _ _ Shared01.fact255 fact477 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact479 : TopologyByExample.BSpace (sp54) :=
  propLogic23 _ _ _ Shared03.fact1298 Shared03.fact449 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact480 : TopologyByExample.BSpace (sp29) :=
  propLogic23 _ _ _ Shared03.fact143 fact479 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact481 : TopologyByExample.CSpace (sp54) :=
  propLogic23 _ _ _ Shared03.fact1299 Shared03.fact451 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact482 : TopologyByExample.CSpace (sp29) :=
  propLogic23 _ _ _ Shared03.fact144 fact481 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact483 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic23 _ _ _ Shared02.fact971 Shared03.fact152 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact484 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic23 _ _ _ Shared03.fact146 fact483 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact485 : ¬(CompactSpace (sp54)) :=
  propLogic22 _ _ _ Shared02.fact964 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact486 : ¬(CompactSpace (sp29)) :=
  propLogic17 _ _ _ fact485 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact487 : LocallyCompactSpace (sp54) :=
  propLogic23 _ _ _ Shared02.fact959 Shared03.fact151 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact488 : LocallyCompactSpace (sp29) :=
  propLogic23 _ _ _ Shared03.fact145 fact487 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact489 : PrespectralSpace (sp54) :=
  propLogic23 _ _ _ Shared02.fact967 Shared03.fact454 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact490 : PrespectralSpace (sp29) :=
  propLogic23 _ _ _ Shared03.fact741 fact489 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact491 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic23 _ _ _ Shared02.fact1275 Shared03.fact452 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact492 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic23 _ _ _ Shared03.fact129 fact491 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact493 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic22 _ _ _ Shared02.fact978 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact494 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic17 _ _ _ fact493 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact495 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact1083 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact496 : ¬(Finite (sp29)) :=
  propLogic22 _ _ _ Shared03.fact169 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact497 : ¬(Countable (sp54)) :=
  propLogic22 _ _ _ Shared03.fact1309 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact498 : ¬(Countable (sp29)) :=
  propLogic17 _ _ _ fact497 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact499 : FirstCountableTopology (sp54) :=
  propLogic23 _ _ _ Shared03.fact1291 Shared03.fact456 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : FirstCountableTopology (sp29) :=
  propLogic23 _ _ _ Shared03.fact747 fact499 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact501 : ¬(SecondCountableTopology (sp54)) :=
  propLogic22 _ _ _ Shared03.fact1310 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact502 : ¬(SecondCountableTopology (sp29)) :=
  propLogic17 _ _ _ fact501 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact503 : ¬(BaireSpace (sp54)) :=
  propLogic17 _ _ _ Shared03.fact450 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact504 : ¬(BaireSpace (sp29)) :=
  propLogic17 _ _ _ fact503 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact505 : T0Space (sp54) :=
  propLogic23 _ _ _ Shared03.fact1315 Shared03.fact203 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact506 : T0Space (sp29) :=
  propLogic23 _ _ _ Shared03.fact112 fact505 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp54)))
private theorem fact507 : TopologyByExample.TDSpace (sp54) :=
  propLogic23 _ _ _ Shared01.fact232 Shared03.fact462 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact508 : ¬(T1Space (sp54)) :=
  propLogic17 _ _ _ Shared03.fact463 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact509 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic17 _ _ _ Shared03.fact457 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : ¬(T2Space (sp54)) :=
  propLogic17 _ _ _ Shared03.fact464 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact511 : AlexandrovDiscrete (sp54) :=
  propLogic23 _ _ _ Shared03.fact1297 Shared03.fact150 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic17 _ _ _ Shared03.fact466 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact513 : ¬(Finite (sp54)) :=
  propLogic22 _ _ _ Shared02.fact963 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : TopologyByExample.TDSpace (sp61) :=
  propLogic32 _ _ _ Shared03.fact1013 Shared03.fact572 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact515 : TopologyByExample.TDSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact571 fact514 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact516 : T1Space (sp61) :=
  propLogic32 _ _ _ Shared00.fact199 Shared03.fact517 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact517 : T1Space (sp41) :=
  propLogic23 _ _ _ Shared03.fact530 fact516 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact518 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic22 _ _ _ Shared03.fact873 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact519 : ¬(T2Space (sp41)) :=
  propLogic22 _ _ _ Shared03.fact884 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact520 : TopologyByExample.DSpace (sp61) :=
  propLogic32 _ _ _ Shared00.fact200 Shared03.fact545 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact521 : TopologyByExample.DSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact544 fact520 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact522 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic22 _ _ _ Shared03.fact567 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact523 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic22 _ _ _ Shared03.fact568 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact524 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic22 _ _ _ Shared03.fact849 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact525 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic22 _ _ _ Shared03.fact876 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact526 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic22 _ _ _ Shared03.fact852 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact527 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic22 _ _ _ Shared03.fact851 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact528 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic32 _ _ _ Shared03.fact993 Shared03.fact743 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact529 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact864 fact528 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition530 : Nonempty ℕ := by
  have h1111 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1111
  have h1110 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1111
    exact (inferInstance))
  exact h1110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition531 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1113 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1113
private theorem fact532 : ¬(CompactSpace (sp61)) :=
  have _h1112 : Nonempty ℕ := condition530
  have _h1114 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition531
  propLogic22 _ _ _ Shared03.fact982 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact533 : ¬(CompactSpace (sp41)) :=
  propLogic17 _ _ _ fact532 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact534 : LocallyCompactSpace (sp61) :=
  propLogic32 _ _ _ Shared03.fact987 Shared03.fact728 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact535 : LocallyCompactSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact863 fact534 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact536 : PrespectralSpace (sp61) :=
  propLogic32 _ _ _ Shared03.fact988 Shared03.fact727 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact537 : PrespectralSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact861 fact536 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact538 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h1127 : Nonempty ℕ := condition530
  have _h1128 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition531
  propLogic64 _ _ _ _ _ Shared03.fact538 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact539 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic17 _ _ _ fact538 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact540 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1133 : Nonempty ℕ := condition530
  have _h1134 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition531
  propLogic17 _ _ _ Shared03.fact559 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact541 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic17 _ _ _ fact540 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact542 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic22 _ _ _ Shared03.fact888 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact543 : ¬(Finite (sp41)) :=
  propLogic22 _ _ _ Shared03.fact870 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact544 : ¬(Countable (sp61)) :=
  have _h1143 : Nonempty ℕ := condition530
  have _h1144 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition531
  propLogic17 _ _ _ Shared03.fact541 («conditional_rule.product-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact545 : ¬(Countable (sp41)) :=
  propLogic17 _ _ _ fact544 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact546 : FirstCountableTopology (sp61) :=
  propLogic32 _ _ _ Shared03.fact999 Shared03.fact554 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact547 : FirstCountableTopology (sp41) :=
  propLogic23 _ _ _ Shared03.fact552 fact546 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact548 : SecondCountableTopology (sp61) :=
  propLogic32 _ _ _ Shared03.fact998 Shared03.fact553 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact549 : SecondCountableTopology (sp41) :=
  propLogic23 _ _ _ Shared03.fact551 fact548 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact550 : ¬(BaireSpace (sp41)) :=
  propLogic22 _ _ _ Shared03.fact533 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact551 : T0Space (sp61) :=
  propLogic32 _ _ _ Shared03.fact1011 Shared03.fact576 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact552 : T0Space (sp41) :=
  propLogic23 _ _ _ Shared03.fact575 fact551 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact553 : TopologyByExample.TDSpace (sp64) :=
  propLogic23 _ _ _ Shared03.fact1013 Shared03.fact1106 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact554 : TopologyByExample.TDSpace (sp46) :=
  propLogic23 _ _ _ Shared03.fact571 fact553 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact555 : T1Space (sp64) :=
  propLogic23 _ _ _ Shared00.fact199 Shared03.fact1100 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact556 : T1Space (sp46) :=
  propLogic23 _ _ _ Shared03.fact530 fact555 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact557 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic22 _ _ _ Shared03.fact873 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact558 : ¬(T2Space (sp46)) :=
  propLogic22 _ _ _ Shared03.fact884 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact559 : TopologyByExample.DSpace (sp64) :=
  propLogic23 _ _ _ Shared00.fact200 Shared01.fact751 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact560 : TopologyByExample.DSpace (sp46) :=
  propLogic23 _ _ _ Shared03.fact544 fact559 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact561 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic22 _ _ _ Shared03.fact567 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact562 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic22 _ _ _ Shared03.fact568 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact563 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic22 _ _ _ Shared03.fact849 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact564 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic22 _ _ _ Shared03.fact876 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact565 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic22 _ _ _ Shared03.fact852 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact566 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic22 _ _ _ Shared03.fact851 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact567 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic23 _ _ _ Shared03.fact993 Shared03.fact1119 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact568 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic23 _ _ _ Shared03.fact864 fact567 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact569 : ¬(CompactSpace (sp64)) :=
  propLogic22 _ _ _ Shared03.fact982 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact570 : ¬(CompactSpace (sp46)) :=
  propLogic17 _ _ _ fact569 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact571 : LocallyCompactSpace (sp64) :=
  propLogic23 _ _ _ Shared03.fact987 Shared03.fact1118 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact572 : LocallyCompactSpace (sp46) :=
  propLogic23 _ _ _ Shared03.fact863 fact571 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact573 : PrespectralSpace (sp64) :=
  propLogic23 _ _ _ Shared03.fact988 Shared03.fact1116 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact574 : PrespectralSpace (sp46) :=
  propLogic23 _ _ _ Shared03.fact861 fact573 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact575 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  propLogic17 _ _ _ Shared03.fact1112 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact576 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic17 _ _ _ fact575 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact577 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic22 _ _ _ Shared00.fact203 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact578 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic17 _ _ _ fact577 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact579 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic22 _ _ _ Shared03.fact888 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact580 : ¬(Finite (sp46)) :=
  propLogic22 _ _ _ Shared03.fact870 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact581 : Countable (sp64) :=
  propLogic23 _ _ _ Shared02.fact1234 Shared03.fact1123 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact582 : Countable (sp46) :=
  propLogic23 _ _ _ Shared03.fact529 fact581 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact583 : FirstCountableTopology (sp64) :=
  propLogic23 _ _ _ Shared03.fact999 Shared03.fact1126 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact584 : FirstCountableTopology (sp46) :=
  propLogic23 _ _ _ Shared03.fact552 fact583 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact585 : SecondCountableTopology (sp64) :=
  propLogic23 _ _ _ Shared03.fact998 Shared03.fact1121 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact586 : SecondCountableTopology (sp46) :=
  propLogic23 _ _ _ Shared03.fact551 fact585 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact587 : ¬(BaireSpace (sp46)) :=
  propLogic22 _ _ _ Shared03.fact533 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact588 : T0Space (sp64) :=
  propLogic23 _ _ _ Shared03.fact1011 Shared03.fact1135 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact589 : T0Space (sp46) :=
  propLogic23 _ _ _ Shared03.fact575 fact588 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp64)))
private theorem fact590 : TopologyByExample.TDSpace (sp67) :=
  propLogic72 _ _ _ Shared03.fact571 Shared03.fact1013 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact591 : T1Space (sp67) :=
  propLogic72 _ _ _ Shared03.fact530 Shared00.fact199 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact592 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact873 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact593 : ¬(T2Space (sp67)) :=
  propLogic16 _ _ _ Shared03.fact884 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact594 : TopologyByExample.DSpace (sp67) :=
  propLogic72 _ _ _ Shared03.fact544 Shared00.fact200 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact595 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact567 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact596 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact568 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact597 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic16 _ _ _ Shared03.fact849 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact598 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact876 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact599 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact852 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact600 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact851 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact601 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic72 _ _ _ Shared03.fact864 Shared03.fact993 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact602 : ¬(CompactSpace (sp67)) :=
  propLogic26 _ _ _ Shared03.fact982 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact603 : LocallyCompactSpace (sp67) :=
  propLogic72 _ _ _ Shared03.fact863 Shared03.fact987 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact604 : PrespectralSpace (sp67) :=
  propLogic72 _ _ _ Shared03.fact861 Shared03.fact988 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact605 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic72 _ _ _ Shared02.fact342 Shared00.fact189 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact606 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic26 _ _ _ Shared00.fact203 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact607 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact888 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact608 : ¬(Finite (sp67)) :=
  propLogic16 _ _ _ Shared03.fact870 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact609 : Countable (sp67) :=
  propLogic72 _ _ _ Shared03.fact529 Shared02.fact1234 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact610 : FirstCountableTopology (sp67) :=
  propLogic72 _ _ _ Shared03.fact552 Shared03.fact999 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact611 : SecondCountableTopology (sp67) :=
  propLogic72 _ _ _ Shared03.fact551 Shared03.fact998 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact612 : ¬(BaireSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact533 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact613 : T0Space (sp67) :=
  propLogic72 _ _ _ Shared03.fact575 Shared03.fact1011 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact614 : TopologyByExample.TDSpace (sp65) :=
  propLogic72 _ _ _ Shared03.fact571 fact172 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact615 : T1Space (sp65) :=
  propLogic72 _ _ _ Shared03.fact530 fact171 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact616 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic16 _ _ _ Shared03.fact873 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact617 : ¬(T2Space (sp65)) :=
  propLogic16 _ _ _ Shared03.fact884 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact618 : TopologyByExample.DSpace (sp65) :=
  propLogic72 _ _ _ Shared03.fact544 fact177 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact619 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic16 _ _ _ Shared03.fact567 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact620 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic16 _ _ _ Shared03.fact568 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact621 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic16 _ _ _ Shared03.fact849 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact622 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic16 _ _ _ Shared03.fact876 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact623 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic16 _ _ _ Shared03.fact852 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact624 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic16 _ _ _ Shared03.fact851 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact625 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic72 _ _ _ Shared03.fact864 fact185 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact626 : CompactSpace (sp65) :=
  propLogic72 _ _ _ Shared03.fact859 fact187 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact627 : LocallyCompactSpace (sp65) :=
  propLogic72 _ _ _ Shared03.fact863 fact190 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact628 : PrespectralSpace (sp65) :=
  propLogic72 _ _ _ Shared03.fact861 fact194 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact629 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic72 _ _ _ Shared02.fact342 fact196 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact630 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic26 _ _ _ fact198 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact631 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic16 _ _ _ Shared03.fact888 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact632 : ¬(Finite (sp65)) :=
  propLogic16 _ _ _ Shared03.fact870 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact633 : Countable (sp65) :=
  propLogic72 _ _ _ Shared03.fact529 fact202 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact634 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1326 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h1325 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic104 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared02.fact1234 Shared03.fact965 h1326
    exact h1325
private theorem fact635 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic46 _ _ Shared00.fact198 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact636 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h1329 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h1324 : FirstCountableTopology (OnePoint (ℕ)) := propLogic31 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact634 fact635 h1329
    exact h1324
private theorem fact637 : FirstCountableTopology (sp65) :=
  propLogic72 _ _ _ Shared03.fact552 fact636 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact638 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic105 _ _ _ _ _ _ _ _ Shared03.fact965 Shared02.fact1234 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact639 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic2 _ _ fact638 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact640 : SecondCountableTopology (sp65) :=
  propLogic72 _ _ _ Shared03.fact551 fact639 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact641 : ¬(BaireSpace (sp65)) :=
  propLogic16 _ _ _ Shared03.fact533 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact642 : T0Space (sp65) :=
  propLogic72 _ _ _ Shared03.fact575 fact207 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact643 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic14 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact644 : ¬(T1Space (sp32)) :=
  propLogic14 _ _ _ Shared03.fact882 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact645 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic14 _ _ _ Shared03.fact1064 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact646 : ¬(T2Space (sp32)) :=
  propLogic14 _ _ _ Shared03.fact1078 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact647 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic18 _ _ _ Shared02.fact873 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact648 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic18 _ _ _ Shared02.fact883 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact649 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic18 _ _ _ Shared02.fact880 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact650 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic14 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact651 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic18 _ _ _ Shared02.fact877 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact652 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic18 _ _ _ Shared02.fact863 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact653 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic18 _ _ _ Shared02.fact865 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact654 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic24 _ _ _ Shared03.fact146 Shared02.fact871 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact655 : CompactSpace (sp32) :=
  propLogic24 _ _ _ Shared03.fact739 Shared02.fact868 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact656 : LocallyCompactSpace (sp32) :=
  propLogic24 _ _ _ Shared03.fact145 Shared02.fact876 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact657 : PrespectralSpace (sp32) :=
  propLogic24 _ _ _ Shared03.fact741 Shared02.fact870 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact658 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic24 _ _ _ Shared03.fact129 Shared02.fact867 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact659 : TopologicalSpace.NoetherianSpace (sp32) :=
  propLogic24 _ _ _ Shared03.fact128 Shared02.fact866 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact660 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic14 _ _ _ Shared03.fact1083 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact661 : ¬(Finite (sp32)) :=
  propLogic14 _ _ _ Shared03.fact169 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact662 : Countable (sp32) :=
  propLogic24 _ _ _ Shared03.fact157 Shared02.fact872 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact663 : FirstCountableTopology (sp32) :=
  propLogic24 _ _ _ Shared03.fact747 Shared02.fact875 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact664 : SecondCountableTopology (sp32) :=
  propLogic24 _ _ _ Shared03.fact746 Shared02.fact879 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact665 : ¬(BaireSpace (sp32)) :=
  propLogic18 _ _ _ Shared02.fact864 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact666 : T0Space (sp32) :=
  propLogic24 _ _ _ Shared03.fact112 Shared02.fact882 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact667 : TopologyByExample.TDSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact700 Shared01.fact626 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact668 : TopologyByExample.TDSpace (sp20) :=
  propLogic25 _ _ fact667 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition669 : Nonempty ℝ := by
  have h1396 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition670 : Nonempty (ℝ × ℝ) := by
  have h1397 : Nonempty ℝ := condition669
  let : Nonempty ℝ := h1397
  have h1398 : Nonempty ℝ := condition669
  let : Nonempty ℝ := h1398
  have h1395 : Nonempty (ℝ × ℝ) := inferInstance
  exact h1395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition671 : Nonempty (sp40) := by
  have h1399 : Nonempty (ℝ × ℝ) := condition670
  let : Nonempty (ℝ × ℝ) := h1399
  have h1394 : Nonempty (sp40) := inferInstance
  exact h1394
private theorem fact672 : ¬(T1Space (sp20)) :=
  have _h1400 : Nonempty (sp40) := condition671
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact673 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h1403 : Nonempty (sp40) := condition671
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact674 : ¬(T2Space (sp20)) :=
  have _h1406 : Nonempty (sp40) := condition671
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact675 : TopologyByExample.DSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact686 Shared01.fact612 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact676 : TopologyByExample.DSpace (sp20) :=
  propLogic25 _ _ fact675 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact677 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic18 _ _ _ Shared01.fact631 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact678 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic19 _ _ fact677 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact679 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic18 _ _ _ Shared01.fact624 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact680 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic19 _ _ fact679 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact681 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic14 _ _ _ Shared03.fact658 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact682 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic15 _ _ fact681 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact683 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic14 _ _ _ Shared03.fact696 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact684 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic30 _ _ _ fact683 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact685 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic14 _ _ _ Shared03.fact665 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact686 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic19 _ _ fact685 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact687 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic14 _ _ _ Shared03.fact674 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact688 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic19 _ _ fact687 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact689 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact681 Shared01.fact607 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact690 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic25 _ _ fact689 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact691 : ¬(CompactSpace (sp40)) :=
  propLogic14 _ _ _ Shared03.fact678 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact692 : ¬(CompactSpace (sp20)) :=
  propLogic19 _ _ fact691 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact693 : LocallyCompactSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact692 Shared01.fact617 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact694 : LocallyCompactSpace (sp20) :=
  propLogic25 _ _ fact693 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact695 : ¬(PrespectralSpace (sp40)) :=
  propLogic14 _ _ _ Shared03.fact679 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact696 : ¬(PrespectralSpace (sp20)) :=
  propLogic19 _ _ fact695 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact697 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic18 _ _ _ Shared01.fact599 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact698 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic19 _ _ fact697 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact699 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic14 _ _ _ Shared03.fact694 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact700 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic19 _ _ fact699 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact701 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h1461 : Nonempty (sp40) := condition671
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact702 : ¬(Finite (sp40)) :=
  propLogic14 _ _ _ Shared03.fact688 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact703 : ¬(Finite (sp20)) :=
  propLogic19 _ _ fact702 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact704 : ¬(Countable (sp40)) :=
  propLogic14 _ _ _ Shared03.fact684 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact705 : ¬(Countable (sp20)) :=
  propLogic19 _ _ fact704 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact706 : ¬(FirstCountableTopology (sp40)) :=
  propLogic18 _ _ _ Shared01.fact615 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact707 : ¬(FirstCountableTopology (sp20)) :=
  propLogic19 _ _ fact706 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact708 : ¬(SecondCountableTopology (sp40)) :=
  propLogic18 _ _ _ Shared01.fact621 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact709 : ¬(SecondCountableTopology (sp20)) :=
  propLogic19 _ _ fact708 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact710 : BaireSpace (sp20) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact711 : T0Space (sp40) :=
  propLogic24 _ _ _ Shared03.fact702 Shared01.fact628 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact712 : T0Space (sp20) :=
  propLogic25 _ _ fact711 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact713 : T1Space (sp40) :=
  propLogic24 _ _ _ Shared03.fact703 Shared01.fact629 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact714 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic18 _ _ _ Shared01.fact616 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact715 : ¬(T2Space (sp40)) :=
  propLogic18 _ _ _ Shared01.fact630 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact716 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic14 _ _ _ Shared03.fact705 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact717 : BaireSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact671 Shared01.fact597 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp48)))
private theorem fact718 : TopologyByExample.TDSpace (sp15) :=
  propLogic25 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition719 : Nonempty (sp35) := by
  have h1499 : Nonempty TopologyByExample.Telophase := condition223
  let : Nonempty TopologyByExample.Telophase := h1499
  have h1498 : Nonempty (sp35) := inferInstance
  exact h1498
private theorem fact720 : ¬(T1Space (sp15)) :=
  have _h1500 : Nonempty (sp35) := condition719
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact721 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h1503 : Nonempty (sp35) := condition719
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact722 : ¬(T2Space (sp15)) :=
  have _h1506 : Nonempty (sp35) := condition719
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact723 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic19 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact724 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic19 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact725 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic19 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact726 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic15 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact727 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic30 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact728 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic19 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact729 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic19 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact730 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic25 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact731 : CompactSpace (sp15) :=
  propLogic25 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact732 : LocallyCompactSpace (sp15) :=
  propLogic25 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact733 : ¬(PrespectralSpace (sp15)) :=
  propLogic19 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact734 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic19 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact735 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic19 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact736 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h1535 : Nonempty (sp35) := condition719
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact737 : ¬(Finite (sp15)) :=
  propLogic19 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact738 : ¬(Countable (sp15)) :=
  propLogic19 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact739 : ¬(FirstCountableTopology (sp15)) :=
  propLogic19 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact740 : ¬(SecondCountableTopology (sp15)) :=
  propLogic19 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact741 : BaireSpace (sp15) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact742 : T0Space (sp15) :=
  propLogic25 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact743 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact944 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact744 : ¬(T1Space (sp36)) :=
  propLogic18 _ _ _ Shared03.fact947 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact745 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact938 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact746 : ¬(T2Space (sp36)) :=
  propLogic18 _ _ _ Shared03.fact948 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact747 : TopologyByExample.DSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact1058 Shared03.fact935 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact748 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact949 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact749 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact942 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact750 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic18 _ _ _ Shared03.fact916 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact751 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact940 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact752 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact917 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact753 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact924 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact754 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact1051 Shared03.fact931 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact755 : CompactSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact1047 Shared03.fact928 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact756 : LocallyCompactSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact1050 Shared03.fact939 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact757 : ¬(PrespectralSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact1035 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact758 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact1045 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact759 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact1067 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact760 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact950 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact761 : ¬(Finite (sp36)) :=
  propLogic18 _ _ _ Shared03.fact936 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact762 : ¬(Countable (sp36)) :=
  propLogic18 _ _ _ Shared03.fact932 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact763 : ¬(FirstCountableTopology (sp36)) :=
  propLogic18 _ _ _ Shared03.fact937 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact764 : ¬(SecondCountableTopology (sp36)) :=
  propLogic18 _ _ _ Shared03.fact941 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact765 : BaireSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact1038 Shared03.fact923 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact766 : T0Space (sp36) :=
  propLogic24 _ _ _ Shared03.fact1075 Shared03.fact945 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp56)))
private theorem fact767 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic14 _ _ _ Shared03.fact943 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact768 : ¬(T1Space (sp26)) :=
  propLogic14 _ _ _ Shared03.fact946 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact769 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic18 _ _ _ Shared01.fact616 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact770 : ¬(T2Space (sp26)) :=
  propLogic18 _ _ _ Shared01.fact630 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact771 : TopologyByExample.DSpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact934 Shared01.fact612 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact772 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic18 _ _ _ Shared01.fact631 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact773 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic18 _ _ _ Shared01.fact624 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact774 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic18 _ _ _ Shared01.fact594 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact775 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic18 _ _ _ Shared01.fact619 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact776 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic18 _ _ _ Shared01.fact595 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact777 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic18 _ _ _ Shared01.fact598 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact778 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact930 Shared01.fact607 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact779 : CompactSpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact927 Shared01.fact601 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact780 : LocallyCompactSpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact920 Shared01.fact617 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact781 : PrespectralSpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact919 Shared01.fact604 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact782 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic18 _ _ _ Shared01.fact599 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact783 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic18 _ _ _ Shared01.fact618 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact784 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic18 _ _ _ Shared01.fact632 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact785 : ¬(Finite (sp26)) :=
  propLogic18 _ _ _ Shared01.fact613 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact786 : ¬(Countable (sp26)) :=
  propLogic18 _ _ _ Shared01.fact608 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact787 : ¬(FirstCountableTopology (sp26)) :=
  propLogic18 _ _ _ Shared01.fact615 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact788 : ¬(SecondCountableTopology (sp26)) :=
  propLogic18 _ _ _ Shared01.fact621 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact789 : BaireSpace (sp26) :=
  propLogic24 _ _ _ Shared01.fact832 Shared01.fact597 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
private theorem fact790 : T0Space (sp26) :=
  propLogic24 _ _ _ Shared03.fact933 Shared01.fact628 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition791 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1647 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1647
private theorem fact792 : ¬(AlexandrovDiscrete (sp42)) :=
  have _h1646 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h1648 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition791
  propLogic16 _ _ _ Shared03.fact246 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact793 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  have _h1651 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h1652 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition791
  propLogic29 _ _ _ _ _ Shared03.fact267 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact794 : ¬(TopologyByExample.BSpace (sp42)) :=
  have _h1655 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h1656 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition791
  propLogic16 _ _ _ Shared03.fact252 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact795 : ¬(TopologyByExample.CSpace (sp42)) :=
  have _h1659 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h1660 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition791
  propLogic16 _ _ _ Shared03.fact251 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact796 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h1663 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h1664 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition791
  propLogic26 _ _ _ Shared03.fact903 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact797 : ¬(Finite (sp42)) :=
  have _h1667 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h1668 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition791
  propLogic16 _ _ _ Shared03.fact264 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact798 : ¬(SecondCountableTopology (sp42)) :=
  have _h1671 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition791
  propLogic27 _ _ Shared03.fact263 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact799 : TopologyByExample.TDSpace (sp24) :=
  propLogic25 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition800 : Nonempty (sp44) := by
  have h1677 : Nonempty (ℝ × ℝ) := condition670
  let : Nonempty (ℝ × ℝ) := h1677
  have h1676 : Nonempty (sp44) := inferInstance
  exact h1676
private theorem fact801 : ¬(T1Space (sp24)) :=
  have _h1678 : Nonempty (sp44) := condition800
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact802 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1681 : Nonempty (sp44) := condition800
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact803 : ¬(T2Space (sp24)) :=
  have _h1684 : Nonempty (sp44) := condition800
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact804 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic19 _ _ fact28 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact805 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic19 _ _ fact29 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact806 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic19 _ _ fact30 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact807 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic15 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact808 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic30 _ _ _ fact32 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact809 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic19 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact810 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic19 _ _ fact34 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact811 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic25 _ _ fact35 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact812 : ¬(CompactSpace (sp24)) :=
  propLogic19 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact813 : LocallyCompactSpace (sp24) :=
  propLogic25 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact814 : ¬(PrespectralSpace (sp24)) :=
  propLogic19 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact815 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic25 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact816 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic19 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact817 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1713 : Nonempty (sp44) := condition800
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact818 : ¬(Finite (sp24)) :=
  propLogic19 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact819 : ¬(Countable (sp24)) :=
  propLogic19 _ _ fact43 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact820 : ¬(FirstCountableTopology (sp24)) :=
  propLogic19 _ _ fact44 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact821 : ¬(SecondCountableTopology (sp24)) :=
  propLogic19 _ _ fact45 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact822 : BaireSpace (sp24) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact823 : T0Space (sp24) :=
  propLogic25 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact824 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic18 _ _ _ Shared03.fact944 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact825 : ¬(T1Space (sp45)) :=
  propLogic18 _ _ _ Shared03.fact947 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact826 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic18 _ _ _ Shared03.fact938 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact827 : ¬(T2Space (sp45)) :=
  propLogic18 _ _ _ Shared03.fact948 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact828 : TopologyByExample.DSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact686 Shared03.fact935 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact829 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic18 _ _ _ Shared03.fact949 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact830 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic18 _ _ _ Shared03.fact942 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact831 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic14 _ _ _ Shared03.fact658 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact832 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic14 _ _ _ Shared03.fact696 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact833 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic14 _ _ _ Shared03.fact665 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact834 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic14 _ _ _ Shared03.fact674 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact835 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact681 Shared03.fact931 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact836 : ¬(CompactSpace (sp45)) :=
  propLogic14 _ _ _ Shared03.fact678 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact837 : LocallyCompactSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact692 Shared03.fact939 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact838 : ¬(PrespectralSpace (sp45)) :=
  propLogic14 _ _ _ Shared03.fact679 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact839 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact677 Shared03.fact926 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact840 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic14 _ _ _ Shared03.fact694 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact841 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic14 _ _ _ Shared03.fact705 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact842 : ¬(Finite (sp45)) :=
  propLogic14 _ _ _ Shared03.fact688 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact843 : ¬(Countable (sp45)) :=
  propLogic14 _ _ _ Shared03.fact684 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact844 : ¬(FirstCountableTopology (sp45)) :=
  propLogic18 _ _ _ Shared03.fact937 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact845 : ¬(SecondCountableTopology (sp45)) :=
  propLogic18 _ _ _ Shared03.fact941 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact846 : BaireSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact671 Shared03.fact923 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact847 : T0Space (sp45) :=
  propLogic24 _ _ _ Shared03.fact702 Shared03.fact945 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact848 : TopologyByExample.TDSpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact700 Shared03.fact511 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact849 : ¬(T1Space (sp50)) :=
  propLogic17 _ _ _ Shared03.fact513 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact850 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic17 _ _ _ Shared03.fact508 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact851 : ¬(T2Space (sp50)) :=
  propLogic17 _ _ _ Shared03.fact514 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact852 : TopologyByExample.DSpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact686 Shared03.fact505 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact853 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic17 _ _ _ Shared03.fact515 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact854 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic17 _ _ _ Shared03.fact510 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact855 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic19 _ _ Shared03.fact246 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℝ)))
private theorem fact856 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic17 _ _ _ fact855 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact857 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic19 _ _ Shared03.fact267 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℝ)))
private theorem fact858 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic17 _ _ _ fact857 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact859 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic19 _ _ Shared03.fact252 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℝ)))
private theorem fact860 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic17 _ _ _ fact859 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact861 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic19 _ _ Shared03.fact251 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℝ)))
private theorem fact862 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic17 _ _ _ fact861 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact863 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact681 Shared03.fact504 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact864 : ¬(CompactSpace (sp50)) :=
  propLogic22 _ _ _ Shared03.fact678 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact865 : LocallyCompactSpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact692 Shared03.fact509 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact866 : ¬(PrespectralSpace (sp50)) :=
  propLogic22 _ _ _ Shared03.fact679 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact867 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact677 Shared03.fact502 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact868 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic22 _ _ _ Shared03.fact694 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact869 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic17 _ _ _ Shared03.fact516 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact870 : ¬(Finite (sp59)) :=
  propLogic19 _ _ Shared03.fact264 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℝ)))
private theorem fact871 : ¬(Finite (sp50)) :=
  propLogic17 _ _ _ fact870 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact872 : ¬(Countable (sp59)) :=
  propLogic19 _ _ Shared03.fact262 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℝ)))
private theorem fact873 : ¬(Countable (sp50)) :=
  propLogic17 _ _ _ fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact874 : ¬(FirstCountableTopology (sp50)) :=
  propLogic17 _ _ _ Shared03.fact506 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact875 : ¬(SecondCountableTopology (sp59)) :=
  propLogic19 _ _ Shared03.fact263 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
private theorem fact876 : ¬(SecondCountableTopology (sp50)) :=
  propLogic17 _ _ _ fact875 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact877 : BaireSpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact671 Shared03.fact501 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact878 : T0Space (sp50) :=
  propLogic23 _ _ _ Shared03.fact702 Shared03.fact512 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp59)))
private theorem fact879 : TopologyByExample.TDSpace (sp66) :=
  propLogic23 _ _ _ Shared03.fact700 Shared03.fact266 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact880 : T1Space (sp66) :=
  propLogic23 _ _ _ Shared03.fact703 Shared03.fact247 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact265 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact882 : ¬(T2Space (sp66)) :=
  propLogic17 _ _ _ Shared03.fact269 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact883 : TopologyByExample.DSpace (sp66) :=
  propLogic23 _ _ _ Shared03.fact686 Shared03.fact248 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact884 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact249 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact885 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact250 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact886 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic17 _ _ _ Shared03.fact246 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact887 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact267 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact888 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact252 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact889 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact251 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact890 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic23 _ _ _ Shared03.fact681 Shared03.fact259 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact891 : ¬(CompactSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact678 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact892 : LocallyCompactSpace (sp66) :=
  propLogic23 _ _ _ Shared03.fact692 Shared03.fact258 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact893 : ¬(PrespectralSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact679 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact894 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic23 _ _ _ Shared03.fact677 Shared03.fact255 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact895 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact694 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact896 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic17 _ _ _ Shared03.fact271 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact897 : ¬(Finite (sp66)) :=
  propLogic17 _ _ _ Shared03.fact264 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact898 : ¬(Countable (sp66)) :=
  propLogic17 _ _ _ Shared03.fact262 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact899 : ¬(FirstCountableTopology (sp66)) :=
  propLogic17 _ _ _ Shared03.fact245 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact900 : ¬(SecondCountableTopology (sp66)) :=
  propLogic17 _ _ _ Shared03.fact263 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact901 : BaireSpace (sp66) :=
  propLogic23 _ _ _ Shared03.fact671 Shared03.fact253 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact902 : T0Space (sp66) :=
  propLogic23 _ _ _ Shared03.fact702 Shared03.fact268 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact903 : TopologyByExample.TDSpace (sp51) :=
  propLogic25 _ _ fact879 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition904 : Nonempty (sp66) := by
  have h1889 : Nonempty (ℝ × ℝ) := condition670
  let : Nonempty (ℝ × ℝ) := h1889
  have h1888 : Nonempty (sp66) := inferInstance
  exact h1888
private theorem fact905 : ¬(T1Space (sp51)) :=
  have _h1890 : Nonempty (sp66) := condition904
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact906 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1893 : Nonempty (sp66) := condition904
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact907 : ¬(T2Space (sp51)) :=
  have _h1896 : Nonempty (sp66) := condition904
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact908 : TopologyByExample.DSpace (sp51) :=
  propLogic25 _ _ fact883 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact909 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic19 _ _ fact884 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact910 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic19 _ _ fact885 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact911 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic19 _ _ fact886 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact912 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic19 _ _ fact887 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact913 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic19 _ _ fact888 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact914 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic19 _ _ fact889 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact915 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic25 _ _ fact890 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact916 : CompactSpace (sp51) :=
  propLogic20 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact917 : LocallyCompactSpace (sp51) :=
  propLogic25 _ _ fact892 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact918 : ¬(PrespectralSpace (sp51)) :=
  propLogic19 _ _ fact893 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact919 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic25 _ _ fact894 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact920 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic19 _ _ fact895 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact921 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1925 : Nonempty (sp66) := condition904
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact922 : ¬(Finite (sp51)) :=
  propLogic19 _ _ fact897 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact923 : ¬(Countable (sp51)) :=
  propLogic19 _ _ fact898 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact924 : ¬(FirstCountableTopology (sp51)) :=
  propLogic19 _ _ fact899 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact925 : ¬(SecondCountableTopology (sp51)) :=
  propLogic19 _ _ fact900 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact926 : BaireSpace (sp51) :=
  propLogic25 _ _ fact901 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact927 : T0Space (sp51) :=
  propLogic25 _ _ fact902 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact928 : TopologyByExample.TDSpace (sp2) :=
  propLogic25 _ _ fact48 («conditional_rule.closed-extension-t-d» (X := (sp13)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition929 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1944 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1944
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition930 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h1945 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition929
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1945
  have h1943 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h1943
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition931 : Nonempty (sp13) := by
  have h1946 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition930
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1946
  have h1942 : Nonempty (sp13) := inferInstance
  exact h1942
private theorem fact932 : ¬(T1Space (sp2)) :=
  have _h1947 : Nonempty (sp13) := condition931
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp13)))
private theorem fact933 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h1950 : Nonempty (sp13) := condition931
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp13)))
private theorem fact934 : ¬(T2Space (sp2)) :=
  have _h1953 : Nonempty (sp13) := condition931
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp13)))
private theorem fact935 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic19 _ _ fact52 («conditional_rule.closed-extension-d-space» (X := (sp13)))
private theorem fact936 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic19 _ _ fact53 («conditional_rule.closed-extension-well-filtered» (X := (sp13)))
private theorem fact937 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic19 _ _ fact54 («conditional_rule.closed-extension-sober» (X := (sp13)))
private theorem fact938 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic15 _ _ fact55 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp13)))
private theorem fact939 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic30 _ _ _ fact56 («conditional_rule.closed-extension-scott» (X := (sp13)))
private theorem fact940 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic19 _ _ fact57 («conditional_rule.closed-extension-b-space» (X := (sp13)))
private theorem fact941 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic19 _ _ fact58 («conditional_rule.closed-extension-c-space» (X := (sp13)))
private theorem fact942 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic25 _ _ fact59 («conditional_rule.closed-extension-core-compact» (X := (sp13)))
private theorem fact943 : CompactSpace (sp2) :=
  propLogic25 _ _ fact60 («conditional_rule.closed-extension-compact» (X := (sp13)))
private theorem fact944 : LocallyCompactSpace (sp2) :=
  propLogic25 _ _ fact61 («conditional_rule.closed-extension-locally-compact» (X := (sp13)))
private theorem fact945 : PrespectralSpace (sp2) :=
  propLogic25 _ _ fact62 («conditional_rule.closed-extension-compact-open-basis» (X := (sp13)))
private theorem fact946 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic25 _ _ fact63 («conditional_rule.closed-extension-coherent» (X := (sp13)))
private theorem fact947 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic19 _ _ fact64 («conditional_rule.closed-extension-noetherian» (X := (sp13)))
private theorem fact948 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h1982 : Nonempty (sp13) := condition931
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp13)))
private theorem fact949 : ¬(Finite (sp2)) :=
  propLogic19 _ _ fact66 («conditional_rule.closed-extension-finite» (X := (sp13)))
private theorem fact950 : ¬(Countable (sp2)) :=
  propLogic19 _ _ fact67 («conditional_rule.closed-extension-countable» (X := (sp13)))
private theorem fact951 : ¬(FirstCountableTopology (sp2)) :=
  propLogic19 _ _ fact68 («conditional_rule.closed-extension-first-countable» (X := (sp13)))
private theorem fact952 : ¬(SecondCountableTopology (sp2)) :=
  propLogic19 _ _ fact69 («conditional_rule.closed-extension-second-countable» (X := (sp13)))
private theorem fact953 : BaireSpace (sp2) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp13)))
private theorem fact954 : T0Space (sp2) :=
  propLogic25 _ _ fact71 («conditional_rule.closed-extension-t0» (X := (sp13)))
private theorem fact955 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic18 _ _ _ Shared03.fact944 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact956 : ¬(T1Space (sp14)) :=
  propLogic14 _ _ _ Shared03.fact335 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact957 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic14 _ _ _ Shared03.fact315 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact958 : ¬(T2Space (sp14)) :=
  propLogic14 _ _ _ Shared03.fact337 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact959 : TopologyByExample.DSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact303 Shared03.fact935 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact960 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic18 _ _ _ Shared03.fact949 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact961 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic18 _ _ _ Shared03.fact942 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact962 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic18 _ _ _ Shared03.fact916 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact963 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic18 _ _ _ Shared03.fact940 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact964 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic18 _ _ _ Shared03.fact917 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact965 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic18 _ _ _ Shared03.fact924 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact966 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact300 Shared03.fact931 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact967 : CompactSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact291 Shared03.fact928 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact968 : LocallyCompactSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact316 Shared03.fact939 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact969 : PrespectralSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact295 Shared03.fact929 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact970 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact288 Shared03.fact926 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact971 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic14 _ _ _ Shared03.fact304 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact972 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic14 _ _ _ Shared03.fact348 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact973 : ¬(Finite (sp14)) :=
  propLogic14 _ _ _ Shared03.fact305 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact974 : ¬(Countable (sp14)) :=
  propLogic14 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact975 : ¬(FirstCountableTopology (sp14)) :=
  propLogic18 _ _ _ Shared03.fact937 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact976 : ¬(SecondCountableTopology (sp14)) :=
  propLogic14 _ _ _ Shared03.fact322 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact977 : BaireSpace (sp14) :=
  propLogic24 _ _ _ Shared03.fact284 Shared03.fact923 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact978 : T0Space (sp14) :=
  propLogic24 _ _ _ Shared03.fact334 Shared03.fact945 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact979 : TopologyByExample.TDSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact333 Shared03.fact266 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact980 : ¬(T1Space (sp37)) :=
  propLogic22 _ _ _ Shared03.fact335 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact981 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic17 _ _ _ Shared03.fact265 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact982 : ¬(T2Space (sp37)) :=
  propLogic17 _ _ _ Shared03.fact269 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact983 : TopologyByExample.DSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact303 Shared03.fact248 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact984 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic17 _ _ _ Shared03.fact249 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact985 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic17 _ _ _ Shared03.fact250 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact986 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic17 _ _ _ Shared03.fact246 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact987 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic17 _ _ _ Shared03.fact267 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact988 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic17 _ _ _ Shared03.fact252 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact989 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic17 _ _ _ Shared03.fact251 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact990 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact300 Shared03.fact259 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact991 : CompactSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact291 Shared03.fact256 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact992 : LocallyCompactSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact316 Shared03.fact258 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact993 : PrespectralSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact295 Shared03.fact257 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact994 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact288 Shared03.fact255 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact995 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic22 _ _ _ Shared03.fact304 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact996 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic17 _ _ _ Shared03.fact271 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact997 : ¬(Finite (sp37)) :=
  propLogic17 _ _ _ Shared03.fact264 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact998 : ¬(Countable (sp37)) :=
  propLogic17 _ _ _ Shared03.fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact999 : ¬(FirstCountableTopology (sp37)) :=
  propLogic17 _ _ _ Shared03.fact245 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1000 : ¬(SecondCountableTopology (sp37)) :=
  propLogic17 _ _ _ Shared03.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1001 : BaireSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact284 Shared03.fact253 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1002 : T0Space (sp37) :=
  propLogic23 _ _ _ Shared03.fact334 Shared03.fact268 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact1003 : TopologyByExample.TDSpace (sp34) :=
  propLogic25 _ _ Shared02.fact925 («conditional_rule.closed-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1004 : Nonempty TopologyByExample.NatUpperSpace := by
  have h2097 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h2097
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1005 : Nonempty (sp55) := by
  have h2096 : Nonempty (CofiniteTopology ℝ) := condition75
  let : Nonempty (CofiniteTopology ℝ) := h2096
  have h2098 : Nonempty TopologyByExample.NatUpperSpace := condition1004
  let : Nonempty TopologyByExample.NatUpperSpace := h2098
  have h2095 : Nonempty (sp55) := inferInstance
  exact h2095
private theorem fact1006 : ¬(T1Space (sp34)) :=
  have _h2099 : Nonempty (sp55) := condition1005
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact1007 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h2102 : Nonempty (sp55) := condition1005
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact1008 : ¬(T2Space (sp34)) :=
  have _h2105 : Nonempty (sp55) := condition1005
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact1009 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic19 _ _ Shared02.fact912 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1010 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic19 _ _ Shared02.fact931 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1011 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic19 _ _ Shared02.fact924 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1012 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic15 _ _ Shared02.fact887 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1013 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact922 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1014 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic19 _ _ Shared02.fact894 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1015 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic19 _ _ Shared02.fact897 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1016 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic25 _ _ Shared02.fact907 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1017 : CompactSpace (sp34) :=
  propLogic25 _ _ Shared02.fact902 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1018 : LocallyCompactSpace (sp34) :=
  propLogic25 _ _ Shared02.fact919 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1019 : PrespectralSpace (sp34) :=
  propLogic25 _ _ Shared02.fact904 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1020 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic25 _ _ Shared02.fact900 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1021 : TopologicalSpace.NoetherianSpace (sp34) :=
  propLogic25 _ _ Shared02.fact899 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1022 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h2134 : Nonempty (sp55) := condition1005
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1023 : ¬(Finite (sp34)) :=
  propLogic19 _ _ Shared02.fact915 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1024 : ¬(Countable (sp34)) :=
  propLogic19 _ _ Shared02.fact911 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1025 : ¬(FirstCountableTopology (sp34)) :=
  propLogic19 _ _ Shared02.fact916 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1026 : ¬(SecondCountableTopology (sp34)) :=
  propLogic19 _ _ Shared02.fact923 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1027 : BaireSpace (sp34) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1028 : T0Space (sp34) :=
  propLogic25 _ _ Shared02.fact927 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1029 : CompactSpace (sp59) :=
  propLogic20 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
private theorem fact1030 : TopologicalSpace.NoetherianSpace (sp59) :=
  propLogic25 _ _ Shared03.fact254 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℝ)))
private theorem fact1031 : T2Space TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact1032 : T1Space TopologyByExample.CohenModifiedPlank :=
  propLogic4 _ _ fact1031 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1033 : TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank :=
  propLogic4 _ _ fact1032 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1034 : TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank :=
  propLogic4 _ _ fact1031 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1035 : TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank :=
  propLogic4 _ _ fact1032 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1036 : TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank :=
  propLogic2 _ _ fact1034 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1037 : TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank :=
  propLogic4 _ _ fact1031 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1038 : ¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_firstCountableTopology
private theorem fact1039 : ¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact1038 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1040 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank) :=
  propLogic8 _ _ _ fact1033 fact1039 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1041 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_weaklyLocallyCompactSpace
private theorem fact1042 : ¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact1041 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1043 : ¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact1042 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1044 : ¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact1043 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1045 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic13 _ _ _ fact1037 fact1042 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1046 : ¬(CompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact1041 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1047 : ¬(PrespectralSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact1042 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1048 : TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank :=
  propLogic4 _ _ fact1034 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1049 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic5 _ _ fact1046 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1050 : ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact1051 : ¬(Countable TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_countable
private theorem fact1052 : ¬(Finite TopologyByExample.CohenModifiedPlank) :=
  propLogic5 _ _ fact1051 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1053 : ¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank) :=
  propLogic5 _ _ fact1038 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1054 : TopologyByExample.ScatteredSpace TopologyByExample.CohenModifiedPlank := TopologyByExample.CohenModifiedPlank.scatteredSpace
private theorem fact1055 : BaireSpace TopologyByExample.CohenModifiedPlank :=
  propLogic4 _ _ fact1054 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1056 : T0Space TopologyByExample.CohenModifiedPlank :=
  propLogic2 _ _ fact1054 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1057 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic19 _ _ fact209 («conditional_rule.closed-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1058 : Nonempty (sp57) := by
  have h2197 : Nonempty TopologyByExample.Telophase := condition223
  let : Nonempty TopologyByExample.Telophase := h2197
  have h2198 : Nonempty (WithDiscreteTopology ℝ) := condition224
  let : Nonempty (WithDiscreteTopology ℝ) := h2198
  have h2196 : Nonempty (sp57) := inferInstance
  exact h2196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1059 : Nonempty (sp16) := by
  have h2199 : Nonempty (sp57) := condition1058
  let : Nonempty (sp57) := h2199
  have h2195 : Nonempty (sp16) := inferInstance
  exact h2195
private theorem fact1060 : ¬(T1Space (sp3)) :=
  have _h2200 : Nonempty (sp16) := condition1059
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp16)))
private theorem fact1061 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2203 : Nonempty (sp16) := condition1059
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp16)))
private theorem fact1062 : ¬(T2Space (sp3)) :=
  have _h2206 : Nonempty (sp16) := condition1059
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp16)))
private theorem fact1063 : TopologyByExample.DSpace (sp3) :=
  propLogic25 _ _ fact214 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1064 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic19 _ _ fact215 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1065 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic19 _ _ fact216 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1066 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic15 _ _ fact217 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1067 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic30 _ _ _ fact218 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1068 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic19 _ _ fact219 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1069 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic19 _ _ fact220 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1070 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic25 _ _ fact222 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1071 : ¬(CompactSpace (sp3)) :=
  propLogic19 _ _ fact226 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1072 : LocallyCompactSpace (sp3) :=
  propLogic25 _ _ fact228 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1073 : ¬(PrespectralSpace (sp3)) :=
  propLogic19 _ _ fact230 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1074 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic19 _ _ fact232 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1075 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic19 _ _ fact234 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1076 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2235 : Nonempty (sp16) := condition1059
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1077 : ¬(Finite (sp3)) :=
  propLogic19 _ _ fact236 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1078 : ¬(Countable (sp3)) :=
  propLogic19 _ _ fact238 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1079 : FirstCountableTopology (sp3) :=
  propLogic25 _ _ fact240 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1080 : ¬(SecondCountableTopology (sp3)) :=
  propLogic19 _ _ fact242 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1081 : BaireSpace (sp3) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1082 : T0Space (sp3) :=
  propLogic25 _ _ fact245 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1083 : TopologyByExample.TDSpace (sp57) :=
  propLogic3 _ _ _ Shared03.fact1041 Shared01.fact232 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1084 : T1Space (sp57) :=
  propLogic3 _ _ _ Shared03.fact1040 Shared03.fact1302 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1085 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h2254 : Nonempty TopologyByExample.Telophase := condition223
  have _h2255 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic53 _ _ _ Shared01.fact1328 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1086 : ¬(T2Space (sp57)) :=
  have _h2258 : Nonempty TopologyByExample.Telophase := condition223
  have _h2259 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic16 _ _ _ Shared01.fact1333 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1087 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic3 _ _ _ Shared03.fact1080 Shared02.fact961 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1088 : TopologyByExample.SoberSpace (sp57) :=
  propLogic3 _ _ _ Shared03.fact1072 Shared02.fact981 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1089 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h2266 : Nonempty TopologyByExample.Telophase := condition223
  have _h2267 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic16 _ _ _ Shared03.fact1042 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1090 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have _h2270 : Nonempty TopologyByExample.Telophase := condition223
  have _h2271 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic29 _ _ _ _ _ Shared03.fact1069 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1091 : ¬(TopologyByExample.BSpace (sp57)) :=
  have _h2274 : Nonempty TopologyByExample.Telophase := condition223
  have _h2275 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic16 _ _ _ Shared03.fact1036 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1092 : ¬(TopologyByExample.CSpace (sp57)) :=
  have _h2278 : Nonempty TopologyByExample.Telophase := condition223
  have _h2279 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic16 _ _ _ Shared03.fact1043 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1093 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h2282 : Nonempty TopologyByExample.Telophase := condition223
  have _h2283 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic16 _ _ _ Shared01.fact1335 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1094 : ¬(Finite (sp57)) :=
  have _h2286 : Nonempty TopologyByExample.Telophase := condition223
  have _h2287 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic26 _ _ _ Shared02.fact963 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1095 : BaireSpace (sp57) :=
  have _h2290 : Nonempty TopologyByExample.Telophase := condition223
  have _h2291 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic58 _ _ _ _ _ _ _ Shared03.fact1038 Shared02.fact959 Shared02.fact961 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1096 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic14 _ _ _ Shared02.fact1304 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1097 : ¬(T1Space (sp23)) :=
  propLogic22 _ _ _ Shared02.fact467 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1098 : ¬(T1Space (sp7)) :=
  propLogic18 _ _ _ fact1097 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1099 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic22 _ _ _ Shared02.fact460 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1100 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic18 _ _ _ fact1099 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1101 : ¬(T2Space (sp23)) :=
  propLogic22 _ _ _ Shared02.fact468 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1102 : ¬(T2Space (sp7)) :=
  propLogic18 _ _ _ fact1101 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1103 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic22 _ _ _ Shared03.fact1336 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1104 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic18 _ _ _ fact1103 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1105 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic22 _ _ _ Shared03.fact1361 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1106 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic18 _ _ _ fact1105 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1107 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic22 _ _ _ Shared03.fact1362 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1108 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic18 _ _ _ fact1107 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1109 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic14 _ _ _ Shared02.fact1305 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1110 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic23 _ _ _ Shared03.fact1348 Shared03.fact1305 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1111 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact606 fact1110 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1112 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic14 _ _ _ Shared02.fact1308 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1113 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic14 _ _ _ Shared02.fact1307 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1114 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic23 _ _ _ Shared02.fact455 Shared02.fact972 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1115 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic24 _ _ _ Shared02.fact1316 fact1114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1116 : ¬(CompactSpace (sp23)) :=
  propLogic17 _ _ _ Shared02.fact965 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1117 : ¬(CompactSpace (sp7)) :=
  propLogic18 _ _ _ fact1116 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1118 : LocallyCompactSpace (sp23) :=
  propLogic23 _ _ _ Shared02.fact454 Shared02.fact977 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1119 : LocallyCompactSpace (sp7) :=
  propLogic24 _ _ _ Shared02.fact1315 fact1118 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1120 : PrespectralSpace (sp23) :=
  propLogic23 _ _ _ Shared02.fact453 Shared02.fact968 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1121 : PrespectralSpace (sp7) :=
  propLogic24 _ _ _ Shared02.fact1313 fact1120 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1122 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic17 _ _ _ Shared03.fact1285 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1123 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic18 _ _ _ fact1122 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1124 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic17 _ _ _ Shared02.fact979 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1125 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic18 _ _ _ fact1124 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1126 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic22 _ _ _ Shared02.fact470 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1127 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic18 _ _ _ fact1126 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1128 : ¬(Finite (sp23)) :=
  propLogic22 _ _ _ Shared02.fact458 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1129 : ¬(Finite (sp7)) :=
  propLogic18 _ _ _ fact1128 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1130 : ¬(Countable (sp23)) :=
  propLogic17 _ _ _ Shared02.fact973 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1131 : ¬(Countable (sp7)) :=
  propLogic18 _ _ _ fact1130 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1132 : FirstCountableTopology (sp23) :=
  propLogic23 _ _ _ Shared03.fact1341 Shared03.fact1292 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1133 : FirstCountableTopology (sp7) :=
  propLogic24 _ _ _ Shared03.fact597 fact1132 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1134 : ¬(SecondCountableTopology (sp23)) :=
  propLogic17 _ _ _ Shared03.fact1311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1135 : ¬(SecondCountableTopology (sp7)) :=
  propLogic18 _ _ _ fact1134 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1136 : BaireSpace (sp23) :=
  propLogic23 _ _ _ Shared03.fact1323 Shared02.fact962 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1137 : BaireSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact1321 fact1136 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1138 : T0Space (sp23) :=
  propLogic23 _ _ _ Shared03.fact1360 Shared03.fact1316 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1139 : T0Space (sp7) :=
  propLogic24 _ _ _ Shared03.fact622 fact1138 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1140 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic17 _ _ _ Shared02.fact801 («conditional_rule.sum-t-d» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1141 : ¬(T1Space (sp4)) :=
  propLogic17 _ _ _ Shared02.fact804 («conditional_rule.sum-t1» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1142 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic17 _ _ _ Shared02.fact794 («conditional_rule.sum-kc-space» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1143 : ¬(T2Space (sp4)) :=
  propLogic17 _ _ _ Shared02.fact806 («conditional_rule.sum-t2» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1144 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic17 _ _ _ Shared02.fact783 («conditional_rule.sum-d-space» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1145 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic17 _ _ _ Shared02.fact807 («conditional_rule.sum-well-filtered» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1146 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic17 _ _ _ Shared02.fact800 («conditional_rule.sum-sober» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1147 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic17 _ _ _ Shared02.fact757 («conditional_rule.sum-alexandrov» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1148 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic17 _ _ _ Shared02.fact796 («conditional_rule.sum-scott» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1149 : TopologyByExample.BSpace (sp4) :=
  propLogic23 _ _ _ Shared02.fact955 Shared02.fact760 («conditional_rule.sum-b-space» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1150 : TopologyByExample.CSpace (sp4) :=
  propLogic23 _ _ _ Shared03.fact1300 Shared02.fact767 («conditional_rule.sum-c-space» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1151 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic23 _ _ _ Shared02.fact972 Shared02.fact778 («conditional_rule.sum-core-compact» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1152 : ¬(CompactSpace (sp4)) :=
  propLogic22 _ _ _ Shared02.fact965 («conditional_rule.sum-compact» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1153 : LocallyCompactSpace (sp4) :=
  propLogic23 _ _ _ Shared02.fact977 Shared02.fact795 («conditional_rule.sum-locally-compact» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1154 : PrespectralSpace (sp4) :=
  propLogic23 _ _ _ Shared02.fact968 Shared02.fact775 («conditional_rule.sum-compact-open-basis» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1155 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic22 _ _ _ Shared03.fact1285 («conditional_rule.sum-coherent» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1156 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic22 _ _ _ Shared02.fact979 («conditional_rule.sum-noetherian» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1157 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic17 _ _ _ Shared02.fact814 («conditional_rule.sum-zero-dimensional» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1158 : ¬(Finite (sp4)) :=
  propLogic17 _ _ _ Shared02.fact786 («conditional_rule.sum-finite» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1159 : ¬(Countable (sp4)) :=
  propLogic17 _ _ _ Shared02.fact781 («conditional_rule.sum-countable» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1160 : FirstCountableTopology (sp4) :=
  propLogic23 _ _ _ Shared03.fact1292 Shared02.fact790 («conditional_rule.sum-first-countable» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1161 : ¬(SecondCountableTopology (sp4)) :=
  propLogic17 _ _ _ Shared02.fact798 («conditional_rule.sum-second-countable» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1162 : BaireSpace (sp4) :=
  propLogic23 _ _ _ Shared02.fact962 Shared02.fact765 («conditional_rule.sum-baire» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1163 : T0Space (sp4) :=
  propLogic23 _ _ _ Shared03.fact1316 Shared02.fact802 («conditional_rule.sum-t0» (X := (sp53)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1164 : TopologyByExample.TDSpace (sp12) :=
  propLogic24 _ _ _ Shared01.fact232 Shared00.fact585 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1165 : ¬(T1Space (sp12)) :=
  propLogic18 _ _ _ Shared00.fact588 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1166 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic18 _ _ _ Shared00.fact576 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1167 : ¬(T2Space (sp12)) :=
  propLogic18 _ _ _ Shared00.fact590 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1168 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic18 _ _ _ Shared00.fact567 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1169 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic18 _ _ _ Shared00.fact591 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1170 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic18 _ _ _ Shared00.fact583 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1171 : AlexandrovDiscrete (sp12) :=
  propLogic24 _ _ _ Shared03.fact1297 Shared00.fact546 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1172 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic18 _ _ _ Shared00.fact579 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1173 : TopologyByExample.BSpace (sp12) :=
  propLogic24 _ _ _ Shared03.fact1298 Shared00.fact548 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1174 : TopologyByExample.CSpace (sp12) :=
  propLogic24 _ _ _ Shared03.fact1299 Shared00.fact553 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1175 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic24 _ _ _ Shared02.fact971 Shared00.fact562 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1176 : ¬(CompactSpace (sp12)) :=
  propLogic14 _ _ _ Shared02.fact964 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1177 : LocallyCompactSpace (sp12) :=
  propLogic24 _ _ _ Shared02.fact959 Shared00.fact577 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1178 : PrespectralSpace (sp12) :=
  propLogic24 _ _ _ Shared02.fact967 Shared00.fact559 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1179 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic18 _ _ _ Shared00.fact554 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1180 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic14 _ _ _ Shared02.fact978 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1181 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic18 _ _ _ Shared00.fact598 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1182 : ¬(Finite (sp12)) :=
  propLogic14 _ _ _ Shared02.fact963 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1183 : ¬(Countable (sp12)) :=
  propLogic14 _ _ _ Shared03.fact1309 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1184 : FirstCountableTopology (sp12) :=
  propLogic24 _ _ _ Shared03.fact1291 Shared00.fact572 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1185 : ¬(SecondCountableTopology (sp12)) :=
  propLogic14 _ _ _ Shared03.fact1310 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1186 : BaireSpace (sp12) :=
  propLogic24 _ _ _ Shared02.fact1269 Shared00.fact551 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1187 : T0Space (sp12) :=
  propLogic24 _ _ _ Shared03.fact1315 Shared00.fact586 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1188 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic22 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1189 : ¬(T1Space (sp8)) :=
  propLogic22 _ _ _ Shared03.fact882 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1190 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic22 _ _ _ Shared03.fact1064 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1191 : ¬(T2Space (sp8)) :=
  propLogic22 _ _ _ Shared03.fact1078 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1192 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic17 _ _ _ fact1103 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1193 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic17 _ _ _ fact1105 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1194 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic17 _ _ _ fact1107 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1195 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic22 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1196 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic23 _ _ _ Shared01.fact255 fact1110 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1197 : TopologyByExample.BSpace (sp23) :=
  propLogic23 _ _ _ Shared02.fact447 Shared02.fact955 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1198 : TopologyByExample.BSpace (sp8) :=
  propLogic23 _ _ _ Shared03.fact143 fact1197 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1199 : TopologyByExample.CSpace (sp23) :=
  propLogic23 _ _ _ Shared02.fact449 Shared03.fact1300 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1200 : TopologyByExample.CSpace (sp8) :=
  propLogic23 _ _ _ Shared03.fact144 fact1199 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1201 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic23 _ _ _ Shared03.fact146 fact1114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1202 : ¬(CompactSpace (sp8)) :=
  propLogic17 _ _ _ fact1116 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1203 : LocallyCompactSpace (sp8) :=
  propLogic23 _ _ _ Shared03.fact145 fact1118 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1204 : PrespectralSpace (sp8) :=
  propLogic23 _ _ _ Shared03.fact741 fact1120 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1205 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic17 _ _ _ fact1122 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1206 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic17 _ _ _ fact1124 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1207 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic22 _ _ _ Shared03.fact1083 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1208 : ¬(Finite (sp8)) :=
  propLogic22 _ _ _ Shared03.fact169 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1209 : ¬(Countable (sp8)) :=
  propLogic17 _ _ _ fact1130 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1210 : FirstCountableTopology (sp8) :=
  propLogic23 _ _ _ Shared03.fact747 fact1132 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1211 : ¬(SecondCountableTopology (sp8)) :=
  propLogic17 _ _ _ fact1134 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1212 : BaireSpace (sp8) :=
  propLogic23 _ _ _ Shared02.fact1131 fact1136 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1213 : T0Space (sp8) :=
  propLogic23 _ _ _ Shared03.fact112 fact1138 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp23)))
private theorem fact1214 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic22 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1215 : ¬(T1Space (sp28)) :=
  propLogic22 _ _ _ Shared03.fact882 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1216 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic22 _ _ _ Shared03.fact1064 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1217 : ¬(T2Space (sp28)) :=
  propLogic22 _ _ _ Shared03.fact1078 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1218 : TopologyByExample.DSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact732 Shared03.fact1304 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1219 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact734 Shared02.fact992 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1220 : TopologyByExample.SoberSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact733 Shared02.fact982 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1221 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic22 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1222 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic23 _ _ _ Shared01.fact255 Shared03.fact1305 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1223 : TopologyByExample.BSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact143 Shared02.fact955 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1224 : TopologyByExample.CSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact144 Shared03.fact1300 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1225 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact146 Shared02.fact972 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1226 : ¬(CompactSpace (sp28)) :=
  propLogic17 _ _ _ Shared02.fact965 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1227 : LocallyCompactSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact145 Shared02.fact977 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1228 : PrespectralSpace (sp28) :=
  propLogic23 _ _ _ Shared03.fact741 Shared02.fact968 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1229 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic17 _ _ _ Shared03.fact1285 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1230 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic17 _ _ _ Shared02.fact979 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1231 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic22 _ _ _ Shared03.fact1083 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1232 : ¬(Finite (sp28)) :=
  propLogic22 _ _ _ Shared03.fact169 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1233 : ¬(Countable (sp28)) :=
  propLogic17 _ _ _ Shared02.fact973 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1234 : FirstCountableTopology (sp28) :=
  propLogic23 _ _ _ Shared03.fact747 Shared03.fact1292 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1235 : ¬(SecondCountableTopology (sp28)) :=
  propLogic17 _ _ _ Shared03.fact1311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1236 : BaireSpace (sp28) :=
  propLogic23 _ _ _ Shared02.fact1131 Shared02.fact962 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1237 : T0Space (sp28) :=
  propLogic23 _ _ _ Shared03.fact112 Shared03.fact1316 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp53)))
private theorem fact1238 : TopologyByExample.TDSpace (sp23) :=
  propLogic23 _ _ _ Shared02.fact466 fact337 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1239 : AlexandrovDiscrete (sp23) :=
  propLogic23 _ _ _ Shared03.fact1340 fact342 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp53)))
private theorem fact1240 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic18 _ _ _ Shared02.fact1322 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1241 : ¬(T1Space (sp19)) :=
  propLogic18 _ _ _ Shared02.fact1323 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1242 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic18 _ _ _ Shared02.fact1319 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1243 : ¬(T2Space (sp19)) :=
  propLogic18 _ _ _ Shared02.fact1324 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1244 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic18 _ _ _ Shared02.fact1280 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1245 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic18 _ _ _ Shared02.fact1297 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1246 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic18 _ _ _ Shared02.fact1292 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1247 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic18 _ _ _ Shared02.fact1306 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1248 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic24 _ _ _ Shared02.fact1285 Shared02.fact1288 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1249 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic18 _ _ _ Shared02.fact1309 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1250 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic18 _ _ _ Shared02.fact1310 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1251 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic24 _ _ _ Shared02.fact971 Shared02.fact1317 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1252 : ¬(CompactSpace (sp19)) :=
  propLogic14 _ _ _ Shared02.fact964 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1253 : LocallyCompactSpace (sp19) :=
  propLogic24 _ _ _ Shared02.fact959 Shared02.fact1320 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1254 : PrespectralSpace (sp19) :=
  propLogic24 _ _ _ Shared02.fact967 Shared02.fact1314 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1255 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic24 _ _ _ Shared02.fact1275 Shared02.fact1278 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1256 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic14 _ _ _ Shared02.fact978 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1257 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic18 _ _ _ Shared02.fact1325 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1258 : ¬(Finite (sp19)) :=
  propLogic14 _ _ _ Shared02.fact963 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1259 : ¬(Countable (sp19)) :=
  propLogic14 _ _ _ Shared03.fact1309 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1260 : FirstCountableTopology (sp19) :=
  propLogic24 _ _ _ Shared03.fact1291 Shared02.fact1283 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1261 : ¬(SecondCountableTopology (sp19)) :=
  propLogic14 _ _ _ Shared03.fact1310 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1262 : BaireSpace (sp19) :=
  propLogic24 _ _ _ Shared02.fact1269 Shared02.fact1273 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1263 : T0Space (sp19) :=
  propLogic24 _ _ _ Shared03.fact1315 Shared02.fact1295 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1264 : TopologyByExample.DSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact1303 Shared00.fact1296 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1265 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic23 _ _ _ Shared02.fact961 Shared00.fact611 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1266 : TopologyByExample.SoberSpace (sp43) :=
  propLogic23 _ _ _ Shared02.fact981 Shared00.fact610 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1267 : PrespectralSpace (sp43) :=
  propLogic23 _ _ _ Shared02.fact967 Shared02.fact1313 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1268 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic23 _ _ _ Shared02.fact1275 Shared03.fact630 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1269 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic18 _ _ _ Shared02.fact801 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1270 : ¬(T1Space (sp17)) :=
  propLogic18 _ _ _ Shared02.fact804 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1271 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic18 _ _ _ Shared02.fact794 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1272 : ¬(T2Space (sp17)) :=
  propLogic18 _ _ _ Shared02.fact806 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1273 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic18 _ _ _ Shared02.fact783 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic18 _ _ _ Shared02.fact807 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic18 _ _ _ Shared02.fact800 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic18 _ _ _ Shared02.fact757 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic18 _ _ _ Shared02.fact796 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1278 : TopologyByExample.BSpace (sp17) :=
  propLogic24 _ _ _ Shared03.fact1298 Shared02.fact760 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1279 : TopologyByExample.CSpace (sp17) :=
  propLogic24 _ _ _ Shared03.fact1299 Shared02.fact767 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1280 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic24 _ _ _ Shared02.fact971 Shared02.fact778 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1281 : ¬(CompactSpace (sp17)) :=
  propLogic14 _ _ _ Shared02.fact964 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1282 : LocallyCompactSpace (sp17) :=
  propLogic24 _ _ _ Shared02.fact959 Shared02.fact795 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1283 : PrespectralSpace (sp17) :=
  propLogic24 _ _ _ Shared02.fact967 Shared02.fact775 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1284 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic24 _ _ _ Shared02.fact1275 Shared02.fact770 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1285 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic14 _ _ _ Shared02.fact978 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1286 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic18 _ _ _ Shared02.fact814 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1287 : ¬(Finite (sp17)) :=
  propLogic14 _ _ _ Shared02.fact963 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1288 : ¬(Countable (sp17)) :=
  propLogic14 _ _ _ Shared03.fact1309 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1289 : FirstCountableTopology (sp17) :=
  propLogic24 _ _ _ Shared03.fact1291 Shared02.fact790 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1290 : ¬(SecondCountableTopology (sp17)) :=
  propLogic14 _ _ _ Shared03.fact1310 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1291 : BaireSpace (sp17) :=
  propLogic24 _ _ _ Shared02.fact1269 Shared02.fact765 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1292 : T0Space (sp17) :=
  propLogic24 _ _ _ Shared03.fact1315 Shared02.fact802 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1293 : TopologyByExample.TDSpace (sp38) :=
  propLogic23 _ _ _ Shared01.fact232 Shared03.fact241 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1294 : ¬(T1Space (sp38)) :=
  propLogic17 _ _ _ Shared03.fact242 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1295 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic17 _ _ _ Shared03.fact239 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1296 : ¬(T2Space (sp38)) :=
  propLogic17 _ _ _ Shared03.fact243 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1297 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic17 _ _ _ Shared03.fact233 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1298 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic17 _ _ _ Shared03.fact238 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1299 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic17 _ _ _ Shared03.fact240 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1300 : AlexandrovDiscrete (sp38) :=
  propLogic23 _ _ _ Shared03.fact1297 Shared03.fact215 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1301 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic17 _ _ _ Shared03.fact234 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1302 : TopologyByExample.BSpace (sp38) :=
  propLogic23 _ _ _ Shared03.fact1298 Shared03.fact216 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1303 : TopologyByExample.CSpace (sp38) :=
  propLogic23 _ _ _ Shared03.fact1299 Shared03.fact218 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1304 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic23 _ _ _ Shared02.fact971 Shared03.fact231 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1305 : ¬(CompactSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact964 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1306 : LocallyCompactSpace (sp38) :=
  propLogic23 _ _ _ Shared02.fact959 Shared03.fact230 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1307 : PrespectralSpace (sp38) :=
  propLogic23 _ _ _ Shared02.fact967 Shared03.fact222 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1308 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic23 _ _ _ Shared02.fact1275 Shared03.fact220 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1309 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact978 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1310 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic17 _ _ _ Shared03.fact244 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1311 : ¬(Finite (sp38)) :=
  propLogic17 _ _ _ Shared03.fact235 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1312 : ¬(Countable (sp38)) :=
  propLogic17 _ _ _ Shared03.fact232 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1313 : FirstCountableTopology (sp38) :=
  propLogic23 _ _ _ Shared03.fact1291 Shared03.fact236 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1314 : ¬(SecondCountableTopology (sp38)) :=
  propLogic17 _ _ _ Shared03.fact227 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1315 : BaireSpace (sp38) :=
  propLogic23 _ _ _ Shared02.fact1269 Shared03.fact217 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1316 : T0Space (sp38) :=
  propLogic23 _ _ _ Shared03.fact1315 Shared03.fact237 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1317 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic22 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1318 : ¬(T1Space (sp21)) :=
  propLogic22 _ _ _ Shared03.fact882 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1319 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic22 _ _ _ Shared03.fact1064 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1320 : ¬(T2Space (sp21)) :=
  propLogic22 _ _ _ Shared03.fact1078 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1321 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic17 _ _ _ Shared00.fact994 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1322 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic17 _ _ _ Shared00.fact1027 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1323 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic17 _ _ _ Shared00.fact1020 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1324 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic22 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1325 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic23 _ _ _ Shared01.fact255 Shared00.fact1013 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1326 : TopologyByExample.BSpace (sp47) :=
  propLogic23 _ _ _ Shared03.fact1298 Shared02.fact447 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1327 : TopologyByExample.BSpace (sp21) :=
  propLogic23 _ _ _ Shared03.fact143 fact1326 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1328 : TopologyByExample.CSpace (sp47) :=
  propLogic23 _ _ _ Shared03.fact1299 Shared02.fact449 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1329 : TopologyByExample.CSpace (sp21) :=
  propLogic23 _ _ _ Shared03.fact144 fact1328 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1330 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic23 _ _ _ Shared03.fact146 Shared00.fact990 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1331 : ¬(CompactSpace (sp21)) :=
  propLogic17 _ _ _ Shared00.fact981 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1332 : LocallyCompactSpace (sp21) :=
  propLogic23 _ _ _ Shared03.fact145 Shared00.fact1000 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1333 : PrespectralSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact967 Shared02.fact453 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1334 : PrespectralSpace (sp21) :=
  propLogic23 _ _ _ Shared03.fact741 fact1333 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1335 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact1275 Shared02.fact451 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1336 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic23 _ _ _ Shared03.fact129 fact1335 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1337 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic17 _ _ _ Shared00.fact1002 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1338 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic22 _ _ _ Shared03.fact1083 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1339 : ¬(Finite (sp21)) :=
  propLogic22 _ _ _ Shared03.fact169 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1340 : ¬(Countable (sp21)) :=
  propLogic17 _ _ _ Shared00.fact992 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1341 : FirstCountableTopology (sp47) :=
  propLogic23 _ _ _ Shared03.fact1291 Shared03.fact1341 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1342 : FirstCountableTopology (sp21) :=
  propLogic23 _ _ _ Shared03.fact747 fact1341 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1343 : ¬(SecondCountableTopology (sp21)) :=
  propLogic17 _ _ _ Shared00.fact1016 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1344 : BaireSpace (sp21) :=
  propLogic23 _ _ _ Shared02.fact1131 Shared00.fact978 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1345 : T0Space (sp21) :=
  propLogic23 _ _ _ Shared03.fact112 Shared00.fact1022 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact1346 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic16 _ _ _ Shared03.fact113 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1347 : ¬(T1Space (sp52)) :=
  propLogic16 _ _ _ Shared03.fact882 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1348 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic16 _ _ _ Shared03.fact1064 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1349 : ¬(T2Space (sp52)) :=
  propLogic16 _ _ _ Shared03.fact1078 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1350 : TopologyByExample.DSpace (sp52) :=
  propLogic72 _ _ _ Shared03.fact732 Shared03.fact1303 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1351 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic72 _ _ _ Shared03.fact734 Shared02.fact961 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1352 : TopologyByExample.SoberSpace (sp52) :=
  propLogic72 _ _ _ Shared03.fact733 Shared02.fact981 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1353 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic16 _ _ _ Shared03.fact114 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1354 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic72 _ _ _ Shared01.fact255 Shared02.fact1285 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1355 : TopologyByExample.BSpace (sp52) :=
  propLogic72 _ _ _ Shared03.fact143 Shared03.fact1298 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1356 : TopologyByExample.CSpace (sp52) :=
  propLogic72 _ _ _ Shared03.fact144 Shared03.fact1299 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1357 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic72 _ _ _ Shared03.fact146 Shared02.fact971 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1358 : ¬(CompactSpace (sp52)) :=
  propLogic26 _ _ _ Shared02.fact964 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1359 : LocallyCompactSpace (sp52) :=
  propLogic72 _ _ _ Shared03.fact145 Shared02.fact959 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1360 : PrespectralSpace (sp52) :=
  propLogic72 _ _ _ Shared03.fact741 Shared02.fact967 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1361 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic72 _ _ _ Shared03.fact129 Shared02.fact1275 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1362 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic26 _ _ _ Shared02.fact978 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1363 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic16 _ _ _ Shared03.fact1083 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1364 : ¬(Finite (sp52)) :=
  propLogic26 _ _ _ Shared02.fact963 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1365 : ¬(Countable (sp52)) :=
  propLogic26 _ _ _ Shared03.fact1309 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1366 : FirstCountableTopology (sp52) :=
  propLogic72 _ _ _ Shared03.fact747 Shared03.fact1291 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1367 : ¬(SecondCountableTopology (sp52)) :=
  propLogic26 _ _ _ Shared03.fact1310 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1368 : BaireSpace (sp52) :=
  propLogic72 _ _ _ Shared02.fact1131 Shared02.fact1269 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1369 : T0Space (sp52) :=
  propLogic72 _ _ _ Shared03.fact112 Shared03.fact1315 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1370 : TopologyByExample.TDSpace (sp47) :=
  propLogic23 _ _ _ Shared01.fact232 Shared02.fact466 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1371 : AlexandrovDiscrete (sp47) :=
  propLogic23 _ _ _ Shared03.fact1297 Shared03.fact1340 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1372 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h2846 : Nonempty ℕ := condition530
  have _h2847 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition531
  propLogic68 _ _ _ Shared02.fact844 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1373 : ¬(T2Space (sp61)) :=
  have _h2850 : Nonempty ℕ := condition530
  have _h2851 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition531
  propLogic17 _ _ _ Shared02.fact858 («conditional_rule.product-t2» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1374 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic32 _ _ _ Shared00.fact208 Shared03.fact730 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1375 : TopologyByExample.SoberSpace (sp61) :=
  propLogic32 _ _ _ Shared00.fact205 Shared03.fact729 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1376 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h2858 : Nonempty ℕ := condition530
  have _h2859 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition531
  propLogic17 _ _ _ Shared03.fact520 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1377 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h2862 : Nonempty ℕ := condition530
  have _h2863 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition531
  propLogic69 _ _ _ _ _ Shared03.fact562 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1378 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h2866 : Nonempty ℕ := condition530
  have _h2867 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition531
  propLogic17 _ _ _ Shared03.fact526 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1379 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h2870 : Nonempty ℕ := condition530
  have _h2871 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition531
  propLogic17 _ _ _ Shared03.fact525 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1380 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2874 : Nonempty ℕ := condition530
  have _h2875 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition531
  propLogic17 _ _ _ Shared03.fact518 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1381 : ¬(Finite (sp61)) :=
  have _h2878 : Nonempty ℕ := condition530
  have _h2879 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition531
  propLogic17 _ _ _ Shared03.fact548 («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1382 : BaireSpace (sp61) :=
  have _h2882 : Nonempty ℕ := condition530
  have _h2883 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition531
  propLogic63 _ _ _ _ _ _ _ Shared03.fact967 Shared03.fact728 Shared03.fact730 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1383 : TopologyByExample.TDSpace (sp25) :=
  propLogic25 _ _ fact554 («conditional_rule.closed-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1384 : Nonempty (sp46) := by
  have h2889 : Nonempty (CofiniteTopology ℕ) := condition74
  let : Nonempty (CofiniteTopology ℕ) := h2889
  have h2888 : Nonempty (sp46) := inferInstance
  exact h2888
private theorem fact1385 : ¬(T1Space (sp25)) :=
  have _h2890 : Nonempty (sp46) := condition1384
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1386 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h2893 : Nonempty (sp46) := condition1384
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1387 : ¬(T2Space (sp25)) :=
  have _h2896 : Nonempty (sp46) := condition1384
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1388 : TopologyByExample.DSpace (sp25) :=
  propLogic25 _ _ fact560 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1389 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic19 _ _ fact561 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1390 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic19 _ _ fact562 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1391 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic15 _ _ fact563 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1392 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic30 _ _ _ fact564 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1393 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic19 _ _ fact565 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1394 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic19 _ _ fact566 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1395 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic25 _ _ fact568 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1396 : ¬(CompactSpace (sp25)) :=
  propLogic19 _ _ fact570 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1397 : LocallyCompactSpace (sp25) :=
  propLogic25 _ _ fact572 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1398 : PrespectralSpace (sp25) :=
  propLogic25 _ _ fact574 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1399 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic19 _ _ fact576 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1400 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic19 _ _ fact578 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1401 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h2925 : Nonempty (sp46) := condition1384
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1402 : ¬(Finite (sp25)) :=
  propLogic19 _ _ fact580 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1403 : Countable (sp25) :=
  propLogic25 _ _ fact582 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1404 : FirstCountableTopology (sp25) :=
  propLogic25 _ _ fact584 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1405 : SecondCountableTopology (sp25) :=
  propLogic25 _ _ fact586 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1406 : BaireSpace (sp25) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1407 : T0Space (sp25) :=
  propLogic25 _ _ fact589 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1408 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact794 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1409 : ¬(T2Space (sp64)) :=
  propLogic17 _ _ _ Shared01.fact804 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1410 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic23 _ _ _ Shared00.fact208 Shared01.fact806 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1411 : TopologyByExample.SoberSpace (sp64) :=
  propLogic23 _ _ _ Shared00.fact205 Shared01.fact796 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1412 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic17 _ _ _ Shared03.fact1103 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1413 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic17 _ _ _ Shared03.fact1130 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1414 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic17 _ _ _ Shared03.fact1108 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1415 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic17 _ _ _ Shared03.fact1107 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1416 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic17 _ _ _ Shared01.fact811 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1417 : ¬(Finite (sp64)) :=
  propLogic22 _ _ _ Shared03.fact981 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1418 : BaireSpace (sp64) :=
  propLogic23 _ _ _ Shared03.fact967 Shared01.fact842 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1419 : TopologyByExample.TDSpace (sp60) :=
  propLogic23 _ _ _ Shared02.fact428 fact172 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1420 : ¬(T1Space (sp60)) :=
  propLogic22 _ _ _ Shared03.fact1176 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1421 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic22 _ _ _ Shared03.fact1161 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1422 : ¬(T2Space (sp60)) :=
  propLogic22 _ _ _ Shared03.fact1181 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1423 : TopologyByExample.DSpace (sp60) :=
  propLogic23 _ _ _ Shared03.fact1166 fact177 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1424 : TopologyByExample.WellFilteredSpace (OnePoint (ℕ)) :=
  propLogic89 _ _ _ _ _ _ _ _ _ _ Shared03.fact976 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1425 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic23 _ _ _ Shared02.fact432 fact1424 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1426 : TopologyByExample.SoberSpace (sp60) :=
  propLogic23 _ _ _ Shared02.fact426 fact189 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1427 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic15 _ _ Shared03.fact982 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1428 : ¬(AlexandrovDiscrete (OnePoint (ℕ))) :=
  propLogic1 _ _ _ fact171 fact1427 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1429 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic17 _ _ _ fact1428 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1430 : ¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ))) :=
  propLogic8 _ _ _ fact172 fact1428 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1431 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic17 _ _ _ fact1430 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1432 : ¬(TopologyByExample.CSpace (OnePoint (ℕ))) :=
  propLogic8 _ _ _ fact172 fact1428 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1433 : ¬(TopologyByExample.BSpace (OnePoint (ℕ))) :=
  propLogic0 _ _ fact1432 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint (ℕ))))
private theorem fact1434 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic17 _ _ _ fact1433 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1435 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic17 _ _ _ fact1432 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1436 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic23 _ _ _ Shared03.fact149 fact185 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1437 : ¬(CompactSpace (sp60)) :=
  propLogic22 _ _ _ Shared03.fact139 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1438 : LocallyCompactSpace (sp60) :=
  propLogic23 _ _ _ Shared03.fact148 fact190 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1439 : PrespectralSpace (sp60) :=
  propLogic23 _ _ _ Shared03.fact1149 fact194 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1440 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic23 _ _ _ Shared03.fact130 fact196 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1441 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic22 _ _ _ Shared03.fact183 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1442 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic22 _ _ _ Shared03.fact1160 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1443 : ¬(Finite (sp60)) :=
  propLogic22 _ _ _ Shared03.fact1153 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1444 : Countable (sp60) :=
  propLogic23 _ _ _ Shared03.fact158 fact202 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1445 : FirstCountableTopology (sp60) :=
  propLogic23 _ _ _ Shared03.fact1155 fact636 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1446 : SecondCountableTopology (sp60) :=
  propLogic23 _ _ _ Shared03.fact1169 fact639 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1447 : BaireSpace (OnePoint (ℕ)) :=
  propLogic49 _ _ Shared03.fact967 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1448 : BaireSpace (sp60) :=
  propLogic23 _ _ _ Shared03.fact1320 fact1447 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1449 : T0Space (sp60) :=
  propLogic23 _ _ _ Shared03.fact202 fact207 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1450 : TopologyByExample.TDSpace (sp62) :=
  propLogic25 _ _ fact172 («conditional_rule.open-extension-t-d» (X := (OnePoint (ℕ))))
private theorem fact1451 : PreconnectedSpace (sp62) :=
  propLogic20 _ («conditional_rule.open-extension-connected» (X := (OnePoint (ℕ))))
private theorem fact1452 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic46 _ _ Shared03.fact1010 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact1453 : TopologyByExample.ScatteredSpace (sp62) :=
  propLogic25 _ _ fact1452 («conditional_rule.open-extension-scattered» (X := (OnePoint (ℕ))))
private theorem fact1454 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic35 _ _ _ fact1452 fact171 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact1455 : TopologyByExample.HasDispersionPoint (sp62) :=
  propLogic106 _ _ fact1454 («conditional_rule.open-extension-dispersion-point» (X := (OnePoint (ℕ))))
private theorem fact1456 : TopologyByExample.HasIsolatedPoint (sp62) :=
  propLogic107 _ _ _ fact1453 fact1455 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (sp62)) (h2 := h2))
private theorem fact1457 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic48 _ _ Shared03.fact981 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact1458 : ¬(Finite (sp62)) :=
  propLogic19 _ _ fact1457 («conditional_rule.open-extension-finite» (X := (OnePoint (ℕ))))
private theorem fact1459 : ¬(Subsingleton (sp62)) :=
  propLogic5 _ _ fact1458 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp62)))
private theorem fact1460 : ¬(T1Space (sp62)) :=
  propLogic54 _ _ _ _ fact1451 fact1456 fact1459 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp62)))
private theorem fact1461 : PrespectralSpace (sp62) :=
  propLogic25 _ _ fact194 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact1462 : T2Space (OnePoint (ℕ)) :=
  propLogic108 _ _ _ Shared03.fact976 fact192 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact1463 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (ℕ))) :=
  propLogic97 _ _ _ fact1452 fact1427 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1464 : ¬(LocallyPathConnectedSpace (OnePoint (ℕ))) :=
  propLogic8 _ _ _ fact1462 fact1463 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (OnePoint (ℕ))))
private theorem fact1465 : ¬(LocallyPathConnectedSpace (sp62)) :=
  propLogic19 _ _ fact1464 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint (ℕ))))
private theorem fact1466 : ¬(IndiscreteTopology (sp62)) :=
  propLogic0 _ _ fact1465 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp62)))
private theorem fact1467 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic34 _ _ _ fact1451 fact1466 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp62)))
private theorem fact1468 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic44 _ _ _ fact1461 fact1467 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp62)))
private theorem fact1469 : CompactSpace (sp62) :=
  propLogic20 _ («conditional_rule.open-extension-compact» (X := (OnePoint (ℕ))))
private theorem fact1470 : Countable (sp62) :=
  propLogic25 _ _ fact202 («conditional_rule.open-extension-countable» (X := (OnePoint (ℕ))))
private theorem fact1471 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic97 _ _ _ fact1454 fact1427 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1472 : ¬(LocallyConnectedSpace (sp62)) :=
  propLogic19 _ _ fact1471 («conditional_rule.open-extension-locally-connected» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1473 : ¬(∃ o : LinearOrder (sp62), @OrderTopology (sp62) _ o.toPreorder) := by
  have h3071 : (∃ o : LinearOrder (sp62), @OrderTopology (sp62) _ o.toPreorder) → (PreconnectedSpace (sp62)) → (LocallyConnectedSpace (sp62)) := by
    clear * -
    let X : Type _ := sp62
    intro h1 h2
    let : PreconnectedSpace (sp62) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp62))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp62))
  have h3066 : ¬(∃ o : LinearOrder (sp62), @OrderTopology (sp62) _ o.toPreorder) := propLogic44 (PreconnectedSpace (sp62)) (∃ o : LinearOrder (sp62), @OrderTopology (sp62) _ o.toPreorder) (LocallyConnectedSpace (sp62)) fact1451 fact1472 h3071
  exact h3066
private theorem fact1474 : ¬(T2Space (sp62)) :=
  propLogic54 _ _ _ _ fact1469 fact1470 fact1473 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (sp62)))
private theorem fact1475 : TopologyByExample.DSpace (sp62) :=
  propLogic25 _ _ fact177 («conditional_rule.open-extension-d-space» (X := (OnePoint (ℕ))))
private theorem fact1476 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic25 _ _ fact1424 («conditional_rule.open-extension-well-filtered» (X := (OnePoint (ℕ))))
private theorem fact1477 : TopologyByExample.SoberSpace (sp62) :=
  propLogic25 _ _ fact189 («conditional_rule.open-extension-sober» (X := (OnePoint (ℕ))))
private theorem fact1478 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic19 _ _ fact1428 («conditional_rule.open-extension-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1479 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic19 _ _ fact1430 («conditional_rule.open-extension-scott» (X := (OnePoint (ℕ))))
private theorem fact1480 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic19 _ _ fact1433 («conditional_rule.open-extension-b-space» (X := (OnePoint (ℕ))))
private theorem fact1481 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic19 _ _ fact1432 («conditional_rule.open-extension-c-space» (X := (OnePoint (ℕ))))
private theorem fact1482 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic25 _ _ fact185 («conditional_rule.open-extension-core-compact» (X := (OnePoint (ℕ))))
private theorem fact1483 : LocallyCompactSpace (sp62) :=
  propLogic25 _ _ fact190 («conditional_rule.open-extension-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact1484 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic25 _ _ fact196 («conditional_rule.open-extension-coherent» (X := (OnePoint (ℕ))))
private theorem fact1485 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic19 _ _ fact198 («conditional_rule.open-extension-noetherian» (X := (OnePoint (ℕ))))
private theorem fact1486 : FirstCountableTopology (sp62) :=
  propLogic25 _ _ fact636 («conditional_rule.open-extension-first-countable» (X := (OnePoint (ℕ))))
private theorem fact1487 : SecondCountableTopology (sp62) :=
  propLogic25 _ _ fact639 («conditional_rule.open-extension-second-countable» (X := (OnePoint (ℕ))))
private theorem fact1488 : BaireSpace (sp62) :=
  propLogic25 _ _ fact1447 («conditional_rule.open-extension-baire» (X := (OnePoint (ℕ))))
private theorem fact1489 : T0Space (sp62) :=
  propLogic25 _ _ fact207 («conditional_rule.open-extension-t0» (X := (OnePoint (ℕ))))
private theorem fact1490 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic19 _ _ fact643 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1491 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h3107 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h3107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1492 : Nonempty (sp32) := by
  have h3108 : Nonempty TopologyByExample.NatTopScottSpace := condition1491
  let : Nonempty TopologyByExample.NatTopScottSpace := h3108
  have h3106 : Nonempty (sp32) := inferInstance
  exact h3106
private theorem fact1493 : ¬(T1Space (sp10)) :=
  have _h3109 : Nonempty (sp32) := condition1492
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1494 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h3112 : Nonempty (sp32) := condition1492
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1495 : ¬(T2Space (sp10)) :=
  have _h3115 : Nonempty (sp32) := condition1492
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1496 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic19 _ _ fact647 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1497 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic19 _ _ fact648 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1498 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic19 _ _ fact649 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1499 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic15 _ _ fact650 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1500 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic30 _ _ _ fact651 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1501 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic19 _ _ fact652 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1502 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic19 _ _ fact653 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1503 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic25 _ _ fact654 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1504 : CompactSpace (sp10) :=
  propLogic25 _ _ fact655 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1505 : LocallyCompactSpace (sp10) :=
  propLogic25 _ _ fact656 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1506 : PrespectralSpace (sp10) :=
  propLogic25 _ _ fact657 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1507 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic25 _ _ fact658 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1508 : TopologicalSpace.NoetherianSpace (sp10) :=
  propLogic25 _ _ fact659 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1509 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h3144 : Nonempty (sp32) := condition1492
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1510 : ¬(Finite (sp10)) :=
  propLogic19 _ _ fact661 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1511 : Countable (sp10) :=
  propLogic25 _ _ fact662 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1512 : FirstCountableTopology (sp10) :=
  propLogic25 _ _ fact663 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1513 : SecondCountableTopology (sp10) :=
  propLogic25 _ _ fact664 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1514 : BaireSpace (sp10) :=
  propLogic20 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1515 : T0Space (sp10) :=
  propLogic25 _ _ fact666 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1516 : TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared03.fact1013 fact172 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1517 : T1Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared00.fact199 fact171 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1518 : TopologyByExample.KCSpace (OnePoint (ℕ)) :=
  propLogic109 _ _ _ _ _ _ _ _ _ _ Shared03.fact976 Shared03.fact999 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1519 : TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared02.fact1223 fact1518 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1520 : T2Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared03.fact976 fact1462 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1521 : TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared00.fact200 fact177 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1522 : TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared00.fact208 fact1424 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1523 : TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared00.fact205 fact189 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1524 : ¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic17 _ _ _ fact1428 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1525 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic17 _ _ _ fact1430 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1526 : ¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic17 _ _ _ fact1433 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1527 : ¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic17 _ _ _ fact1432 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1528 : TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared03.fact993 fact185 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1529 : ¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic22 _ _ _ Shared03.fact982 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1530 : LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared03.fact987 fact190 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1531 : PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared03.fact988 fact194 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1532 : TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared00.fact189 fact196 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1533 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic22 _ _ _ Shared00.fact203 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1534 : ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared03.fact984 fact193 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1535 : ¬(Finite ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic22 _ _ _ Shared03.fact981 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1536 : Countable ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared02.fact1234 fact202 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1537 : FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared03.fact999 fact636 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1538 : SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared03.fact998 fact639 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1539 : BaireSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared03.fact967 fact1447 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1540 : T0Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic23 _ _ _ Shared03.fact1011 fact207 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1541 : TopologyByExample.BSpace ℕ :=
  propLogic2 _ _ Shared03.fact1012 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (ℕ)))
private theorem fact1542 : TopologyByExample.CSpace ℕ :=
  propLogic2 _ _ fact1541 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ)))
private theorem fact1543 : TopologyByExample.ScottTopologySpace ℕ :=
  propLogic35 _ _ _ fact1542 Shared00.fact200 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (ℕ)))
private theorem fact1544 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact97 («conditional_rule.sum-t-d» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1545 : ¬(T1Space (sp27)) :=
  propLogic26 _ _ _ Shared02.fact1113 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1546 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact1115 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1547 : ¬(T2Space (sp27)) :=
  propLogic26 _ _ _ Shared02.fact1116 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1548 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
private theorem fact1549 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact1548 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1550 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact1549 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1551 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1550 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1552 : TopologyByExample.DSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1551 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1553 : TopologyByExample.DSpace (sp27) :=
  propLogic72 _ _ _ fact1552 Shared02.fact82 («conditional_rule.sum-d-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1554 : TopologyByExample.KCSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1550 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1555 : TopologyByExample.WellFilteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact1554 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1556 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic72 _ _ _ fact1555 Shared02.fact81 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1557 : TopologyByExample.SoberSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1550 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1558 : TopologyByExample.SoberSpace (sp27) :=
  propLogic72 _ _ _ fact1557 Shared02.fact80 («conditional_rule.sum-sober» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1559 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic26 _ _ _ Shared02.fact49 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1560 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact1548 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1561 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact1548 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1562 : AlexandrovDiscrete TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ _ fact1560 fact1561 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1563 : TopologyByExample.BSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact1562 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1564 : TopologyByExample.CSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact1563 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1565 : TopologyByExample.ScottTopologySpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic35 _ _ _ fact1564 fact1552 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1566 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic72 _ _ _ fact1565 Shared02.fact96 («conditional_rule.sum-scott» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1567 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact58 («conditional_rule.sum-b-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1568 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact57 («conditional_rule.sum-c-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1569 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact55 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1570 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h3268 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h3268
  have h3269 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h3268
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h3269
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h3268
    let h_infinite := h3269
    exact (Infinite.not_finite))
private theorem fact1571 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic7 _ _ _ fact1548 fact1570 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1572 : ¬(CompactSpace (sp27)) :=
  propLogic16 _ _ _ fact1571 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1573 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact56 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1574 : ¬(PrespectralSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact70 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1575 : TopologyByExample.CoherentSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1554 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1576 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic72 _ _ _ fact1575 Shared02.fact65 («conditional_rule.sum-coherent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1577 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic5 _ _ fact1571 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1578 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic16 _ _ _ fact1577 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1579 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1580 : ¬(Finite (sp27)) :=
  propLogic16 _ _ _ fact1570 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1581 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h3290 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h3290
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h3290
    exact (not_countable))
private theorem fact1582 : ¬(Countable (sp27)) :=
  propLogic16 _ _ _ fact1581 («conditional_rule.sum-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1583 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1549 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1584 : FirstCountableTopology (sp27) :=
  propLogic72 _ _ _ fact1583 Shared02.fact89 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1585 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact1548 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1586 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic36 _ _ _ fact1585 fact1581 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1587 : ¬(SecondCountableTopology (sp27)) :=
  propLogic16 _ _ _ fact1586 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1588 : ¬(BaireSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact1112 («conditional_rule.sum-baire» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1589 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact1585 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1590 : T0Space (sp27) :=
  propLogic72 _ _ _ fact1589 Shared02.fact42 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1591 : TopologyByExample.TDSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic4 _ _ Shared01.fact200 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1592 : TopologyByExample.DSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic4 _ _ Shared01.fact200 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1593 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic41 _ _ _ Shared01.fact196 Shared01.fact194 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1594 : ¬(TopologyByExample.SoberSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic41 _ _ _ Shared01.fact196 Shared01.fact194 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1595 : ¬(AlexandrovDiscrete TopologyByExample.CountableCoreExample.Point) :=
  propLogic0 _ _ Shared01.fact198 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1596 : ¬(SecondCountableTopology TopologyByExample.CountableCoreExample.Point) :=
  propLogic5 _ _ Shared01.fact198 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1597 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic110 _ _ _ _ Shared01.fact197 Shared01.fact196 fact1596 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1598 : ¬(TopologyByExample.CSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic7 _ _ _ Shared01.fact197 fact1596 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1599 : ¬(TopologyByExample.BSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic0 _ _ fact1598 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1600 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic5 _ _ Shared01.fact191 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1601 : PreirreducibleSpace TopologyByExample.CountableCoreExample.Point := inferInstance
private theorem fact1602 : LocallyConnectedSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic2 _ _ fact1601 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1603 : ¬(ZeroDimensionalSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic42 _ _ _ fact1602 fact1595 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1604 : ¬(Finite TopologyByExample.CountableCoreExample.Point) :=
  propLogic0 _ _ fact1596 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1605 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CountableCoreExample.Point := inferInstance
private theorem fact1606 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CountableCoreExample.Point) :=
  propLogic111 _ _ fact1605 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1607 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CountableCoreExample.Point)) :=
  propLogic60 _ _ _ _ Shared01.fact197 Shared01.fact200 fact1606 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.CountableCoreExample.Point)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1608 : Nonempty TopologyByExample.CountableCoreExample.Point := by
  have h3339 : Nonempty TopologyByExample.CountableCoreExample.Point := inferInstance
  exact h3339
private theorem fact1609 : ¬(BaireSpace TopologyByExample.CountableCoreExample.Point) :=
  have _h3340 : Nonempty TopologyByExample.CountableCoreExample.Point := condition1608
  propLogic0 _ _ fact1607 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1610 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic16 _ _ _ Shared01.fact1209 («conditional_rule.sum-t-d» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1611 : ¬(T1Space (sp0)) :=
  propLogic16 _ _ _ Shared01.fact1217 («conditional_rule.sum-t1» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1612 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic26 _ _ _ Shared01.fact199 («conditional_rule.sum-kc-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1613 : ¬(T2Space (sp0)) :=
  propLogic26 _ _ _ Shared01.fact202 («conditional_rule.sum-t2» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1614 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic16 _ _ _ Shared01.fact1204 («conditional_rule.sum-d-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1615 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic26 _ _ _ fact1593 («conditional_rule.sum-well-filtered» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1616 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic26 _ _ _ fact1594 («conditional_rule.sum-sober» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1617 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic26 _ _ _ fact1595 («conditional_rule.sum-alexandrov» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1618 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic26 _ _ _ fact1597 («conditional_rule.sum-scott» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1619 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic26 _ _ _ fact1599 («conditional_rule.sum-b-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1620 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic26 _ _ _ fact1598 («conditional_rule.sum-c-space» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1621 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic72 _ _ _ Shared01.fact1195 Shared01.fact196 («conditional_rule.sum-core-compact» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1622 : ¬(CompactSpace (sp0)) :=
  propLogic26 _ _ _ Shared01.fact193 («conditional_rule.sum-compact» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1623 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic26 _ _ _ Shared01.fact194 («conditional_rule.sum-locally-compact» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1624 : ¬(PrespectralSpace (sp0)) :=
  propLogic26 _ _ _ Shared01.fact195 («conditional_rule.sum-compact-open-basis» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1625 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic26 _ _ _ Shared01.fact191 («conditional_rule.sum-coherent» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1626 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic26 _ _ _ fact1600 («conditional_rule.sum-noetherian» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1627 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic26 _ _ _ fact1603 («conditional_rule.sum-zero-dimensional» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1628 : ¬(Finite (sp0)) :=
  propLogic26 _ _ _ fact1604 («conditional_rule.sum-finite» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1629 : Countable (sp0) :=
  propLogic72 _ _ _ Shared01.fact1198 Shared01.fact197 («conditional_rule.sum-countable» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1630 : ¬(FirstCountableTopology (sp0)) :=
  propLogic26 _ _ _ Shared01.fact198 («conditional_rule.sum-first-countable» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1631 : ¬(SecondCountableTopology (sp0)) :=
  propLogic26 _ _ _ fact1596 («conditional_rule.sum-second-countable» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1632 : ¬(BaireSpace (sp0)) :=
  propLogic26 _ _ _ fact1609 («conditional_rule.sum-baire» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1633 : T0Space (sp0) :=
  propLogic72 _ _ _ Shared01.fact1212 Shared01.fact201 («conditional_rule.sum-t0» (X := ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) (Y := (TopologyByExample.CountableCoreExample.Point)))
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
-- 10000000000101010000000: sum(plane, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (43009 : Nat).testBit i.val) :=
  Core.mk_realises 43009 (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true fact35) (dec_false fact36) (dec_true fact37) (dec_false fact38) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43009 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact47, realises91⟩
-- 10000000000111110000000: sum(either-or, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (63489 : Nat).testBit i.val) :=
  Core.mk_realises 63489 (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_true fact60) (dec_true fact61) (dec_true fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63489 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact71, realises115⟩
-- 10000000000111111000000: product(cofinite-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact925, Shared02.fact928, Shared02.fact918, Shared02.fact930, Shared02.fact912, Shared02.fact931, Shared02.fact924, Shared02.fact887, Shared02.fact922, Shared02.fact894, Shared02.fact897, Shared02.fact907, Shared02.fact902, Shared02.fact919, Shared02.fact904, Shared02.fact900, Shared02.fact899, Shared02.fact934, Shared02.fact915, Shared02.fact911, Shared02.fact916, Shared02.fact923, Shared02.fact896⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (129025 : Nat).testBit i.val) :=
  Core.mk_realises 129025 (dec_true Shared02.fact925) (dec_false Shared02.fact928) (dec_false Shared02.fact918) (dec_false Shared02.fact930) (dec_false Shared02.fact912) (dec_false Shared02.fact931) (dec_false Shared02.fact924) (dec_false Shared02.fact887) (dec_false Shared02.fact922) (dec_false Shared02.fact894) (dec_false Shared02.fact897) (dec_true Shared02.fact907) (dec_true Shared02.fact902) (dec_true Shared02.fact919) (dec_true Shared02.fact904) (dec_true Shared02.fact900) (dec_true Shared02.fact899) (dec_false Shared02.fact934) (dec_false Shared02.fact915) (dec_false Shared02.fact911) (dec_false Shared02.fact916) (dec_false Shared02.fact923) (dec_false Shared02.fact896)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129025 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact927, realises123⟩
-- 10001000000111111000000: open-extension(product(cofinite-naturals, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))))) := ⟨fact73, fact77, fact78, fact79, fact81, fact83, fact85, fact87, fact89, fact91, fact93, fact95, fact96, fact98, fact100, fact103, fact104, fact105, fact107, fact109, fact111, fact113, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) = (fun i ↦ (129041 : Nat).testBit i.val) :=
  Core.mk_realises 129041 (dec_true fact73) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_true fact81) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_true fact95) (dec_true fact96) (dec_true fact98) (dec_true fact100) (dec_true fact103) (dec_true fact104) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))), inferInstance, fact117, realises125⟩
-- 11001000000111111000000: product(cofinite-naturals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (T1Space ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)))) := ⟨fact72, fact118, fact119, fact120, fact80, fact82, fact84, fact86, fact88, fact90, fact92, fact94, fact121, fact97, fact99, fact102, fact101, fact122, fact106, fact108, fact110, fact112, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((CofiniteTopology ℕ) × (CofiniteTopology ℝ)) = (fun i ↦ (129043 : Nat).testBit i.val) :=
  Core.mk_realises 129043 (dec_true fact72) (dec_true fact118) (dec_false fact119) (dec_false fact120) (dec_true fact80) (dec_false fact82) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_true fact94) (dec_true fact121) (dec_true fact97) (dec_true fact99) (dec_true fact102) (dec_true fact101) (dec_false fact122) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (CofiniteTopology ℝ)), inferInstance, fact116, realises126⟩
-- 11001000000101100001000: sum(discrete-naturals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (TopologyByExample.TDSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (550931 : Nat).testBit i.val) :=
  Core.mk_realises 550931 (dec_true fact123) (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_true fact136) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (550931 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact146, realises160⟩
-- 11001000000101110001000: sum(discrete-naturals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (583699 : Nat).testBit i.val) :=
  Core.mk_realises 583699 (dec_true fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_true fact158) (dec_false fact159) (dec_true fact160) (dec_true fact161) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (583699 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact170, realises199⟩
-- 11001000000111110001000: sum(almost-disjoint-noetherian-nat, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) := ⟨fact173, fact174, fact175, fact176, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact186, fact188, fact191, fact195, fact197, fact199, fact200, fact201, fact203, fact204, fact205, fact206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))) = (fun i ↦ (587795 : Nat).testBit i.val) :=
  Core.mk_realises 587795 (dec_true fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_true fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact186) (dec_true fact188) (dec_true fact191) (dec_true fact195) (dec_true fact197) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587795 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))), inferInstance, fact208, realises204⟩
-- 00001000000101000000100: sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness229 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact209, fact210, fact211, fact212, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact222, fact226, fact228, fact230, fact232, fact234, fact235, fact236, fact238, fact240, fact242, fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises229 : Core.studyRow (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  Core.mk_realises 1058832 (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact222) (dec_false fact226) (dec_true fact228) (dec_false fact230) (dec_false fact232) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact238) (dec_true fact240) (dec_false fact242) (dec_false fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact245, realises229⟩
-- 00000000101101000000100: sum(real-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness234 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises234 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  Core.mk_realises 1060096 (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_true fact256) (dec_true fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow234 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact269, realises234⟩
-- 00000000101111000000100: open-extension(sum(real-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness242 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact270, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises242 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1064192 : Nat).testBit i.val) :=
  Core.mk_realises 1064192 (dec_false fact270) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_true fact282) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow242 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064192 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact295, realises242⟩
-- 00000000011101100000100: sum(nat-top-scott, sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness249 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact296, fact297, fact298, fact299, fact301, fact303, fact305, fact306, fact308, fact310, fact312, fact314, fact316, fact318, fact320, fact322, fact324, fact325, fact326, fact328, fact330, fact332, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises249 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  Core.mk_realises 1076736 (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact301) (dec_false fact303) (dec_false fact305) (dec_false fact306) (dec_false fact308) (dec_true fact310) (dec_true fact312) (dec_true fact314) (dec_false fact316) (dec_true fact318) (dec_true fact320) (dec_false fact322) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact328) (dec_true fact330) (dec_false fact332) (dec_false fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow249 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact336, realises249⟩
-- 10000001011101100000100: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness250 : (TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact338, fact339, fact340, fact341, fact300, fact302, fact304, fact343, fact307, fact309, fact311, fact313, fact315, fact317, fact319, fact321, fact323, fact344, fact345, fact327, fact329, fact331, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises250 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  Core.mk_realises 1076865 (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact300) (dec_false fact302) (dec_false fact304) (dec_true fact343) (dec_false fact307) (dec_true fact309) (dec_true fact311) (dec_true fact313) (dec_false fact315) (dec_true fact317) (dec_true fact319) (dec_false fact321) (dec_false fact323) (dec_false fact344) (dec_false fact345) (dec_false fact327) (dec_true fact329) (dec_false fact331) (dec_false fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow250 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact335, realises250⟩
-- 00000000111101100000100: sum(nat-top-scott, sum(nat-upper-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness251 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact346, fact347, fact348, fact349, fact351, fact353, fact355, fact356, fact358, fact360, fact362, fact364, fact366, fact368, fact370, fact372, fact374, fact375, fact376, fact378, fact380, fact382, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises251 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1076992 : Nat).testBit i.val) :=
  Core.mk_realises 1076992 (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact351) (dec_false fact353) (dec_false fact355) (dec_false fact356) (dec_true fact358) (dec_true fact360) (dec_true fact362) (dec_true fact364) (dec_false fact366) (dec_true fact368) (dec_true fact370) (dec_false fact372) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact378) (dec_true fact380) (dec_false fact382) (dec_false fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow251 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact386, realises251⟩
-- 10000001111101100000100: sum(nat-upper-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness252 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact387, fact388, fact389, fact390, fact350, fact352, fact354, fact391, fact357, fact359, fact361, fact363, fact365, fact367, fact369, fact371, fact373, fact392, fact393, fact377, fact379, fact381, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises252 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1077121 : Nat).testBit i.val) :=
  Core.mk_realises 1077121 (dec_true fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact350) (dec_false fact352) (dec_false fact354) (dec_true fact391) (dec_true fact357) (dec_true fact359) (dec_true fact361) (dec_true fact363) (dec_false fact365) (dec_true fact367) (dec_true fact369) (dec_false fact371) (dec_false fact373) (dec_false fact392) (dec_false fact393) (dec_false fact377) (dec_true fact379) (dec_false fact381) (dec_false fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow252 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1077121 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact385, realises252⟩
-- 00000000100101110000100: sum(discrete-reals, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness300 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises300 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  Core.mk_realises 1108224 (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_true fact405) (dec_false fact406) (dec_true fact407) (dec_true fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow300 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact417, realises300⟩
-- 00000000011101110000100: sum(nat-top-scott, sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness301 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact418, fact419, fact420, fact421, fact423, fact425, fact427, fact428, fact430, fact432, fact434, fact436, fact438, fact440, fact442, fact444, fact446, fact447, fact448, fact450, fact452, fact454, fact456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises301 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  Core.mk_realises 1109504 (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact423) (dec_false fact425) (dec_false fact427) (dec_false fact428) (dec_false fact430) (dec_true fact432) (dec_true fact434) (dec_true fact436) (dec_false fact438) (dec_true fact440) (dec_true fact442) (dec_true fact444) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact450) (dec_true fact452) (dec_false fact454) (dec_false fact456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow301 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact458, realises301⟩
-- 10000001011101110000100: sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness302 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact459, fact460, fact461, fact462, fact422, fact424, fact426, fact463, fact429, fact431, fact433, fact435, fact437, fact439, fact441, fact443, fact445, fact464, fact465, fact449, fact451, fact453, fact455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises302 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  Core.mk_realises 1109633 (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact422) (dec_false fact424) (dec_false fact426) (dec_true fact463) (dec_false fact429) (dec_true fact431) (dec_true fact433) (dec_true fact435) (dec_false fact437) (dec_true fact439) (dec_true fact441) (dec_true fact443) (dec_false fact445) (dec_false fact464) (dec_false fact465) (dec_false fact449) (dec_true fact451) (dec_false fact453) (dec_false fact455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow302 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact457, realises302⟩
-- 00000000111101110000100: sum(nat-top-scott, sum(discrete-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness303 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact466, fact467, fact468, fact469, fact471, fact473, fact475, fact476, fact478, fact480, fact482, fact484, fact486, fact488, fact490, fact492, fact494, fact495, fact496, fact498, fact500, fact502, fact504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises303 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  Core.mk_realises 1109760 (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact471) (dec_false fact473) (dec_false fact475) (dec_false fact476) (dec_true fact478) (dec_true fact480) (dec_true fact482) (dec_true fact484) (dec_false fact486) (dec_true fact488) (dec_true fact490) (dec_true fact492) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact498) (dec_true fact500) (dec_false fact502) (dec_false fact504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow303 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact506, realises303⟩
-- 10000001111101110000100: sum(discrete-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness304 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact507, fact508, fact509, fact510, fact470, fact472, fact474, fact511, fact477, fact479, fact481, fact483, fact485, fact487, fact489, fact491, fact493, fact512, fact513, fact497, fact499, fact501, fact503⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises304 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  Core.mk_realises 1109889 (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact470) (dec_false fact472) (dec_false fact474) (dec_true fact511) (dec_true fact477) (dec_true fact479) (dec_true fact481) (dec_true fact483) (dec_false fact485) (dec_true fact487) (dec_true fact489) (dec_true fact491) (dec_false fact493) (dec_false fact512) (dec_false fact513) (dec_false fact497) (dec_true fact499) (dec_false fact501) (dec_false fact503)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow304 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact505, realises304⟩
-- 11001000000101100000110: sum(cofinite-naturals, product(discrete-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness359 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact515, fact517, fact518, fact519, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact529, fact533, fact535, fact537, fact539, fact541, fact542, fact543, fact545, fact547, fact549, fact550⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises359 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  Core.mk_realises 3172371 (dec_true fact515) (dec_true fact517) (dec_false fact518) (dec_false fact519) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_true fact529) (dec_false fact533) (dec_true fact535) (dec_true fact537) (dec_false fact539) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact545) (dec_true fact547) (dec_true fact549) (dec_false fact550)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow359 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact552, realises359⟩
-- 11001000000101100001110: sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness438 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact554, fact556, fact557, fact558, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact568, fact570, fact572, fact574, fact576, fact578, fact579, fact580, fact582, fact584, fact586, fact587⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises438 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  Core.mk_realises 3696659 (dec_true fact554) (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_true fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_true fact568) (dec_false fact570) (dec_true fact572) (dec_true fact574) (dec_false fact576) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_true fact582) (dec_true fact584) (dec_true fact586) (dec_false fact587)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow438 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact589, realises438⟩
-- 11001000000101110001110: sum(cofinite-naturals, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness472 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) := ⟨fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises472 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (ℕ)) = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  Core.mk_realises 3729427 (dec_true fact590) (dec_true fact591) (dec_false fact592) (dec_false fact593) (dec_true fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_true fact601) (dec_false fact602) (dec_true fact603) (dec_true fact604) (dec_true fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_true fact609) (dec_true fact610) (dec_true fact611) (dec_false fact612)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow472 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (ℕ)), inferInstance, fact613, realises472⟩
-- 11001000000111110001110: sum(cofinite-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness482 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) := ⟨fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact637, fact640, fact641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises482 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  Core.mk_realises 3733523 (dec_true fact614) (dec_true fact615) (dec_false fact616) (dec_false fact617) (dec_true fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_true fact625) (dec_true fact626) (dec_true fact627) (dec_true fact628) (dec_true fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_true fact633) (dec_true fact637) (dec_true fact640) (dec_false fact641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow482 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact642, realises482⟩
-- 00000000000111111001110: sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness488 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises488 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  Core.mk_realises 3799040 (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_true fact654) (dec_true fact655) (dec_true fact656) (dec_true fact657) (dec_true fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661) (dec_true fact662) (dec_true fact663) (dec_true fact664) (dec_false fact665)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow488 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact666, realises488⟩
-- 10001000000101000000001: closed-extension(sum(plane, product(cofinite-reals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness529 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact668, fact672, fact673, fact674, fact676, fact678, fact680, fact682, fact684, fact686, fact688, fact690, fact692, fact694, fact696, fact698, fact700, fact701, fact703, fact705, fact707, fact709, fact710⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises529 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  Core.mk_realises 4204561 (dec_true fact668) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact676) (dec_false fact678) (dec_false fact680) (dec_false fact682) (dec_false fact684) (dec_false fact686) (dec_false fact688) (dec_true fact690) (dec_false fact692) (dec_true fact694) (dec_false fact696) (dec_false fact698) (dec_false fact700) (dec_false fact701) (dec_false fact703) (dec_false fact705) (dec_false fact707) (dec_false fact709) (dec_true fact710)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow529 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact712, realises529⟩
-- 11001000000101000000001: sum(plane, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness530 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact667, fact713, fact714, fact715, fact675, fact677, fact679, fact681, fact683, fact685, fact687, fact689, fact691, fact693, fact695, fact697, fact699, fact716, fact702, fact704, fact706, fact708, fact717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises530 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  Core.mk_realises 4204563 (dec_true fact667) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_true fact675) (dec_false fact677) (dec_false fact679) (dec_false fact681) (dec_false fact683) (dec_false fact685) (dec_false fact687) (dec_true fact689) (dec_false fact691) (dec_true fact693) (dec_false fact695) (dec_false fact697) (dec_false fact699) (dec_false fact716) (dec_false fact702) (dec_false fact704) (dec_false fact706) (dec_false fact708) (dec_true fact717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow530 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact711, realises530⟩
-- 10000000000111000000001: closed-extension(sum(telophase, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness540 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact718, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises540 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  Core.mk_realises 4208641 (dec_true fact718) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_true fact730) (dec_true fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_true fact741)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow540 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact742, realises540⟩
-- 00001000000111000000001: sum(telophase, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness541 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises541 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  Core.mk_realises 4208656 (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_true fact754) (dec_true fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_true fact765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow541 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact766, realises541⟩
-- 00001000000111100000001: sum(spec-reals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness567 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises567 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  Core.mk_realises 4225040 (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_true fact778) (dec_true fact779) (dec_true fact780) (dec_true fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_true fact789)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow567 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact790, realises567⟩
-- 10001000000111100000001: product(cofinite-reals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness568 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared01.fact662, Shared01.fact665, Shared01.fact657, Shared01.fact667, Shared01.fact654, Shared01.fact668, Shared01.fact659, fact792, fact793, fact794, fact795, Shared01.fact649, Shared01.fact645, Shared01.fact658, Shared01.fact647, Shared01.fact643, fact796, Shared01.fact671, fact797, Shared01.fact653, Shared01.fact655, fact798, Shared01.fact641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises568 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  Core.mk_realises 4225041 (dec_true Shared01.fact662) (dec_false Shared01.fact665) (dec_false Shared01.fact657) (dec_false Shared01.fact667) (dec_true Shared01.fact654) (dec_false Shared01.fact668) (dec_false Shared01.fact659) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true Shared01.fact649) (dec_true Shared01.fact645) (dec_true Shared01.fact658) (dec_true Shared01.fact647) (dec_false Shared01.fact643) (dec_false fact796) (dec_false Shared01.fact671) (dec_false fact797) (dec_false Shared01.fact653) (dec_false Shared01.fact655) (dec_false fact798) (dec_true Shared01.fact641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow568 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared01.fact663, realises568⟩
-- 11001000000111100000001: product(cofinite-reals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness569 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared01.fact626, Shared01.fact629, Shared01.fact616, Shared01.fact630, Shared01.fact612, Shared01.fact631, Shared01.fact624, Shared01.fact594, Shared01.fact619, Shared01.fact595, Shared01.fact598, Shared01.fact607, Shared01.fact601, Shared01.fact617, Shared01.fact604, Shared01.fact599, Shared01.fact618, Shared01.fact632, Shared01.fact613, Shared01.fact608, Shared01.fact615, Shared01.fact621, Shared01.fact597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises569 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  Core.mk_realises 4225043 (dec_true Shared01.fact626) (dec_true Shared01.fact629) (dec_false Shared01.fact616) (dec_false Shared01.fact630) (dec_true Shared01.fact612) (dec_false Shared01.fact631) (dec_false Shared01.fact624) (dec_false Shared01.fact594) (dec_false Shared01.fact619) (dec_false Shared01.fact595) (dec_false Shared01.fact598) (dec_true Shared01.fact607) (dec_true Shared01.fact601) (dec_true Shared01.fact617) (dec_true Shared01.fact604) (dec_false Shared01.fact599) (dec_false Shared01.fact618) (dec_false Shared01.fact632) (dec_false Shared01.fact613) (dec_false Shared01.fact608) (dec_false Shared01.fact615) (dec_false Shared01.fact621) (dec_true Shared01.fact597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow569 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact628, realises569⟩
-- 10000000000101010000001: closed-extension(sum(plane, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness610 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact799, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises610 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  Core.mk_realises 4237313 (dec_true fact799) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_false fact812) (dec_true fact813) (dec_false fact814) (dec_true fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow610 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact823, realises610⟩
-- 00001000000101010000001: sum(plane, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness611 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises611 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  Core.mk_realises 4237328 (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835) (dec_false fact836) (dec_true fact837) (dec_false fact838) (dec_true fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow611 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact847, realises611⟩
-- 10001000000101010000001: sum(plane, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness612 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact856, fact858, fact860, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact871, fact873, fact874, fact876, fact877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises612 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  Core.mk_realises 4237329 (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_false fact856) (dec_false fact858) (dec_false fact860) (dec_false fact862) (dec_true fact863) (dec_false fact864) (dec_true fact865) (dec_false fact866) (dec_true fact867) (dec_false fact868) (dec_false fact869) (dec_false fact871) (dec_false fact873) (dec_false fact874) (dec_false fact876) (dec_true fact877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow612 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact878, realises612⟩
-- 11001000000101010000001: sum(plane, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness613 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) := ⟨fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises613 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  Core.mk_realises 4237331 (dec_true fact879) (dec_true fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact890) (dec_false fact891) (dec_true fact892) (dec_false fact893) (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow613 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact902, realises613⟩
-- 10001000000111010000001: open-extension(sum(plane, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness625 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact903, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises625 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  Core.mk_realises 4241425 (dec_true fact903) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915) (dec_true fact916) (dec_true fact917) (dec_false fact918) (dec_true fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_true fact926)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow625 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))), inferInstance, fact927, realises625⟩
-- 10000000000111110000001: closed-extension(sum(either-or, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness648 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact928, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises648 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  Core.mk_realises 4257793 (dec_true fact928) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_true fact942) (dec_true fact943) (dec_true fact944) (dec_true fact945) (dec_true fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow648 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact954, realises648⟩
-- 00001000000111110000001: sum(either-or, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness649 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises649 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  Core.mk_realises 4257808 (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966) (dec_true fact967) (dec_true fact968) (dec_true fact969) (dec_true fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_true fact977)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow649 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact978, realises649⟩
-- 10001000000111110000001: sum(either-or, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness650 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises650 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  Core.mk_realises 4257809 (dec_true fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_true fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_true fact990) (dec_true fact991) (dec_true fact992) (dec_true fact993) (dec_true fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_true fact1001)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow650 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact1002, realises650⟩
-- 10000000000111111000001: closed-extension(product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness660 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1003, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises660 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  Core.mk_realises 4323329 (dec_true fact1003) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016) (dec_true fact1017) (dec_true fact1018) (dec_true fact1019) (dec_true fact1020) (dec_true fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow660 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1028, realises660⟩
-- 00001000000111111000001: product(cofinite-reals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness661 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) := ⟨Shared03.fact944, Shared03.fact947, Shared03.fact938, Shared03.fact948, Shared03.fact935, Shared03.fact949, Shared03.fact942, Shared03.fact916, Shared03.fact940, Shared03.fact917, Shared03.fact924, Shared03.fact931, Shared03.fact928, Shared03.fact939, Shared03.fact929, Shared03.fact926, Shared03.fact925, Shared03.fact950, Shared03.fact936, Shared03.fact932, Shared03.fact937, Shared03.fact941, Shared03.fact923⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises661 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  Core.mk_realises 4323344 (dec_false Shared03.fact944) (dec_false Shared03.fact947) (dec_false Shared03.fact938) (dec_false Shared03.fact948) (dec_true Shared03.fact935) (dec_false Shared03.fact949) (dec_false Shared03.fact942) (dec_false Shared03.fact916) (dec_false Shared03.fact940) (dec_false Shared03.fact917) (dec_false Shared03.fact924) (dec_true Shared03.fact931) (dec_true Shared03.fact928) (dec_true Shared03.fact939) (dec_true Shared03.fact929) (dec_true Shared03.fact926) (dec_true Shared03.fact925) (dec_false Shared03.fact950) (dec_false Shared03.fact936) (dec_false Shared03.fact932) (dec_false Shared03.fact937) (dec_false Shared03.fact941) (dec_true Shared03.fact923)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow661 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact945, realises661⟩
-- 10001000000111111000001: open-extension(cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness662 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) := ⟨Shared03.fact511, Shared03.fact513, Shared03.fact508, Shared03.fact514, Shared03.fact505, Shared03.fact515, Shared03.fact510, fact855, fact857, fact859, fact861, Shared03.fact504, fact1029, Shared03.fact509, Shared03.fact503, Shared03.fact502, fact1030, Shared03.fact516, fact870, fact872, Shared03.fact506, fact875, Shared03.fact501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises662 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  Core.mk_realises 4323345 (dec_true Shared03.fact511) (dec_false Shared03.fact513) (dec_false Shared03.fact508) (dec_false Shared03.fact514) (dec_true Shared03.fact505) (dec_false Shared03.fact515) (dec_false Shared03.fact510) (dec_false fact855) (dec_false fact857) (dec_false fact859) (dec_false fact861) (dec_true Shared03.fact504) (dec_true fact1029) (dec_true Shared03.fact509) (dec_true Shared03.fact503) (dec_true Shared03.fact502) (dec_true fact1030) (dec_false Shared03.fact516) (dec_false fact870) (dec_false fact872) (dec_false Shared03.fact506) (dec_false fact875) (dec_true Shared03.fact501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow662 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℝ)), inferInstance, Shared03.fact512, realises662⟩
-- 11001000000111111000001: cofinite-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness663 : (TopologyByExample.TDSpace (CofiniteTopology ℝ)) ∧ (T1Space (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℝ))) ∧ (¬(T2Space (CofiniteTopology ℝ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ)) ∧ (CompactSpace (CofiniteTopology ℝ)) ∧ (LocallyCompactSpace (CofiniteTopology ℝ)) ∧ (PrespectralSpace (CofiniteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℝ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℝ))) ∧ (¬(Finite (CofiniteTopology ℝ))) ∧ (¬(Countable (CofiniteTopology ℝ))) ∧ (¬(FirstCountableTopology (CofiniteTopology ℝ))) ∧ (¬(SecondCountableTopology (CofiniteTopology ℝ))) ∧ (BaireSpace (CofiniteTopology ℝ)) := ⟨Shared03.fact266, Shared03.fact247, Shared03.fact265, Shared03.fact269, Shared03.fact248, Shared03.fact249, Shared03.fact250, Shared03.fact246, Shared03.fact267, Shared03.fact252, Shared03.fact251, Shared03.fact259, Shared03.fact256, Shared03.fact258, Shared03.fact257, Shared03.fact255, Shared03.fact254, Shared03.fact271, Shared03.fact264, Shared03.fact262, Shared03.fact245, Shared03.fact263, Shared03.fact253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises663 : Core.studyRow (CofiniteTopology ℝ) = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  Core.mk_realises 4323347 (dec_true Shared03.fact266) (dec_true Shared03.fact247) (dec_false Shared03.fact265) (dec_false Shared03.fact269) (dec_true Shared03.fact248) (dec_false Shared03.fact249) (dec_false Shared03.fact250) (dec_false Shared03.fact246) (dec_false Shared03.fact267) (dec_false Shared03.fact252) (dec_false Shared03.fact251) (dec_true Shared03.fact259) (dec_true Shared03.fact256) (dec_true Shared03.fact258) (dec_true Shared03.fact257) (dec_true Shared03.fact255) (dec_true Shared03.fact254) (dec_false Shared03.fact271) (dec_false Shared03.fact264) (dec_false Shared03.fact262) (dec_false Shared03.fact245) (dec_false Shared03.fact263) (dec_true Shared03.fact253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow663 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℝ), inferInstance, Shared03.fact268, realises663⟩
-- 11111110000000010100001: cohen-modified-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness670 : (TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank) ∧ (T1Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank) ∧ (T2Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(CompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(PrespectralSpace TopologyByExample.CohenModifiedPlank)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(Finite TopologyByExample.CohenModifiedPlank)) ∧ (¬(Countable TopologyByExample.CohenModifiedPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (BaireSpace TopologyByExample.CohenModifiedPlank) := ⟨fact1033, fact1032, fact1034, fact1031, fact1035, fact1036, fact1037, fact1039, fact1040, fact1044, fact1043, fact1045, fact1046, fact1042, fact1047, fact1048, fact1049, fact1050, fact1052, fact1051, fact1038, fact1053, fact1055⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises670 : Core.studyRow (TopologyByExample.CohenModifiedPlank) = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  Core.mk_realises 4358271 (dec_true fact1033) (dec_true fact1032) (dec_true fact1034) (dec_true fact1031) (dec_true fact1035) (dec_true fact1036) (dec_true fact1037) (dec_false fact1039) (dec_false fact1040) (dec_false fact1044) (dec_false fact1043) (dec_false fact1045) (dec_false fact1046) (dec_false fact1042) (dec_false fact1047) (dec_true fact1048) (dec_false fact1049) (dec_true fact1050) (dec_false fact1052) (dec_false fact1051) (dec_false fact1038) (dec_false fact1053) (dec_true fact1055)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow670 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CohenModifiedPlank), inferInstance, fact1056, realises670⟩
-- 00001000000101000000101: closed-extension(sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness758 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1057, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises758 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  Core.mk_realises 5253136 (dec_false fact1057) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070) (dec_false fact1071) (dec_true fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_false fact1080) (dec_true fact1081)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow758 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1082, realises758⟩
-- 11001110000101000000101: product(telophase, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness762 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) := ⟨fact1083, fact1084, fact1085, fact1086, fact213, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact221, fact225, fact227, fact229, fact231, fact233, fact1093, fact1094, fact237, fact239, fact241, fact1095⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises762 : Core.studyRow ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  Core.mk_realises 5253235 (dec_true fact1083) (dec_true fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact213) (dec_true fact1087) (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact221) (dec_false fact225) (dec_true fact227) (dec_false fact229) (dec_false fact231) (dec_false fact233) (dec_false fact1093) (dec_false fact1094) (dec_false fact237) (dec_true fact239) (dec_false fact241) (dec_true fact1095)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow762 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)), inferInstance, fact244, realises762⟩
-- 00000000100101100000101: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness787 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1096, fact1098, fact1100, fact1102, fact1104, fact1106, fact1108, fact1109, fact1111, fact1112, fact1113, fact1115, fact1117, fact1119, fact1121, fact1123, fact1125, fact1127, fact1129, fact1131, fact1133, fact1135, fact1137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises787 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  Core.mk_realises 5269760 (dec_false fact1096) (dec_false fact1098) (dec_false fact1100) (dec_false fact1102) (dec_false fact1104) (dec_false fact1106) (dec_false fact1108) (dec_false fact1109) (dec_true fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1115) (dec_false fact1117) (dec_true fact1119) (dec_true fact1121) (dec_false fact1123) (dec_false fact1125) (dec_false fact1127) (dec_false fact1129) (dec_false fact1131) (dec_true fact1133) (dec_false fact1135) (dec_true fact1137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow787 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1139, realises787⟩
-- 00000000011101100000101: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness789 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises789 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  Core.mk_realises 5271040 (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_true fact1150) (dec_true fact1151) (dec_false fact1152) (dec_true fact1153) (dec_true fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1161) (dec_true fact1162)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow789 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1163, realises789⟩
-- 10000001011101100000101: sum(discrete-reals, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness790 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises790 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  Core.mk_realises 5271169 (dec_true fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_true fact1173) (dec_true fact1174) (dec_true fact1175) (dec_false fact1176) (dec_true fact1177) (dec_true fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184) (dec_false fact1185) (dec_true fact1186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow790 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1187, realises790⟩
-- 00000000111101100000101: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness791 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1198, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises791 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  Core.mk_realises 5271296 (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_true fact1198) (dec_true fact1200) (dec_true fact1201) (dec_false fact1202) (dec_true fact1203) (dec_true fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_true fact1210) (dec_false fact1211) (dec_true fact1212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow791 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1213, realises791⟩
-- 00001110111101100000101: sum(nat-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness792 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises792 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  Core.mk_realises 5271408 (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_true fact1218) (dec_true fact1219) (dec_true fact1220) (dec_false fact1221) (dec_true fact1222) (dec_true fact1223) (dec_true fact1224) (dec_true fact1225) (dec_false fact1226) (dec_true fact1227) (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234) (dec_false fact1235) (dec_true fact1236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow792 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1237, realises792⟩
-- 10000001111101100000101: sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness793 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1238, fact1097, fact1099, fact1101, fact1103, fact1105, fact1107, fact1239, fact1110, fact1197, fact1199, fact1114, fact1116, fact1118, fact1120, fact1122, fact1124, fact1126, fact1128, fact1130, fact1132, fact1134, fact1136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises793 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  Core.mk_realises 5271425 (dec_true fact1238) (dec_false fact1097) (dec_false fact1099) (dec_false fact1101) (dec_false fact1103) (dec_false fact1105) (dec_false fact1107) (dec_true fact1239) (dec_true fact1110) (dec_true fact1197) (dec_true fact1199) (dec_true fact1114) (dec_false fact1116) (dec_true fact1118) (dec_true fact1120) (dec_false fact1122) (dec_false fact1124) (dec_false fact1126) (dec_false fact1128) (dec_false fact1130) (dec_true fact1132) (dec_false fact1134) (dec_true fact1136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow793 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1138, realises793⟩
-- 10001111111101100000101: product(poset-two-zeros, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness794 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) := ⟨fact337, Shared02.fact988, Shared02.fact976, Shared02.fact990, Shared03.fact1304, Shared02.fact992, Shared02.fact982, fact342, Shared03.fact1305, Shared02.fact955, Shared03.fact1300, Shared02.fact972, Shared02.fact965, Shared02.fact977, Shared02.fact968, Shared03.fact1285, Shared02.fact979, Shared02.fact996, Shared02.fact974, Shared02.fact973, Shared03.fact1292, Shared03.fact1311, Shared02.fact962⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises794 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  Core.mk_realises 5271537 (dec_true fact337) (dec_false Shared02.fact988) (dec_false Shared02.fact976) (dec_false Shared02.fact990) (dec_true Shared03.fact1304) (dec_true Shared02.fact992) (dec_true Shared02.fact982) (dec_true fact342) (dec_true Shared03.fact1305) (dec_true Shared02.fact955) (dec_true Shared03.fact1300) (dec_true Shared02.fact972) (dec_false Shared02.fact965) (dec_true Shared02.fact977) (dec_true Shared02.fact968) (dec_false Shared03.fact1285) (dec_false Shared02.fact979) (dec_false Shared02.fact996) (dec_false Shared02.fact974) (dec_false Shared02.fact973) (dec_true Shared03.fact1292) (dec_false Shared03.fact1311) (dec_true Shared02.fact962)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow794 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)), inferInstance, Shared03.fact1316, realises794⟩
-- 00000000100101110000101: sum(discrete-reals, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness855 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises855 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  Core.mk_realises 5302528 (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251) (dec_false fact1252) (dec_true fact1253) (dec_true fact1254) (dec_true fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_true fact1260) (dec_false fact1261) (dec_true fact1262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow855 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1263, realises855⟩
-- 00001110100101110000101: sum(discrete-reals, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness856 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared01.fact884, Shared01.fact887, Shared01.fact878, Shared01.fact889, fact1264, fact1265, fact1266, Shared01.fact858, Shared01.fact882, Shared01.fact861, Shared01.fact864, Shared01.fact870, Shared01.fact865, Shared01.fact879, fact1267, fact1268, Shared01.fact880, Shared01.fact892, Shared01.fact872, Shared01.fact871, Shared01.fact875, Shared01.fact883, Shared01.fact863⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises856 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  Core.mk_realises 5302640 (dec_false Shared01.fact884) (dec_false Shared01.fact887) (dec_false Shared01.fact878) (dec_false Shared01.fact889) (dec_true fact1264) (dec_true fact1265) (dec_true fact1266) (dec_false Shared01.fact858) (dec_true Shared01.fact882) (dec_false Shared01.fact861) (dec_false Shared01.fact864) (dec_true Shared01.fact870) (dec_false Shared01.fact865) (dec_true Shared01.fact879) (dec_true fact1267) (dec_true fact1268) (dec_false Shared01.fact880) (dec_false Shared01.fact892) (dec_false Shared01.fact872) (dec_false Shared01.fact871) (dec_true Shared01.fact875) (dec_false Shared01.fact883) (dec_true Shared01.fact863)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow856 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared01.fact885, realises856⟩
-- 00000000011101110000101: sum(discrete-reals, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness857 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises857 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  Core.mk_realises 5303808 (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_true fact1279) (dec_true fact1280) (dec_false fact1281) (dec_true fact1282) (dec_true fact1283) (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_false fact1290) (dec_true fact1291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow857 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1292, realises857⟩
-- 10000001011101110000101: sum(discrete-reals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness858 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises858 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  Core.mk_realises 5303937 (dec_true fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_false fact1301) (dec_true fact1302) (dec_true fact1303) (dec_true fact1304) (dec_false fact1305) (dec_true fact1306) (dec_true fact1307) (dec_true fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_false fact1314) (dec_true fact1315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow858 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1316, realises858⟩
-- 00000000111101110000101: sum(nat-top-scott, sum(discrete-reals, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness859 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1327, fact1329, fact1330, fact1331, fact1332, fact1334, fact1336, fact1337, fact1338, fact1339, fact1340, fact1342, fact1343, fact1344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises859 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  Core.mk_realises 5304064 (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_true fact1325) (dec_true fact1327) (dec_true fact1329) (dec_true fact1330) (dec_false fact1331) (dec_true fact1332) (dec_true fact1334) (dec_true fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_true fact1342) (dec_false fact1343) (dec_true fact1344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow859 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1345, realises859⟩
-- 00001110111101110000101: sum(nat-top-scott, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness860 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises860 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  Core.mk_realises 5304176 (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_true fact1350) (dec_true fact1351) (dec_true fact1352) (dec_false fact1353) (dec_true fact1354) (dec_true fact1355) (dec_true fact1356) (dec_true fact1357) (dec_false fact1358) (dec_true fact1359) (dec_true fact1360) (dec_true fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_true fact1366) (dec_false fact1367) (dec_true fact1368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow860 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1369, realises860⟩
-- 10000001111101110000101: sum(discrete-reals, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness861 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1370, Shared00.fact1024, Shared00.fact999, Shared00.fact1026, Shared00.fact994, Shared00.fact1027, Shared00.fact1020, fact1371, Shared00.fact1013, fact1326, fact1328, Shared00.fact990, Shared00.fact981, Shared00.fact1000, fact1333, fact1335, Shared00.fact1002, Shared00.fact1030, Shared00.fact995, Shared00.fact992, fact1341, Shared00.fact1016, Shared00.fact978⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises861 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  Core.mk_realises 5304193 (dec_true fact1370) (dec_false Shared00.fact1024) (dec_false Shared00.fact999) (dec_false Shared00.fact1026) (dec_false Shared00.fact994) (dec_false Shared00.fact1027) (dec_false Shared00.fact1020) (dec_true fact1371) (dec_true Shared00.fact1013) (dec_true fact1326) (dec_true fact1328) (dec_true Shared00.fact990) (dec_false Shared00.fact981) (dec_true Shared00.fact1000) (dec_true fact1333) (dec_true fact1335) (dec_false Shared00.fact1002) (dec_false Shared00.fact1030) (dec_false Shared00.fact995) (dec_false Shared00.fact992) (dec_true fact1341) (dec_false Shared00.fact1016) (dec_true Shared00.fact978)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow861 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared00.fact1022, realises861⟩
-- 11111111111101110100101: discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness886 : (TopologyByExample.TDSpace (WithDiscreteTopology ℝ)) ∧ (T1Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (WithDiscreteTopology ℝ)) ∧ (T2Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (WithDiscreteTopology ℝ)) ∧ (AlexandrovDiscrete (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.BSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ)) ∧ (¬(CompactSpace (WithDiscreteTopology ℝ))) ∧ (LocallyCompactSpace (WithDiscreteTopology ℝ)) ∧ (PrespectralSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) ∧ (¬(Finite (WithDiscreteTopology ℝ))) ∧ (¬(Countable (WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (WithDiscreteTopology ℝ))) ∧ (BaireSpace (WithDiscreteTopology ℝ)) := ⟨Shared01.fact232, Shared03.fact1302, Shared02.fact960, Shared03.fact1301, Shared03.fact1303, Shared02.fact961, Shared02.fact981, Shared03.fact1297, Shared02.fact1285, Shared03.fact1298, Shared03.fact1299, Shared02.fact971, Shared02.fact964, Shared02.fact959, Shared02.fact967, Shared02.fact1275, Shared02.fact978, Shared03.fact1296, Shared02.fact963, Shared03.fact1309, Shared03.fact1291, Shared03.fact1310, Shared02.fact1269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises886 : Core.studyRow (WithDiscreteTopology ℝ) = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  Core.mk_realises 5435391 (dec_true Shared01.fact232) (dec_true Shared03.fact1302) (dec_true Shared02.fact960) (dec_true Shared03.fact1301) (dec_true Shared03.fact1303) (dec_true Shared02.fact961) (dec_true Shared02.fact981) (dec_true Shared03.fact1297) (dec_true Shared02.fact1285) (dec_true Shared03.fact1298) (dec_true Shared03.fact1299) (dec_true Shared02.fact971) (dec_false Shared02.fact964) (dec_true Shared02.fact959) (dec_true Shared02.fact967) (dec_true Shared02.fact1275) (dec_false Shared02.fact978) (dec_true Shared03.fact1296) (dec_false Shared02.fact963) (dec_false Shared03.fact1309) (dec_true Shared03.fact1291) (dec_false Shared03.fact1310) (dec_true Shared02.fact1269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow886 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  ⟨(WithDiscreteTopology ℝ), inferInstance, Shared03.fact1315, realises886⟩
-- 11001110000101100000111: product(discrete-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness933 : (TopologyByExample.TDSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact514, fact516, fact1372, fact1373, fact520, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact528, fact532, fact534, fact536, fact538, fact540, fact1380, fact1381, fact544, fact546, fact548, fact1382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises933 : Core.studyRow ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  Core.mk_realises 7366771 (dec_true fact514) (dec_true fact516) (dec_false fact1372) (dec_false fact1373) (dec_true fact520) (dec_true fact1374) (dec_true fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_true fact528) (dec_false fact532) (dec_true fact534) (dec_true fact536) (dec_false fact538) (dec_false fact540) (dec_false fact1380) (dec_false fact1381) (dec_false fact544) (dec_true fact546) (dec_true fact548) (dec_true fact1382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow933 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact551, realises933⟩
-- 10001000000101100001111: closed-extension(sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1031 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact1383, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1031 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  Core.mk_realises 7890961 (dec_true fact1383) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_true fact1395) (dec_false fact1396) (dec_true fact1397) (dec_true fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_true fact1403) (dec_true fact1404) (dec_true fact1405) (dec_true fact1406)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1031 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))), inferInstance, fact1407, realises1031⟩
-- 11001110000101100001111: sum(discrete-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1034 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact553, fact555, fact1408, fact1409, fact559, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact567, fact569, fact571, fact573, fact575, fact577, fact1416, fact1417, fact581, fact583, fact585, fact1418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1034 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  Core.mk_realises 7891059 (dec_true fact553) (dec_true fact555) (dec_false fact1408) (dec_false fact1409) (dec_true fact559) (dec_true fact1410) (dec_true fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact567) (dec_false fact569) (dec_true fact571) (dec_true fact573) (dec_false fact575) (dec_false fact577) (dec_false fact1416) (dec_false fact1417) (dec_true fact581) (dec_true fact583) (dec_true fact585) (dec_true fact1418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1034 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact588, realises1034⟩
-- 10001110000101110001111: sum(khalimsky-line, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1076 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) := ⟨fact1419, fact1420, fact1421, fact1422, fact1423, fact1425, fact1426, fact1429, fact1431, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1076 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))) = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  Core.mk_realises 7923825 (dec_true fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_true fact1425) (dec_true fact1426) (dec_false fact1429) (dec_false fact1431) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_false fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true fact1444) (dec_true fact1445) (dec_true fact1446) (dec_true fact1448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1076 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))), inferInstance, fact1449, realises1076⟩
-- 10001110000111110001111: open-extension(one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1090 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) := ⟨fact1450, fact1460, fact1468, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1469, fact1483, fact1461, fact1484, fact1485, fact1467, fact1458, fact1470, fact1486, fact1487, fact1488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1090 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint (ℕ))) = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  Core.mk_realises 7927921 (dec_true fact1450) (dec_false fact1460) (dec_false fact1468) (dec_false fact1474) (dec_true fact1475) (dec_true fact1476) (dec_true fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_true fact1469) (dec_true fact1483) (dec_true fact1461) (dec_true fact1484) (dec_false fact1485) (dec_false fact1467) (dec_false fact1458) (dec_true fact1470) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1090 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint (ℕ))), inferInstance, fact1489, realises1090⟩
-- 00000000000111111001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1099 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1490, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1099 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  Core.mk_realises 7993344 (dec_false fact1490) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_true fact1503) (dec_true fact1504) (dec_true fact1505) (dec_true fact1506) (dec_true fact1507) (dec_true fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513) (dec_true fact1514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1099 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1515, realises1099⟩
-- 11111110000101110101111: sum(discrete-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1112 : (TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T2Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(Finite ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((ℕ) ⊕ (OnePoint (ℕ)))) := ⟨fact1516, fact1517, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1112 : Core.studyRow ((ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  Core.mk_realises 8054911 (dec_true fact1516) (dec_true fact1517) (dec_true fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_true fact1528) (dec_false fact1529) (dec_true fact1530) (dec_true fact1531) (dec_true fact1532) (dec_false fact1533) (dec_true fact1534) (dec_false fact1535) (dec_true fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact1540, realises1112⟩
-- 11111111111101110101111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1113 : (TopologyByExample.TDSpace ℕ) ∧ (T1Space ℕ) ∧ (TopologyByExample.KCSpace ℕ) ∧ (T2Space ℕ) ∧ (TopologyByExample.DSpace ℕ) ∧ (TopologyByExample.WellFilteredSpace ℕ) ∧ (TopologyByExample.SoberSpace ℕ) ∧ (AlexandrovDiscrete ℕ) ∧ (TopologyByExample.ScottTopologySpace ℕ) ∧ (TopologyByExample.BSpace ℕ) ∧ (TopologyByExample.CSpace ℕ) ∧ (TopologyByExample.CoreCompactSpace ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (PrespectralSpace ℕ) ∧ (TopologyByExample.CoherentSpace ℕ) ∧ (¬(TopologicalSpace.NoetherianSpace ℕ)) ∧ (ZeroDimensionalSpace ℕ) ∧ (¬(Finite ℕ)) ∧ (Countable ℕ) ∧ (FirstCountableTopology ℕ) ∧ (SecondCountableTopology ℕ) ∧ (BaireSpace ℕ) := ⟨Shared03.fact1013, Shared00.fact199, Shared02.fact1223, Shared03.fact976, Shared00.fact200, Shared00.fact208, Shared00.fact205, Shared03.fact1012, fact1543, fact1541, fact1542, Shared03.fact993, Shared03.fact982, Shared03.fact987, Shared03.fact988, Shared00.fact189, Shared00.fact203, Shared03.fact984, Shared03.fact981, Shared02.fact1234, Shared03.fact999, Shared03.fact998, Shared03.fact967⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1113 : Core.studyRow (ℕ) = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  Core.mk_realises 8056831 (dec_true Shared03.fact1013) (dec_true Shared00.fact199) (dec_true Shared02.fact1223) (dec_true Shared03.fact976) (dec_true Shared00.fact200) (dec_true Shared00.fact208) (dec_true Shared00.fact205) (dec_true Shared03.fact1012) (dec_true fact1543) (dec_true fact1541) (dec_true fact1542) (dec_true Shared03.fact993) (dec_false Shared03.fact982) (dec_true Shared03.fact987) (dec_true Shared03.fact988) (dec_true Shared00.fact189) (dec_false Shared00.fact203) (dec_true Shared03.fact984) (dec_false Shared03.fact981) (dec_true Shared02.fact1234) (dec_true Shared03.fact999) (dec_true Shared03.fact998) (dec_true Shared03.fact967)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared03.fact1011, realises1113⟩
-- 11111110000111110101111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1114 : (TopologyByExample.TDSpace (OnePoint (ℕ))) ∧ (T1Space (OnePoint (ℕ))) ∧ (TopologyByExample.KCSpace (OnePoint (ℕ))) ∧ (T2Space (OnePoint (ℕ))) ∧ (TopologyByExample.DSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (ℕ))) ∧ (TopologyByExample.SoberSpace (OnePoint (ℕ))) ∧ (¬(AlexandrovDiscrete (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint (ℕ))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (PrespectralSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CoherentSpace (OnePoint (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (SecondCountableTopology (OnePoint (ℕ))) ∧ (BaireSpace (OnePoint (ℕ))) := ⟨fact172, fact171, fact1518, fact1462, fact177, fact1424, fact189, fact1428, fact1430, fact1433, fact1432, fact185, fact187, fact190, fact194, fact196, fact198, fact193, fact1457, fact202, fact636, fact639, fact1447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1114 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  Core.mk_realises 8059007 (dec_true fact172) (dec_true fact171) (dec_true fact1518) (dec_true fact1462) (dec_true fact177) (dec_true fact1424) (dec_true fact189) (dec_false fact1428) (dec_false fact1430) (dec_false fact1433) (dec_false fact1432) (dec_true fact185) (dec_true fact187) (dec_true fact190) (dec_true fact194) (dec_true fact196) (dec_false fact198) (dec_true fact193) (dec_false fact1457) (dec_true fact202) (dec_true fact636) (dec_true fact639) (dec_true fact1447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, fact207, realises1114⟩
-- 00001110100000010000100: sum(discrete-ordinal-limit-successors, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1140 : (¬(TopologyByExample.TDSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1544, fact1545, fact1546, fact1547, fact1553, fact1556, fact1558, fact1559, fact1566, fact1567, fact1568, fact1569, fact1572, fact1573, fact1574, fact1576, fact1578, fact1579, fact1580, fact1582, fact1584, fact1587, fact1588⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1140 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (1081712 : Nat).testBit i.val) :=
  Core.mk_realises 1081712 (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_true fact1553) (dec_true fact1556) (dec_true fact1558) (dec_false fact1559) (dec_true fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1576) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1582) (dec_true fact1584) (dec_false fact1587) (dec_false fact1588)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1590, realises1140⟩
-- 11001000000100000001000: countable-branch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1189 : (TopologyByExample.TDSpace TopologyByExample.CountableCoreExample.Point) ∧ (T1Space TopologyByExample.CountableCoreExample.Point) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(T2Space TopologyByExample.CountableCoreExample.Point)) ∧ (TopologyByExample.DSpace TopologyByExample.CountableCoreExample.Point) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(AlexandrovDiscrete TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CountableCoreExample.Point)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point) ∧ (¬(CompactSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(LocallyCompactSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(PrespectralSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CountableCoreExample.Point)) ∧ (¬(Finite TopologyByExample.CountableCoreExample.Point)) ∧ (Countable TopologyByExample.CountableCoreExample.Point) ∧ (¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point)) ∧ (¬(SecondCountableTopology TopologyByExample.CountableCoreExample.Point)) ∧ (¬(BaireSpace TopologyByExample.CountableCoreExample.Point)) := ⟨fact1591, Shared01.fact200, Shared01.fact199, Shared01.fact202, fact1592, fact1593, fact1594, fact1595, fact1597, fact1599, fact1598, Shared01.fact196, Shared01.fact193, Shared01.fact194, Shared01.fact195, Shared01.fact191, fact1600, fact1603, fact1604, Shared01.fact197, Shared01.fact198, fact1596, fact1609⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1189 : Core.studyRow (TopologyByExample.CountableCoreExample.Point) = (fun i ↦ (526355 : Nat).testBit i.val) :=
  Core.mk_realises 526355 (dec_true fact1591) (dec_true Shared01.fact200) (dec_false Shared01.fact199) (dec_false Shared01.fact202) (dec_true fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1597) (dec_false fact1599) (dec_false fact1598) (dec_true Shared01.fact196) (dec_false Shared01.fact193) (dec_false Shared01.fact194) (dec_false Shared01.fact195) (dec_false Shared01.fact191) (dec_false fact1600) (dec_false fact1603) (dec_false fact1604) (dec_true Shared01.fact197) (dec_false Shared01.fact198) (dec_false fact1596) (dec_false fact1609)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526355 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CountableCoreExample.Point), inferInstance, Shared01.fact201, realises1189⟩
-- 00000000000100000001000: sum(sum(sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat), poset-two-zeros), countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1192 : (¬(TopologyByExample.TDSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (Countable (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point))) ∧ (¬(FirstCountableTopology (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)))) := ⟨fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1192 : Core.studyRow (((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (526336 : Nat).testBit i.val) :=
  Core.mk_realises 526336 (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_true fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526336 : Nat).testBit i.val) :=
  ⟨(((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) ⊕ (TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1633, realises1192⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
