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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CocountableReals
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
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.PosetTwoZeros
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
public import TopologyByExample.Theorems.CocountableTopology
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
import TopologyByExample.Theorems.DomainTheorySeedValues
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp2 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp3 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp4 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp5 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp7 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp8 := (TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp9 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp10 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp11 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp13 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp14 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp15 := (TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp18 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp20 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))
private noncomputable abbrev sp22 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp27 := (ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp30 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp31 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev sp32 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp33 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp34 := (WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp37 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp39 := (CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp40 := (CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp41 := (CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp42 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp43 := (CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp44 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp45 := (TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp46 := (TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp47 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp48 := (CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp49 := (CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp50 := (CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp51 := TopologyByExample.ClosedExtension (CofiniteTopology ℕ)
private noncomputable abbrev sp52 := (ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp53 := (TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp54 := (ℕ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension (OnePoint (ℕ))
private noncomputable abbrev sp56 := (CofiniteTopology ℕ) × (CofiniteTopology ℝ)
private noncomputable abbrev sp57 := (ℕ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp58 := TopologyByExample.CocountableTopology ℝ
private noncomputable abbrev sp59 := (CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp60 := (CofiniteTopology ℕ) ⊕ (ℕ)
private theorem fact0 : TopologyByExample.TDSpace (sp29) :=
  propLogic83 _ _ _ Shared01.fact730 Shared01.fact593 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact1 : ¬(T1Space (sp29)) :=
  propLogic84 _ _ _ Shared01.fact597 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic84 _ _ _ Shared01.fact586 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact3 : ¬(T2Space (sp29)) :=
  propLogic84 _ _ _ Shared01.fact599 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic84 _ _ _ Shared01.fact580 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic84 _ _ _ Shared01.fact600 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic84 _ _ _ Shared01.fact592 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic84 _ _ _ Shared01.fact555 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic84 _ _ _ Shared01.fact590 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic84 _ _ _ Shared01.fact562 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic84 _ _ _ Shared01.fact564 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact11 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic83 _ _ _ Shared01.fact739 Shared01.fact574 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact12 : CompactSpace (sp29) :=
  propLogic83 _ _ _ Shared01.fact735 Shared01.fact569 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact13 : LocallyCompactSpace (sp29) :=
  propLogic83 _ _ _ Shared01.fact738 Shared01.fact587 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact14 : ¬(PrespectralSpace (sp29)) :=
  propLogic82 _ _ _ Shared01.fact722 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic82 _ _ _ Shared02.fact674 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic82 _ _ _ Shared01.fact1052 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic84 _ _ _ Shared01.fact603 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact18 : ¬(Finite (sp29)) :=
  propLogic84 _ _ _ Shared01.fact583 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact19 : ¬(Countable (sp29)) :=
  propLogic84 _ _ _ Shared01.fact578 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact20 : ¬(FirstCountableTopology (sp29)) :=
  propLogic84 _ _ _ Shared01.fact584 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact21 : ¬(SecondCountableTopology (sp29)) :=
  propLogic84 _ _ _ Shared01.fact591 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact22 : ¬(BaireSpace (sp29)) :=
  propLogic84 _ _ _ Shared01.fact563 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact23 : T0Space (sp29) :=
  propLogic83 _ _ _ Shared02.fact687 Shared01.fact595 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp49)))
private theorem fact24 : TopologyByExample.TDSpace (sp10) :=
  propLogic83 _ _ _ Shared01.fact204 Shared01.fact593 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact25 : ¬(T1Space (sp10)) :=
  propLogic82 _ _ _ Shared01.fact206 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic82 _ _ _ Shared01.fact190 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact27 : ¬(T2Space (sp10)) :=
  propLogic82 _ _ _ Shared01.fact208 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact28 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic84 _ _ _ Shared01.fact580 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic84 _ _ _ Shared01.fact600 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic84 _ _ _ Shared01.fact592 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact31 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic84 _ _ _ Shared01.fact555 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic84 _ _ _ Shared01.fact590 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic84 _ _ _ Shared01.fact562 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic84 _ _ _ Shared01.fact564 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact35 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic83 _ _ _ Shared01.fact178 Shared01.fact574 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact36 : CompactSpace (sp10) :=
  propLogic83 _ _ _ Shared01.fact169 Shared01.fact569 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact37 : LocallyCompactSpace (sp10) :=
  propLogic83 _ _ _ Shared01.fact191 Shared01.fact587 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact38 : PrespectralSpace (sp10) :=
  propLogic83 _ _ _ Shared01.fact173 Shared01.fact571 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact39 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic83 _ _ _ Shared01.fact167 Shared01.fact567 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic82 _ _ _ Shared01.fact182 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic82 _ _ _ Shared01.fact219 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact42 : ¬(Finite (sp10)) :=
  propLogic82 _ _ _ Shared01.fact183 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact43 : ¬(Countable (sp10)) :=
  propLogic82 _ _ _ Shared01.fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact44 : ¬(FirstCountableTopology (sp10)) :=
  propLogic84 _ _ _ Shared01.fact584 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact45 : ¬(SecondCountableTopology (sp10)) :=
  propLogic82 _ _ _ Shared01.fact197 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact46 : ¬(BaireSpace (sp10)) :=
  propLogic84 _ _ _ Shared01.fact563 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact47 : T0Space (sp10) :=
  propLogic83 _ _ _ Shared01.fact205 Shared01.fact595 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp49)))
private theorem fact48 : TopologyByExample.TDSpace (sp56) :=
  propLogic49 _ _ _ Shared03.fact514 Shared03.fact558 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact49 : TopologyByExample.TDSpace (sp35) :=
  propLogic20 _ _ fact48 («conditional_rule.open-extension-t-d» (X := (sp56)))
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
private theorem condition52 : Nonempty (sp56) := by
  have h105 : Nonempty (CofiniteTopology ℕ) := condition50
  let : Nonempty (CofiniteTopology ℕ) := h105
  have h110 : Nonempty (CofiniteTopology ℝ) := condition51
  let : Nonempty (CofiniteTopology ℝ) := h110
  have h102 : Nonempty (sp56) := inferInstance
  exact h102
private theorem fact53 : ¬(T1Space (sp35)) :=
  have _h111 : Nonempty (sp56) := condition52
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h114 : Nonempty (sp56) := condition52
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact55 : ¬(T2Space (sp35)) :=
  have _h117 : Nonempty (sp56) := condition52
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact56 : TopologyByExample.DSpace (sp56) :=
  propLogic49 _ _ _ Shared03.fact493 Shared03.fact544 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact57 : TopologyByExample.DSpace (sp35) :=
  propLogic20 _ _ fact56 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact58 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  have _h125 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h126 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic53 _ _ _ _ _ Shared03.fact511 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact59 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic19 _ _ fact58 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact60 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  have _h131 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h132 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic50 _ _ _ Shared03.fact512 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact61 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic19 _ _ fact60 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact62 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h137 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h138 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic50 _ _ _ Shared03.fact760 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic19 _ _ fact62 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h143 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h144 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic53 _ _ _ _ _ Shared03.fact802 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact65 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic19 _ _ fact64 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact66 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h149 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h150 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic50 _ _ _ Shared03.fact763 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic19 _ _ fact66 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h155 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h156 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic50 _ _ _ Shared03.fact762 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact69 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic19 _ _ fact68 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact70 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic49 _ _ _ Shared03.fact487 Shared03.fact540 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact71 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic20 _ _ fact70 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact72 : CompactSpace (sp35) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact73 : LocallyCompactSpace (sp56) :=
  propLogic49 _ _ _ Shared03.fact486 Shared03.fact539 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact74 : LocallyCompactSpace (sp35) :=
  propLogic20 _ _ fact73 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact75 : PrespectralSpace (sp56) :=
  propLogic49 _ _ _ Shared03.fact483 Shared03.fact537 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact76 : PrespectralSpace (sp35) :=
  propLogic20 _ _ fact75 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact77 : TopologicalSpace.NoetherianSpace (sp56) :=
  propLogic49 _ _ _ Shared03.fact482 Shared03.fact536 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact78 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp56)))
private theorem fact79 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic20 _ _ fact78 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact80 : TopologicalSpace.NoetherianSpace (sp35) :=
  propLogic20 _ _ fact77 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact81 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h182 : Nonempty (sp56) := condition52
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact82 : ¬(Finite (sp56)) :=
  have _h186 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h187 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic50 _ _ _ Shared03.fact794 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact83 : ¬(Finite (sp35)) :=
  propLogic19 _ _ fact82 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact84 : ¬(Countable (sp56)) :=
  have _h192 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h193 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic46 _ _ _ Shared02.fact234 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact85 : ¬(Countable (sp35)) :=
  propLogic19 _ _ fact84 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact86 : ¬(FirstCountableTopology (sp56)) :=
  have _h198 : Nonempty (CofiniteTopology ℕ) := condition50
  propLogic12 _ _ Shared03.fact547 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact87 : ¬(FirstCountableTopology (sp35)) :=
  propLogic19 _ _ fact86 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact88 : ¬(SecondCountableTopology (sp56)) :=
  have _h203 : Nonempty (CofiniteTopology ℕ) := condition50
  propLogic12 _ _ Shared03.fact553 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact89 : ¬(SecondCountableTopology (sp35)) :=
  propLogic19 _ _ fact88 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact90 : ¬(BaireSpace (sp56)) :=
  have _h208 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h209 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic57 _ _ _ _ _ _ _ Shared03.fact474 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact91 : ¬(BaireSpace (sp35)) :=
  propLogic19 _ _ fact90 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact92 : T0Space (sp56) :=
  propLogic49 _ _ _ Shared03.fact517 Shared03.fact560 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact93 : T0Space (sp35) :=
  propLogic20 _ _ fact92 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact94 : T1Space (sp56) :=
  propLogic49 _ _ _ Shared03.fact471 Shared03.fact543 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact95 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h219 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h220 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic54 _ _ _ Shared02.fact541 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact96 : ¬(T2Space (sp56)) :=
  have _h223 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h224 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic50 _ _ _ Shared02.fact551 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact97 : CompactSpace (sp56) :=
  propLogic49 _ _ _ Shared03.fact479 Shared03.fact534 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact98 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h229 : Nonempty (CofiniteTopology ℕ) := condition50
  have _h230 : Nonempty (CofiniteTopology ℝ) := condition51
  propLogic50 _ _ _ Shared02.fact555 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact99 : TopologyByExample.TDSpace (sp27) :=
  propLogic83 _ _ _ Shared03.fact57 Shared00.fact835 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact100 : T1Space (sp27) :=
  propLogic83 _ _ _ Shared03.fact49 Shared00.fact838 («conditional_rule.sum-t1» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact101 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic84 _ _ _ Shared00.fact829 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact102 : ¬(T2Space (sp27)) :=
  propLogic84 _ _ _ Shared00.fact839 («conditional_rule.sum-t2» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact103 : TopologyByExample.DSpace (sp27) :=
  propLogic83 _ _ _ Shared03.fact50 Shared00.fact827 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact104 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic84 _ _ _ Shared00.fact840 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact105 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic84 _ _ _ Shared00.fact833 («conditional_rule.sum-sober» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact106 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic84 _ _ _ Shared00.fact808 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact107 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic84 _ _ _ Shared00.fact831 («conditional_rule.sum-scott» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact108 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic84 _ _ _ Shared00.fact809 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact109 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic84 _ _ _ Shared00.fact811 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact110 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic83 _ _ _ Shared03.fact45 Shared00.fact820 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact111 : ¬(CompactSpace (sp27)) :=
  propLogic82 _ _ _ Shared03.fact41 («conditional_rule.sum-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact112 : LocallyCompactSpace (sp27) :=
  propLogic83 _ _ _ Shared03.fact43 Shared00.fact830 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact113 : PrespectralSpace (sp27) :=
  propLogic83 _ _ _ Shared03.fact44 Shared00.fact817 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact114 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic84 _ _ _ Shared00.fact813 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact115 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic82 _ _ _ Shared03.fact53 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact116 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic84 _ _ _ Shared00.fact841 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact117 : ¬(Finite (sp27)) :=
  propLogic82 _ _ _ Shared03.fact40 («conditional_rule.sum-finite» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact118 : Countable (sp27) :=
  propLogic83 _ _ _ Shared03.fact46 Shared00.fact824 («conditional_rule.sum-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact119 : ¬(FirstCountableTopology (sp27)) :=
  propLogic84 _ _ _ Shared00.fact828 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact120 : ¬(SecondCountableTopology (sp27)) :=
  propLogic84 _ _ _ Shared00.fact832 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact121 : ¬(BaireSpace (sp27)) :=
  propLogic84 _ _ _ Shared00.fact810 («conditional_rule.sum-baire» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact122 : T0Space (sp27) :=
  propLogic83 _ _ _ Shared03.fact56 Shared00.fact837 («conditional_rule.sum-t0» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact123 : TopologyByExample.TDSpace (sp52) :=
  propLogic74 _ _ _ Shared03.fact57 Shared03.fact333 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : T1Space (sp52) :=
  propLogic74 _ _ _ Shared03.fact49 Shared03.fact317 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact605 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : ¬(T2Space (sp52)) :=
  propLogic64 _ _ _ Shared03.fact624 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : TopologyByExample.DSpace (sp52) :=
  propLogic74 _ _ _ Shared03.fact50 Shared03.fact318 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact128 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact330 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact331 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact130 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic64 _ _ _ Shared03.fact301 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact326 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact304 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact303 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact134 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic74 _ _ _ Shared03.fact45 Shared03.fact315 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(CompactSpace (sp52)) :=
  propLogic61 _ _ _ Shared03.fact41 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact136 : LocallyCompactSpace (sp52) :=
  propLogic74 _ _ _ Shared03.fact43 Shared03.fact314 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : PrespectralSpace (sp52) :=
  propLogic74 _ _ _ Shared03.fact44 Shared03.fact312 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact138 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic74 _ _ _ Shared03.fact39 Shared03.fact310 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic61 _ _ _ Shared03.fact53 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact628 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(Finite (sp52)) :=
  propLogic64 _ _ _ Shared03.fact320 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact142 : Countable (sp52) :=
  propLogic74 _ _ _ Shared03.fact46 Shared03.fact622 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : ¬(FirstCountableTopology (sp52)) :=
  propLogic64 _ _ _ Shared03.fact300 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : ¬(SecondCountableTopology (sp52)) :=
  propLogic64 _ _ _ Shared03.fact328 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(BaireSpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact306 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : T0Space (sp52) :=
  propLogic74 _ _ _ Shared03.fact56 Shared03.fact335 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : T1Space (OnePoint (ℕ)) :=
  propLogic15 _ _ Shared03.fact49 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact148 : TopologyByExample.TDSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint (ℕ))))
private theorem fact149 : TopologyByExample.TDSpace (sp44) :=
  propLogic74 _ _ _ Shared03.fact333 fact148 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact150 : T1Space (sp44) :=
  propLogic74 _ _ _ Shared03.fact317 fact147 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact151 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic61 _ _ _ Shared03.fact605 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact152 : ¬(T2Space (sp44)) :=
  propLogic61 _ _ _ Shared03.fact624 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact153 : TopologyByExample.DSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint (ℕ))))
private theorem fact154 : TopologyByExample.DSpace (sp44) :=
  propLogic74 _ _ _ Shared03.fact318 fact153 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact155 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic61 _ _ _ Shared03.fact330 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact156 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic61 _ _ _ Shared03.fact331 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact157 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic61 _ _ _ Shared03.fact301 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact158 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic61 _ _ _ Shared03.fact326 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact159 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic61 _ _ _ Shared03.fact304 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact160 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic61 _ _ _ Shared03.fact303 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact161 : RegularSpace (OnePoint (ℕ)) :=
  propLogic101 _ _ _ _ Shared03.fact37 Shared03.fact58 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact162 : CompactSpace (OnePoint (ℕ)) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact163 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact162 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact164 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic49 _ _ _ fact161 fact163 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact165 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact164 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint (ℕ))))
private theorem fact166 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic74 _ _ _ Shared03.fact315 fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact167 : CompactSpace (sp44) :=
  propLogic74 _ _ _ Shared03.fact621 fact162 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact168 : LocallyCompactSpace (sp44) :=
  propLogic74 _ _ _ Shared03.fact314 fact164 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact169 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic102 _ _ _ Shared03.fact32 Shared03.fact58 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact170 : PrespectralSpace (OnePoint (ℕ)) :=
  propLogic62 _ _ _ fact169 fact164 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact171 : PrespectralSpace (sp44) :=
  propLogic74 _ _ _ Shared03.fact312 fact170 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact172 : TopologyByExample.CoherentSpace (OnePoint (ℕ)) :=
  propLogic39 _ _ _ _ _ _ _ _ _ _ Shared03.fact37 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact173 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic74 _ _ _ Shared03.fact310 fact172 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact174 : ¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ))) :=
  propLogic12 _ _ Shared03.fact53 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℕ)))
private theorem fact175 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic64 _ _ _ fact174 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact176 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic61 _ _ _ Shared03.fact628 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact177 : ¬(Finite (sp44)) :=
  propLogic61 _ _ _ Shared03.fact320 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact178 : Countable (OnePoint (ℕ)) :=
  propLogic15 _ _ Shared03.fact46 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact179 : Countable (sp44) :=
  propLogic74 _ _ _ Shared03.fact622 fact178 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact180 : ¬(FirstCountableTopology (sp44)) :=
  propLogic61 _ _ _ Shared03.fact300 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact181 : ¬(SecondCountableTopology (sp44)) :=
  propLogic61 _ _ _ Shared03.fact328 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact182 : ¬(BaireSpace (sp44)) :=
  propLogic61 _ _ _ Shared03.fact306 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact183 : T0Space (OnePoint (ℕ)) :=
  propLogic15 _ _ Shared03.fact56 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact184 : T0Space (sp44) :=
  propLogic74 _ _ _ Shared03.fact335 fact183 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact185 : ¬(T1Space (sp8)) :=
  propLogic84 _ _ _ Shared02.fact471 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact186 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic84 _ _ _ Shared02.fact459 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact187 : ¬(T2Space (sp8)) :=
  propLogic84 _ _ _ Shared02.fact473 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact188 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic84 _ _ _ Shared02.fact481 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact189 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic82 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact190 : ¬(T1Space (sp0)) :=
  propLogic82 _ _ _ Shared03.fact659 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact191 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic82 _ _ _ Shared03.fact647 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact192 : ¬(T2Space (sp0)) :=
  propLogic82 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact193 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact479 («conditional_rule.sum-d-space» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact194 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic84 _ _ _ fact193 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact195 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact494 («conditional_rule.sum-well-filtered» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact196 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic84 _ _ _ fact195 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact197 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact487 («conditional_rule.sum-sober» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact198 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic84 _ _ _ fact197 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact199 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic82 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact200 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact485 («conditional_rule.sum-scott» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact201 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic84 _ _ _ fact200 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact202 : TopologyByExample.BSpace (sp4) :=
  propLogic74 _ _ _ Shared02.fact605 Shared01.fact461 («conditional_rule.sum-b-space» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact203 : TopologyByExample.BSpace (sp0) :=
  propLogic83 _ _ _ Shared03.fact375 fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact204 : TopologyByExample.CSpace (sp4) :=
  propLogic74 _ _ _ Shared02.fact620 Shared01.fact467 («conditional_rule.sum-c-space» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact205 : TopologyByExample.CSpace (sp0) :=
  propLogic83 _ _ _ Shared03.fact378 fact204 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact206 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic74 _ _ _ Shared02.fact632 Shared01.fact477 («conditional_rule.sum-core-compact» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact207 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic83 _ _ _ Shared03.fact398 fact206 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact208 : ¬(CompactSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact625 («conditional_rule.sum-compact» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact209 : ¬(CompactSpace (sp0)) :=
  propLogic84 _ _ _ fact208 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact210 : LocallyCompactSpace (sp4) :=
  propLogic74 _ _ _ Shared02.fact645 Shared01.fact484 («conditional_rule.sum-locally-compact» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact211 : LocallyCompactSpace (sp0) :=
  propLogic83 _ _ _ Shared03.fact379 fact210 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact212 : PrespectralSpace (sp4) :=
  propLogic74 _ _ _ Shared02.fact628 Shared01.fact474 («conditional_rule.sum-compact-open-basis» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact213 : PrespectralSpace (sp0) :=
  propLogic83 _ _ _ Shared03.fact394 fact212 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact214 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact622 («conditional_rule.sum-coherent» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact215 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic84 _ _ _ fact214 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact216 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact647 («conditional_rule.sum-noetherian» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact217 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic84 _ _ _ fact216 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact218 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic82 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact219 : ¬(Finite (sp0)) :=
  propLogic82 _ _ _ Shared03.fact643 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact220 : ¬(Countable (sp4)) :=
  propLogic64 _ _ _ Shared01.fact478 («conditional_rule.sum-countable» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact221 : ¬(Countable (sp0)) :=
  propLogic84 _ _ _ fact220 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact222 : FirstCountableTopology (sp4) :=
  propLogic74 _ _ _ Shared02.fact642 Shared01.fact482 («conditional_rule.sum-first-countable» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact223 : FirstCountableTopology (sp0) :=
  propLogic83 _ _ _ Shared03.fact411 fact222 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact224 : ¬(SecondCountableTopology (sp4)) :=
  propLogic64 _ _ _ Shared01.fact486 («conditional_rule.sum-second-countable» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact225 : ¬(SecondCountableTopology (sp0)) :=
  propLogic84 _ _ _ fact224 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact226 : ¬(BaireSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact465 («conditional_rule.sum-baire» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact227 : ¬(BaireSpace (sp0)) :=
  propLogic84 _ _ _ fact226 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact228 : T0Space (sp4) :=
  propLogic74 _ _ _ Shared02.fact657 Shared01.fact491 («conditional_rule.sum-t0» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact229 : T0Space (sp0) :=
  propLogic83 _ _ _ Shared03.fact367 fact228 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp4)))
private theorem fact230 : TopologyByExample.TDSpace (sp46) :=
  propLogic49 _ _ _ Shared03.fact612 Shared03.fact88 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact231 : TopologyByExample.TDSpace (sp4) :=
  propLogic74 _ _ _ fact230 Shared01.fact490 («conditional_rule.sum-t-d» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact232 : ¬(T1Space (sp4)) :=
  propLogic64 _ _ _ Shared01.fact492 («conditional_rule.sum-t1» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact233 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact483 («conditional_rule.sum-kc-space» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact234 : ¬(T2Space (sp4)) :=
  propLogic64 _ _ _ Shared01.fact493 («conditional_rule.sum-t2» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact235 : AlexandrovDiscrete (sp46) :=
  propLogic49 _ _ _ Shared03.fact595 Shared03.fact62 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact236 : AlexandrovDiscrete (sp4) :=
  propLogic74 _ _ _ fact235 Shared01.fact459 («conditional_rule.sum-alexandrov» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact237 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact495 («conditional_rule.sum-zero-dimensional» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact238 : ¬(Finite (sp4)) :=
  propLogic64 _ _ _ Shared01.fact480 («conditional_rule.sum-finite» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact239 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic61 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact240 : ¬(T1Space (sp7)) :=
  propLogic61 _ _ _ Shared03.fact659 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact241 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic61 _ _ _ Shared03.fact647 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact242 : ¬(T2Space (sp7)) :=
  propLogic61 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact243 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic61 _ _ _ Shared03.fact922 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact244 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic64 _ _ _ fact243 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact245 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic61 _ _ _ Shared02.fact147 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact246 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic64 _ _ _ fact245 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact247 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic61 _ _ _ Shared02.fact148 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact248 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic64 _ _ _ fact247 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact249 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic61 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact250 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic74 _ _ _ Shared03.fact925 Shared02.fact648 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact251 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic74 _ _ _ Shared02.fact950 fact250 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact252 : TopologyByExample.BSpace (sp25) :=
  propLogic74 _ _ _ Shared02.fact130 Shared02.fact605 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact253 : TopologyByExample.BSpace (sp7) :=
  propLogic74 _ _ _ Shared03.fact375 fact252 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact254 : TopologyByExample.CSpace (sp25) :=
  propLogic74 _ _ _ Shared02.fact132 Shared02.fact620 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact255 : TopologyByExample.CSpace (sp7) :=
  propLogic74 _ _ _ Shared03.fact378 fact254 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact256 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic74 _ _ _ Shared02.fact138 Shared02.fact632 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact257 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic74 _ _ _ Shared03.fact398 fact256 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact258 : ¬(CompactSpace (sp25)) :=
  propLogic64 _ _ _ Shared02.fact625 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact259 : ¬(CompactSpace (sp7)) :=
  propLogic64 _ _ _ fact258 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact260 : LocallyCompactSpace (sp25) :=
  propLogic74 _ _ _ Shared02.fact137 Shared02.fact645 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact261 : LocallyCompactSpace (sp7) :=
  propLogic74 _ _ _ Shared03.fact379 fact260 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact262 : PrespectralSpace (sp25) :=
  propLogic74 _ _ _ Shared02.fact136 Shared02.fact628 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact263 : PrespectralSpace (sp7) :=
  propLogic74 _ _ _ Shared03.fact394 fact262 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact264 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic64 _ _ _ Shared02.fact622 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact265 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic64 _ _ _ fact264 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact266 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic64 _ _ _ Shared02.fact647 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact267 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic64 _ _ _ fact266 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact268 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic61 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact269 : ¬(Finite (sp7)) :=
  propLogic61 _ _ _ Shared03.fact643 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact270 : ¬(Countable (sp25)) :=
  propLogic64 _ _ _ Shared02.fact634 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact271 : ¬(Countable (sp7)) :=
  propLogic64 _ _ _ fact270 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact272 : FirstCountableTopology (sp25) :=
  propLogic74 _ _ _ Shared02.fact142 Shared02.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact273 : FirstCountableTopology (sp7) :=
  propLogic74 _ _ _ Shared03.fact411 fact272 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact274 : ¬(SecondCountableTopology (sp25)) :=
  propLogic64 _ _ _ Shared02.fact651 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact275 : ¬(SecondCountableTopology (sp7)) :=
  propLogic64 _ _ _ fact274 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact276 : ¬(BaireSpace (sp25)) :=
  propLogic61 _ _ _ Shared02.fact131 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact277 : ¬(BaireSpace (sp7)) :=
  propLogic64 _ _ _ fact276 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact278 : T0Space (sp25) :=
  propLogic74 _ _ _ Shared03.fact927 Shared02.fact657 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact279 : T0Space (sp7) :=
  propLogic74 _ _ _ Shared03.fact367 fact278 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact280 : TopologyByExample.TDSpace (sp25) :=
  propLogic74 _ _ _ Shared02.fact149 fact230 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact281 : ¬(T1Space (sp25)) :=
  propLogic61 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact282 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic61 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact283 : ¬(T2Space (sp25)) :=
  propLogic61 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact284 : AlexandrovDiscrete (sp25) :=
  propLogic74 _ _ _ Shared02.fact129 fact235 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact285 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic61 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact286 : ¬(Finite (sp25)) :=
  propLogic61 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact287 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact288 : ¬(T1Space (sp3)) :=
  propLogic61 _ _ _ Shared03.fact659 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact289 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact647 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact290 : ¬(T2Space (sp3)) :=
  propLogic61 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact291 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic84 _ _ _ Shared01.fact479 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact292 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic64 _ _ _ fact291 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact293 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic84 _ _ _ Shared01.fact494 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact294 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic64 _ _ _ fact293 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact295 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic84 _ _ _ Shared01.fact487 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact296 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic64 _ _ _ fact295 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact297 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic61 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact298 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic84 _ _ _ Shared01.fact485 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact299 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic64 _ _ _ fact298 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact300 : TopologyByExample.BSpace (sp14) :=
  propLogic83 _ _ _ Shared03.fact63 Shared01.fact461 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact301 : TopologyByExample.BSpace (sp3) :=
  propLogic74 _ _ _ Shared03.fact375 fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact302 : TopologyByExample.CSpace (sp14) :=
  propLogic83 _ _ _ Shared03.fact66 Shared01.fact467 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact303 : TopologyByExample.CSpace (sp3) :=
  propLogic74 _ _ _ Shared03.fact378 fact302 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact304 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic83 _ _ _ Shared03.fact77 Shared01.fact477 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact305 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic74 _ _ _ Shared03.fact398 fact304 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact306 : ¬(CompactSpace (sp14)) :=
  propLogic82 _ _ _ Shared03.fact72 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact307 : ¬(CompactSpace (sp3)) :=
  propLogic64 _ _ _ fact306 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact308 : LocallyCompactSpace (sp14) :=
  propLogic83 _ _ _ Shared03.fact76 Shared01.fact484 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact309 : LocallyCompactSpace (sp3) :=
  propLogic74 _ _ _ Shared03.fact379 fact308 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact310 : PrespectralSpace (sp14) :=
  propLogic83 _ _ _ Shared03.fact73 Shared01.fact474 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact311 : PrespectralSpace (sp3) :=
  propLogic74 _ _ _ Shared03.fact394 fact310 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact312 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic83 _ _ _ Shared03.fact70 Shared01.fact470 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact313 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic74 _ _ _ Shared02.fact860 fact312 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact314 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic82 _ _ _ Shared03.fact82 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact315 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic64 _ _ _ fact314 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact316 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact317 : ¬(Finite (sp3)) :=
  propLogic61 _ _ _ Shared03.fact643 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact318 : ¬(Countable (sp14)) :=
  propLogic82 _ _ _ Shared03.fact78 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : ¬(Countable (sp3)) :=
  propLogic64 _ _ _ fact318 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact320 : FirstCountableTopology (sp14) :=
  propLogic83 _ _ _ Shared03.fact81 Shared01.fact482 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact321 : FirstCountableTopology (sp3) :=
  propLogic74 _ _ _ Shared03.fact411 fact320 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact322 : ¬(SecondCountableTopology (sp14)) :=
  propLogic82 _ _ _ Shared03.fact85 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact323 : ¬(SecondCountableTopology (sp3)) :=
  propLogic64 _ _ _ fact322 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact324 : ¬(BaireSpace (sp14)) :=
  propLogic84 _ _ _ Shared01.fact465 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact325 : ¬(BaireSpace (sp3)) :=
  propLogic64 _ _ _ fact324 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact326 : T0Space (sp14) :=
  propLogic83 _ _ _ Shared03.fact87 Shared01.fact491 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact327 : T0Space (sp3) :=
  propLogic74 _ _ _ Shared03.fact367 fact326 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact328 : TopologyByExample.TDSpace (sp14) :=
  propLogic83 _ _ _ Shared03.fact88 Shared01.fact490 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact329 : ¬(T1Space (sp14)) :=
  propLogic84 _ _ _ Shared01.fact492 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact330 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic84 _ _ _ Shared01.fact483 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact331 : ¬(T2Space (sp14)) :=
  propLogic84 _ _ _ Shared01.fact493 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact332 : AlexandrovDiscrete (sp14) :=
  propLogic83 _ _ _ Shared03.fact62 Shared01.fact459 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact333 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic84 _ _ _ Shared01.fact495 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact334 : ¬(Finite (sp14)) :=
  propLogic82 _ _ _ Shared03.fact71 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact335 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic61 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact336 : ¬(T1Space (sp24)) :=
  propLogic61 _ _ _ Shared03.fact659 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact337 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic61 _ _ _ Shared03.fact647 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact338 : ¬(T2Space (sp24)) :=
  propLogic61 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact339 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic64 _ _ _ Shared03.fact922 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact340 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic64 _ _ _ fact339 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact341 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic64 _ _ _ Shared02.fact147 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact342 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic64 _ _ _ fact341 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact343 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic64 _ _ _ Shared02.fact148 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact344 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic64 _ _ _ fact343 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact345 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic61 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact346 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic74 _ _ _ Shared03.fact84 Shared03.fact925 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact347 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic74 _ _ _ Shared02.fact950 fact346 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact348 : TopologyByExample.BSpace (sp47) :=
  propLogic74 _ _ _ Shared03.fact63 Shared02.fact130 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact349 : TopologyByExample.BSpace (sp24) :=
  propLogic74 _ _ _ Shared03.fact375 fact348 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact350 : TopologyByExample.CSpace (sp47) :=
  propLogic74 _ _ _ Shared03.fact66 Shared02.fact132 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact351 : TopologyByExample.CSpace (sp24) :=
  propLogic74 _ _ _ Shared03.fact378 fact350 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact352 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic74 _ _ _ Shared03.fact77 Shared02.fact138 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact353 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic74 _ _ _ Shared03.fact398 fact352 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact354 : ¬(CompactSpace (sp47)) :=
  propLogic61 _ _ _ Shared03.fact72 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact355 : ¬(CompactSpace (sp24)) :=
  propLogic64 _ _ _ fact354 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact356 : LocallyCompactSpace (sp47) :=
  propLogic74 _ _ _ Shared03.fact76 Shared02.fact137 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact357 : LocallyCompactSpace (sp24) :=
  propLogic74 _ _ _ Shared03.fact379 fact356 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact358 : PrespectralSpace (sp47) :=
  propLogic74 _ _ _ Shared03.fact73 Shared02.fact136 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact359 : PrespectralSpace (sp24) :=
  propLogic74 _ _ _ Shared03.fact394 fact358 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact360 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic74 _ _ _ Shared03.fact70 Shared02.fact134 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact361 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic74 _ _ _ Shared02.fact860 fact360 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact362 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic61 _ _ _ Shared03.fact82 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact363 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic64 _ _ _ fact362 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact364 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic61 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact365 : ¬(Finite (sp24)) :=
  propLogic61 _ _ _ Shared03.fact643 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact366 : ¬(Countable (sp47)) :=
  propLogic61 _ _ _ Shared03.fact78 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact367 : ¬(Countable (sp24)) :=
  propLogic64 _ _ _ fact366 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact368 : FirstCountableTopology (sp47) :=
  propLogic74 _ _ _ Shared03.fact81 Shared02.fact142 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact369 : FirstCountableTopology (sp24) :=
  propLogic74 _ _ _ Shared03.fact411 fact368 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact370 : ¬(SecondCountableTopology (sp47)) :=
  propLogic61 _ _ _ Shared03.fact85 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact371 : ¬(SecondCountableTopology (sp24)) :=
  propLogic64 _ _ _ fact370 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact372 : ¬(BaireSpace (sp47)) :=
  propLogic64 _ _ _ Shared02.fact131 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact373 : ¬(BaireSpace (sp24)) :=
  propLogic64 _ _ _ fact372 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact374 : T0Space (sp47) :=
  propLogic74 _ _ _ Shared03.fact87 Shared03.fact927 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact375 : T0Space (sp24) :=
  propLogic74 _ _ _ Shared03.fact367 fact374 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp47)))
private theorem fact376 : TopologyByExample.TDSpace (sp47) :=
  propLogic74 _ _ _ Shared03.fact88 Shared02.fact149 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact377 : ¬(T1Space (sp47)) :=
  propLogic64 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact378 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic64 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact379 : ¬(T2Space (sp47)) :=
  propLogic64 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact380 : AlexandrovDiscrete (sp47) :=
  propLogic74 _ _ _ Shared03.fact62 Shared02.fact129 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact381 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic64 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact382 : ¬(Finite (sp47)) :=
  propLogic61 _ _ _ Shared03.fact71 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact383 : TopologyByExample.TDSpace (sp54) :=
  propLogic62 _ _ _ Shared03.fact57 Shared03.fact515 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact384 : TopologyByExample.TDSpace (sp39) :=
  propLogic74 _ _ _ Shared03.fact514 fact383 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact385 : T1Space (sp54) :=
  propLogic62 _ _ _ Shared03.fact49 Shared03.fact460 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact386 : T1Space (sp39) :=
  propLogic74 _ _ _ Shared03.fact471 fact385 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact387 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic61 _ _ _ Shared02.fact541 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact388 : ¬(T2Space (sp39)) :=
  propLogic61 _ _ _ Shared02.fact551 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact389 : TopologyByExample.DSpace (sp54) :=
  propLogic62 _ _ _ Shared03.fact50 Shared03.fact494 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact390 : TopologyByExample.DSpace (sp39) :=
  propLogic74 _ _ _ Shared03.fact493 fact389 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact391 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic61 _ _ _ Shared03.fact511 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact392 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic61 _ _ _ Shared03.fact512 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact393 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic61 _ _ _ Shared03.fact760 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact394 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic61 _ _ _ Shared03.fact802 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact395 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic61 _ _ _ Shared03.fact763 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact396 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic61 _ _ _ Shared03.fact762 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact397 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic62 _ _ _ Shared03.fact45 Shared03.fact489 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact398 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic74 _ _ _ Shared03.fact487 fact397 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition399 : Nonempty ℕ := by
  have h835 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h835
  have h834 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h835
    exact (inferInstance))
  exact h834
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h837 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h837
private theorem fact401 : ¬(CompactSpace (sp54)) :=
  have _h836 : Nonempty ℕ := condition399
  have _h838 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition400
  propLogic61 _ _ _ Shared03.fact41 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact402 : ¬(CompactSpace (sp39)) :=
  propLogic64 _ _ _ fact401 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact403 : LocallyCompactSpace (sp54) :=
  propLogic62 _ _ _ Shared03.fact43 Shared03.fact488 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact404 : LocallyCompactSpace (sp39) :=
  propLogic74 _ _ _ Shared03.fact486 fact403 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact405 : PrespectralSpace (sp54) :=
  propLogic62 _ _ _ Shared03.fact44 Shared03.fact484 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact406 : PrespectralSpace (sp39) :=
  propLogic74 _ _ _ Shared03.fact483 fact405 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact407 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h851 : Nonempty ℕ := condition399
  have _h852 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition400
  propLogic60 _ _ _ _ _ Shared03.fact477 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact408 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic64 _ _ _ fact407 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact409 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h857 : Nonempty ℕ := condition399
  have _h858 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition400
  propLogic64 _ _ _ Shared03.fact506 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact410 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic64 _ _ _ fact409 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact411 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic61 _ _ _ Shared02.fact555 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact412 : ¬(Finite (sp39)) :=
  propLogic61 _ _ _ Shared03.fact794 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact413 : ¬(Countable (sp54)) :=
  have _h867 : Nonempty ℕ := condition399
  have _h868 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition400
  propLogic64 _ _ _ Shared03.fact491 («conditional_rule.product-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact414 : ¬(Countable (sp39)) :=
  propLogic64 _ _ _ fact413 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact415 : FirstCountableTopology (sp54) :=
  propLogic62 _ _ _ Shared03.fact52 Shared03.fact501 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact416 : FirstCountableTopology (sp39) :=
  propLogic74 _ _ _ Shared03.fact499 fact415 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact417 : SecondCountableTopology (sp54) :=
  propLogic62 _ _ _ Shared03.fact51 Shared03.fact500 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact418 : SecondCountableTopology (sp39) :=
  propLogic74 _ _ _ Shared03.fact498 fact417 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact419 : ¬(BaireSpace (sp39)) :=
  propLogic61 _ _ _ Shared03.fact474 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact420 : T0Space (sp54) :=
  propLogic62 _ _ _ Shared03.fact56 Shared03.fact518 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact421 : T0Space (sp39) :=
  propLogic74 _ _ _ Shared03.fact517 fact420 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact422 : TopologyByExample.TDSpace (sp57) :=
  propLogic74 _ _ _ Shared03.fact57 Shared02.fact700 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact423 : TopologyByExample.TDSpace (sp41) :=
  propLogic74 _ _ _ Shared03.fact514 fact422 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact424 : T1Space (sp57) :=
  propLogic74 _ _ _ Shared03.fact49 Shared02.fact699 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact425 : T1Space (sp41) :=
  propLogic74 _ _ _ Shared03.fact471 fact424 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact426 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic61 _ _ _ Shared02.fact541 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact427 : ¬(T2Space (sp41)) :=
  propLogic61 _ _ _ Shared02.fact551 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact428 : TopologyByExample.DSpace (sp57) :=
  propLogic74 _ _ _ Shared03.fact50 Shared02.fact730 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact429 : TopologyByExample.DSpace (sp41) :=
  propLogic74 _ _ _ Shared03.fact493 fact428 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact430 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic61 _ _ _ Shared03.fact511 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact431 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic61 _ _ _ Shared03.fact512 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact432 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic61 _ _ _ Shared03.fact760 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact433 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic61 _ _ _ Shared03.fact802 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact434 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic61 _ _ _ Shared03.fact763 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact435 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic61 _ _ _ Shared03.fact762 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact436 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic74 _ _ _ Shared03.fact45 Shared02.fact723 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact437 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic74 _ _ _ Shared03.fact487 fact436 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact438 : ¬(CompactSpace (sp57)) :=
  propLogic61 _ _ _ Shared03.fact41 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact439 : ¬(CompactSpace (sp41)) :=
  propLogic64 _ _ _ fact438 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact440 : LocallyCompactSpace (sp57) :=
  propLogic74 _ _ _ Shared03.fact43 Shared02.fact722 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact441 : LocallyCompactSpace (sp41) :=
  propLogic74 _ _ _ Shared03.fact486 fact440 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact442 : PrespectralSpace (sp57) :=
  propLogic74 _ _ _ Shared03.fact44 Shared02.fact719 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact443 : PrespectralSpace (sp41) :=
  propLogic74 _ _ _ Shared03.fact483 fact442 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact444 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic64 _ _ _ Shared02.fact717 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact445 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic64 _ _ _ fact444 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact446 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic61 _ _ _ Shared03.fact53 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact447 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic64 _ _ _ fact446 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact448 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic61 _ _ _ Shared02.fact555 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact449 : ¬(Finite (sp41)) :=
  propLogic61 _ _ _ Shared03.fact794 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact450 : Countable (sp57) :=
  propLogic74 _ _ _ Shared03.fact46 Shared02.fact727 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact451 : Countable (sp41) :=
  propLogic74 _ _ _ Shared03.fact470 fact450 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact452 : FirstCountableTopology (sp57) :=
  propLogic74 _ _ _ Shared03.fact52 Shared02.fact732 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact453 : FirstCountableTopology (sp41) :=
  propLogic74 _ _ _ Shared03.fact499 fact452 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact454 : SecondCountableTopology (sp57) :=
  propLogic74 _ _ _ Shared03.fact51 Shared02.fact726 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact455 : SecondCountableTopology (sp41) :=
  propLogic74 _ _ _ Shared03.fact498 fact454 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact456 : ¬(BaireSpace (sp41)) :=
  propLogic61 _ _ _ Shared03.fact474 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact457 : T0Space (sp57) :=
  propLogic74 _ _ _ Shared03.fact56 Shared02.fact743 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact458 : T0Space (sp41) :=
  propLogic74 _ _ _ Shared03.fact517 fact457 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact459 : TopologyByExample.TDSpace (sp60) :=
  propLogic73 _ _ _ Shared03.fact514 Shared03.fact57 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact460 : T1Space (sp60) :=
  propLogic73 _ _ _ Shared03.fact471 Shared03.fact49 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact461 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic50 _ _ _ Shared02.fact541 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact462 : ¬(T2Space (sp60)) :=
  propLogic50 _ _ _ Shared02.fact551 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact463 : TopologyByExample.DSpace (sp60) :=
  propLogic73 _ _ _ Shared03.fact493 Shared03.fact50 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact464 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic50 _ _ _ Shared03.fact511 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact465 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic50 _ _ _ Shared03.fact512 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact466 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic50 _ _ _ Shared03.fact760 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact467 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic50 _ _ _ Shared03.fact802 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact468 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic50 _ _ _ Shared03.fact763 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact469 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic50 _ _ _ Shared03.fact762 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact470 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic73 _ _ _ Shared03.fact487 Shared03.fact45 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact471 : ¬(CompactSpace (sp60)) :=
  propLogic46 _ _ _ Shared03.fact41 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact472 : LocallyCompactSpace (sp60) :=
  propLogic73 _ _ _ Shared03.fact486 Shared03.fact43 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact473 : PrespectralSpace (sp60) :=
  propLogic73 _ _ _ Shared03.fact483 Shared03.fact44 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact474 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic73 _ _ _ Shared03.fact769 Shared03.fact39 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact475 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic46 _ _ _ Shared03.fact53 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact476 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic50 _ _ _ Shared02.fact555 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact477 : ¬(Finite (sp60)) :=
  propLogic50 _ _ _ Shared03.fact794 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact478 : Countable (sp60) :=
  propLogic73 _ _ _ Shared03.fact470 Shared03.fact46 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact479 : FirstCountableTopology (sp60) :=
  propLogic73 _ _ _ Shared03.fact499 Shared03.fact52 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact480 : SecondCountableTopology (sp60) :=
  propLogic73 _ _ _ Shared03.fact498 Shared03.fact51 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact481 : ¬(BaireSpace (sp60)) :=
  propLogic50 _ _ _ Shared03.fact474 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact482 : T0Space (sp60) :=
  propLogic73 _ _ _ Shared03.fact517 Shared03.fact56 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact483 : TopologyByExample.TDSpace (sp59) :=
  propLogic73 _ _ _ Shared03.fact514 fact148 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact484 : T1Space (sp59) :=
  propLogic73 _ _ _ Shared03.fact471 fact147 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact485 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic50 _ _ _ Shared02.fact541 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact486 : ¬(T2Space (sp59)) :=
  propLogic50 _ _ _ Shared02.fact551 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact487 : TopologyByExample.DSpace (sp59) :=
  propLogic73 _ _ _ Shared03.fact493 fact153 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact488 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact511 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact489 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact512 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact490 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic50 _ _ _ Shared03.fact760 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact491 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact802 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact492 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact763 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact493 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact762 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact494 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic73 _ _ _ Shared03.fact487 fact165 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact495 : CompactSpace (sp59) :=
  propLogic73 _ _ _ Shared03.fact479 fact162 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact496 : LocallyCompactSpace (sp59) :=
  propLogic73 _ _ _ Shared03.fact486 fact164 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact497 : PrespectralSpace (sp59) :=
  propLogic73 _ _ _ Shared03.fact483 fact170 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact498 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic73 _ _ _ Shared03.fact769 fact172 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact499 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic46 _ _ _ fact174 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact500 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic50 _ _ _ Shared02.fact555 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact501 : ¬(Finite (sp59)) :=
  propLogic50 _ _ _ Shared03.fact794 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact502 : Countable (sp59) :=
  propLogic73 _ _ _ Shared03.fact470 fact178 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1050 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h1049 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic103 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared03.fact46 Shared03.fact30 h1050
    exact h1049
private theorem fact504 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic15 _ _ Shared03.fact48 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h1053 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h1048 : FirstCountableTopology (OnePoint (ℕ)) := propLogic7 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact503 fact504 h1053
    exact h1048
private theorem fact506 : FirstCountableTopology (sp59) :=
  propLogic73 _ _ _ Shared03.fact499 fact505 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact507 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic104 _ _ _ _ _ _ _ _ Shared03.fact30 Shared03.fact46 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact508 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic2 _ _ fact507 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact509 : SecondCountableTopology (sp59) :=
  propLogic73 _ _ _ Shared03.fact498 fact508 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact510 : ¬(BaireSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact474 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact511 : T0Space (sp59) :=
  propLogic73 _ _ _ Shared03.fact517 fact183 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact512 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact513 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic20 _ _ Shared03.fact482 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact514 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic64 _ _ _ Shared02.fact686 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact515 : ¬(T1Space (sp15)) :=
  propLogic64 _ _ _ Shared02.fact689 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact516 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic64 _ _ _ Shared02.fact683 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact517 : ¬(TopologyByExample.SoberSpace (sp58)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact518 : ¬(T2Space (sp58)) :=
  propLogic3 _ _ fact517 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp58)))
private theorem fact519 : ¬(T2Space (sp15)) :=
  propLogic61 _ _ _ fact518 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact520 : T1Space (sp58) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact521 : TopologyByExample.DSpace (sp58) :=
  propLogic1 _ _ fact520 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp58)))
private theorem fact522 : TopologyByExample.DSpace (sp15) :=
  propLogic74 _ _ _ fact521 Shared02.fact680 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact523 : TopologyByExample.AnticompactSpace (sp58) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact524 : TopologyByExample.KCSpace (sp58) :=
  propLogic33 _ _ _ fact523 fact520 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (sp58)))
private theorem fact525 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp58)))
private theorem fact526 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic74 _ _ _ fact525 Shared02.fact692 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact527 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic61 _ _ _ fact517 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact528 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp58)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact529 : ¬(DiscreteTopology (sp58)) :=
  propLogic3 _ _ fact528 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (sp58)))
private theorem fact530 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic22 _ _ _ fact520 fact529 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp58)))
private theorem fact531 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic61 _ _ _ fact530 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact532 : TopologyByExample.TDSpace (sp58) :=
  propLogic1 _ _ fact520 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp58)))
private theorem fact533 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic11 _ _ _ fact532 fact530 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp58)))
private theorem fact534 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic61 _ _ _ fact533 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact535 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic28 _ _ _ fact521 fact517 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp58)))
private theorem fact536 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic0 _ _ fact535 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp58)))
private theorem fact537 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic61 _ _ _ fact536 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact538 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic61 _ _ _ fact535 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact539 : T0Space (sp58) :=
  propLogic1 _ _ fact520 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (sp58)))
private theorem fact540 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic105 _ _ _ _ fact539 fact525 fact517 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (sp58)))
private theorem fact541 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic61 _ _ _ fact540 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact542 : ¬(Finite (sp58)) :=
  propLogic3 _ _ fact528 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp58)))
private theorem fact543 : ¬(CompactSpace (sp58)) :=
  propLogic55 _ _ _ fact523 fact542 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (sp58)))
private theorem fact544 : ¬(CompactSpace (sp15)) :=
  propLogic61 _ _ _ fact543 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact545 : ¬(WeaklyLocallyCompactSpace (sp58)) :=
  propLogic75 _ _ _ _ fact523 fact520 fact529 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (sp58)))
private theorem fact546 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic0 _ _ fact545 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp58)))
private theorem fact547 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic61 _ _ _ fact546 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact548 : ¬(PrespectralSpace (sp58)) :=
  propLogic0 _ _ fact546 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp58)))
private theorem fact549 : ¬(PrespectralSpace (sp15)) :=
  propLogic61 _ _ _ fact548 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact550 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic64 _ _ _ Shared02.fact675 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact551 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic24 _ _ _ fact524 fact542 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (sp58)))
private theorem fact552 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic61 _ _ _ fact551 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact553 : ¬(TotallySeparatedSpace (sp58)) :=
  propLogic3 _ _ fact518 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp58)))
private theorem fact554 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic5 _ _ _ fact539 fact553 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (sp58)))
private theorem fact555 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic61 _ _ _ fact554 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact556 : ¬(Finite (sp15)) :=
  propLogic61 _ _ _ fact542 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact557 : ¬(TopologicalSpace.SeparableSpace (sp58)) :=
  have h1152 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1152
  (by
    let X := ℝ
    let h_uncountable := h1152
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
private theorem fact558 : ¬(Countable (sp58)) :=
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp58)))
private theorem fact559 : ¬(Countable (sp15)) :=
  propLogic61 _ _ _ fact558 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact560 : TopologyByExample.SequentiallyDiscreteSpace (sp58) :=
  propLogic33 _ _ _ fact523 fact520 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (sp58)))
private theorem fact561 : ¬(FrechetUrysohnSpace (sp58)) :=
  propLogic11 _ _ _ fact560 fact529 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (sp58)))
private theorem fact562 : ¬(FirstCountableTopology (sp58)) :=
  propLogic0 _ _ fact561 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp58)))
private theorem fact563 : ¬(FirstCountableTopology (sp15)) :=
  propLogic61 _ _ _ fact562 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact564 : ¬(SecondCountableTopology (sp58)) :=
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (sp58)))
private theorem fact565 : ¬(SecondCountableTopology (sp15)) :=
  propLogic61 _ _ _ fact564 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact566 : BaireSpace (sp58) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
private theorem fact567 : BaireSpace (sp15) :=
  propLogic74 _ _ _ fact566 Shared02.fact673 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact568 : T0Space (sp15) :=
  propLogic74 _ _ _ fact539 Shared02.fact688 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact569 : TopologyByExample.TDSpace (sp37) :=
  propLogic74 _ _ _ Shared01.fact730 fact532 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact570 : TopologyByExample.TDSpace (sp17) :=
  propLogic20 _ _ fact569 («conditional_rule.closed-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition571 : Nonempty TopologyByExample.Telophase := by
  have h1177 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition572 : Nonempty (sp37) := by
  have h1178 : Nonempty TopologyByExample.Telophase := condition571
  let : Nonempty TopologyByExample.Telophase := h1178
  have h1176 : Nonempty (sp37) := inferInstance
  exact h1176
private theorem fact573 : ¬(T1Space (sp17)) :=
  have _h1179 : Nonempty (sp37) := condition572
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact574 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1182 : Nonempty (sp37) := condition572
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact575 : ¬(T2Space (sp17)) :=
  have _h1185 : Nonempty (sp37) := condition572
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact576 : TopologyByExample.DSpace (sp37) :=
  propLogic74 _ _ _ Shared02.fact679 fact521 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact577 : TopologyByExample.DSpace (sp17) :=
  propLogic20 _ _ fact576 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact578 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic74 _ _ _ Shared01.fact1055 fact525 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact579 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic20 _ _ fact578 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact580 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic64 _ _ _ fact517 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact581 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic19 _ _ fact580 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact582 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic64 _ _ _ fact530 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact583 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic18 _ _ fact582 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact584 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic64 _ _ _ fact533 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact585 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic97 _ _ _ fact584 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact586 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic64 _ _ _ fact536 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact587 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic19 _ _ fact586 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact588 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic64 _ _ _ fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact589 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic19 _ _ fact588 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact590 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic64 _ _ _ fact540 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact591 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic19 _ _ fact590 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact592 : ¬(CompactSpace (sp37)) :=
  propLogic64 _ _ _ fact543 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact593 : ¬(CompactSpace (sp17)) :=
  propLogic19 _ _ fact592 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact594 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic64 _ _ _ fact546 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact595 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic19 _ _ fact594 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact596 : ¬(PrespectralSpace (sp37)) :=
  propLogic64 _ _ _ fact548 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact597 : ¬(PrespectralSpace (sp17)) :=
  propLogic19 _ _ fact596 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact598 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic61 _ _ _ Shared02.fact674 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact599 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic19 _ _ fact598 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact600 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic64 _ _ _ fact551 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact601 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic19 _ _ fact600 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact602 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h1240 : Nonempty (sp37) := condition572
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact603 : ¬(Finite (sp37)) :=
  propLogic64 _ _ _ fact542 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact604 : ¬(Finite (sp17)) :=
  propLogic19 _ _ fact603 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact605 : ¬(Countable (sp37)) :=
  propLogic64 _ _ _ fact558 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact606 : ¬(Countable (sp17)) :=
  propLogic19 _ _ fact605 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact607 : ¬(FirstCountableTopology (sp37)) :=
  propLogic64 _ _ _ fact562 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact608 : ¬(FirstCountableTopology (sp17)) :=
  propLogic19 _ _ fact607 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact609 : ¬(SecondCountableTopology (sp37)) :=
  propLogic64 _ _ _ fact564 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact610 : ¬(SecondCountableTopology (sp17)) :=
  propLogic19 _ _ fact609 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact611 : BaireSpace (sp17) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact612 : T0Space (sp37) :=
  propLogic74 _ _ _ Shared02.fact687 fact539 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact613 : T0Space (sp17) :=
  propLogic20 _ _ fact612 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact614 : T1Space (sp37) :=
  propLogic74 _ _ _ Shared02.fact678 fact520 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact615 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic61 _ _ _ Shared01.fact1051 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact616 : ¬(T2Space (sp37)) :=
  propLogic64 _ _ _ fact518 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact617 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic64 _ _ _ fact554 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact618 : BaireSpace (sp37) :=
  propLogic74 _ _ _ Shared02.fact671 fact566 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact619 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic19 _ _ fact514 («conditional_rule.open-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition620 : Nonempty (sp58) := by
  have h1279 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1279
  have h1278 : Nonempty (sp58) := (by
    let X := ℝ
    let h_uncountable := h1279
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h1278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition621 : Nonempty (sp15) := by
  have h1280 : Nonempty (sp58) := condition620
  let : Nonempty (sp58) := h1280
  have h1277 : Nonempty (sp15) := inferInstance
  exact h1277
private theorem fact622 : ¬(T1Space (sp6)) :=
  have _h1281 : Nonempty (sp15) := condition621
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp15)))
private theorem fact623 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h1284 : Nonempty (sp15) := condition621
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp15)))
private theorem fact624 : ¬(T2Space (sp6)) :=
  have _h1287 : Nonempty (sp15) := condition621
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp15)))
private theorem fact625 : TopologyByExample.DSpace (sp6) :=
  propLogic20 _ _ fact522 («conditional_rule.open-extension-d-space» (X := (sp15)))
private theorem fact626 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic20 _ _ fact526 («conditional_rule.open-extension-well-filtered» (X := (sp15)))
private theorem fact627 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic19 _ _ fact527 («conditional_rule.open-extension-sober» (X := (sp15)))
private theorem fact628 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic19 _ _ fact531 («conditional_rule.open-extension-alexandrov» (X := (sp15)))
private theorem fact629 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic19 _ _ fact534 («conditional_rule.open-extension-scott» (X := (sp15)))
private theorem fact630 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic19 _ _ fact537 («conditional_rule.open-extension-b-space» (X := (sp15)))
private theorem fact631 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic19 _ _ fact538 («conditional_rule.open-extension-c-space» (X := (sp15)))
private theorem fact632 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic19 _ _ fact541 («conditional_rule.open-extension-core-compact» (X := (sp15)))
private theorem fact633 : CompactSpace (sp6) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp15)))
private theorem fact634 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic19 _ _ fact547 («conditional_rule.open-extension-locally-compact» (X := (sp15)))
private theorem fact635 : ¬(PrespectralSpace (sp6)) :=
  propLogic19 _ _ fact549 («conditional_rule.open-extension-compact-open-basis» (X := (sp15)))
private theorem fact636 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic19 _ _ fact550 («conditional_rule.open-extension-coherent» (X := (sp15)))
private theorem fact637 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic19 _ _ fact552 («conditional_rule.open-extension-noetherian» (X := (sp15)))
private theorem fact638 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h1316 : Nonempty (sp15) := condition621
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact639 : ¬(Finite (sp6)) :=
  propLogic19 _ _ fact556 («conditional_rule.open-extension-finite» (X := (sp15)))
private theorem fact640 : ¬(Countable (sp6)) :=
  propLogic19 _ _ fact559 («conditional_rule.open-extension-countable» (X := (sp15)))
private theorem fact641 : ¬(FirstCountableTopology (sp6)) :=
  propLogic19 _ _ fact563 («conditional_rule.open-extension-first-countable» (X := (sp15)))
private theorem fact642 : ¬(SecondCountableTopology (sp6)) :=
  propLogic19 _ _ fact565 («conditional_rule.open-extension-second-countable» (X := (sp15)))
private theorem fact643 : BaireSpace (sp6) :=
  propLogic20 _ _ fact567 («conditional_rule.open-extension-baire» (X := (sp15)))
private theorem fact644 : T0Space (sp6) :=
  propLogic20 _ _ fact568 («conditional_rule.open-extension-t0» (X := (sp15)))
private theorem fact645 : TopologyByExample.TDSpace (sp19) :=
  propLogic20 _ _ fact569 («conditional_rule.open-extension-t-d» (X := (sp37)))
private theorem fact646 : ¬(T1Space (sp19)) :=
  have _h1333 : Nonempty (sp37) := condition572
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact647 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h1336 : Nonempty (sp37) := condition572
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact648 : ¬(T2Space (sp19)) :=
  have _h1339 : Nonempty (sp37) := condition572
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact649 : TopologyByExample.DSpace (sp19) :=
  propLogic20 _ _ fact576 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact650 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic20 _ _ fact578 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact651 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic19 _ _ fact580 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact652 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic19 _ _ fact582 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact653 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic19 _ _ fact584 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact654 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic19 _ _ fact586 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact655 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic19 _ _ fact588 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact656 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic19 _ _ fact590 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact657 : CompactSpace (sp19) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact658 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic19 _ _ fact594 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact659 : ¬(PrespectralSpace (sp19)) :=
  propLogic19 _ _ fact596 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact660 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic19 _ _ fact598 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact661 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic19 _ _ fact600 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact662 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h1368 : Nonempty (sp37) := condition572
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact663 : ¬(Finite (sp19)) :=
  propLogic19 _ _ fact603 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact664 : ¬(Countable (sp19)) :=
  propLogic19 _ _ fact605 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact665 : ¬(FirstCountableTopology (sp19)) :=
  propLogic19 _ _ fact607 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact666 : ¬(SecondCountableTopology (sp19)) :=
  propLogic19 _ _ fact609 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact667 : BaireSpace (sp19) :=
  propLogic20 _ _ fact618 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact668 : T0Space (sp19) :=
  propLogic20 _ _ fact612 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact669 : TopologyByExample.TDSpace (sp12) :=
  propLogic20 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition670 : Nonempty (sp29) := by
  have h1386 : Nonempty TopologyByExample.Telophase := condition571
  let : Nonempty TopologyByExample.Telophase := h1386
  have h1385 : Nonempty (sp29) := inferInstance
  exact h1385
private theorem fact671 : ¬(T1Space (sp12)) :=
  have _h1387 : Nonempty (sp29) := condition670
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact672 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h1390 : Nonempty (sp29) := condition670
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact673 : ¬(T2Space (sp12)) :=
  have _h1393 : Nonempty (sp29) := condition670
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact674 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic19 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact675 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic19 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact676 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic19 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact677 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic18 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact678 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic97 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact679 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic19 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact680 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic19 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact681 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic20 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact682 : CompactSpace (sp12) :=
  propLogic20 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact683 : LocallyCompactSpace (sp12) :=
  propLogic20 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact684 : ¬(PrespectralSpace (sp12)) :=
  propLogic19 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact685 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic19 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact686 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic19 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact687 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h1422 : Nonempty (sp29) := condition670
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact688 : ¬(Finite (sp12)) :=
  propLogic19 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact689 : ¬(Countable (sp12)) :=
  propLogic19 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact690 : ¬(FirstCountableTopology (sp12)) :=
  propLogic19 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact691 : ¬(SecondCountableTopology (sp12)) :=
  propLogic19 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact692 : BaireSpace (sp12) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact693 : T0Space (sp12) :=
  propLogic20 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact694 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic84 _ _ _ Shared02.fact588 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact695 : ¬(T1Space (sp30)) :=
  propLogic84 _ _ _ Shared02.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact696 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic84 _ _ _ Shared02.fact582 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact697 : ¬(T2Space (sp30)) :=
  propLogic84 _ _ _ Shared02.fact593 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact698 : TopologyByExample.DSpace (sp30) :=
  propLogic83 _ _ _ Shared02.fact679 Shared02.fact578 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact699 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic84 _ _ _ Shared02.fact594 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact700 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic84 _ _ _ Shared02.fact586 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact701 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic84 _ _ _ Shared02.fact558 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact702 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic84 _ _ _ Shared02.fact584 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact703 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic84 _ _ _ Shared02.fact559 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact704 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic84 _ _ _ Shared02.fact566 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact705 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic83 _ _ _ Shared01.fact739 Shared02.fact574 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact706 : CompactSpace (sp30) :=
  propLogic83 _ _ _ Shared01.fact735 Shared02.fact571 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact707 : LocallyCompactSpace (sp30) :=
  propLogic83 _ _ _ Shared01.fact738 Shared02.fact583 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact708 : ¬(PrespectralSpace (sp30)) :=
  propLogic82 _ _ _ Shared01.fact722 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact709 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic82 _ _ _ Shared02.fact674 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact710 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic82 _ _ _ Shared01.fact1052 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact711 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic84 _ _ _ Shared02.fact597 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact712 : ¬(Finite (sp30)) :=
  propLogic84 _ _ _ Shared02.fact579 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact713 : ¬(Countable (sp30)) :=
  propLogic84 _ _ _ Shared02.fact575 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact714 : ¬(FirstCountableTopology (sp30)) :=
  propLogic84 _ _ _ Shared02.fact580 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact715 : ¬(SecondCountableTopology (sp30)) :=
  propLogic84 _ _ _ Shared02.fact585 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact716 : BaireSpace (sp30) :=
  propLogic83 _ _ _ Shared02.fact671 Shared02.fact565 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact717 : T0Space (sp30) :=
  propLogic83 _ _ _ Shared02.fact687 Shared02.fact589 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp50)))
private theorem fact718 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic82 _ _ _ Shared03.fact729 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact719 : ¬(T1Space (sp22)) :=
  propLogic82 _ _ _ Shared02.fact590 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact720 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic84 _ _ _ Shared03.fact549 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact721 : ¬(T2Space (sp22)) :=
  propLogic84 _ _ _ Shared03.fact563 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact722 : TopologyByExample.DSpace (sp22) :=
  propLogic83 _ _ _ Shared03.fact721 Shared03.fact545 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact723 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic84 _ _ _ Shared03.fact564 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact724 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic84 _ _ _ Shared03.fact557 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact725 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic84 _ _ _ Shared03.fact526 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact726 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic84 _ _ _ Shared03.fact552 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact727 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic84 _ _ _ Shared03.fact527 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact728 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic84 _ _ _ Shared03.fact532 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact729 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic83 _ _ _ Shared03.fact718 Shared03.fact541 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact730 : CompactSpace (sp22) :=
  propLogic83 _ _ _ Shared02.fact570 Shared03.fact535 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact731 : LocallyCompactSpace (sp22) :=
  propLogic83 _ _ _ Shared03.fact711 Shared03.fact550 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact732 : PrespectralSpace (sp22) :=
  propLogic83 _ _ _ Shared03.fact710 Shared03.fact538 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact733 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic84 _ _ _ Shared03.fact533 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact734 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic84 _ _ _ Shared03.fact551 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact735 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic84 _ _ _ Shared03.fact565 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact736 : ¬(Finite (sp22)) :=
  propLogic84 _ _ _ Shared03.fact546 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact737 : ¬(Countable (sp22)) :=
  propLogic84 _ _ _ Shared03.fact542 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact738 : ¬(FirstCountableTopology (sp22)) :=
  propLogic84 _ _ _ Shared03.fact548 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact739 : ¬(SecondCountableTopology (sp22)) :=
  propLogic84 _ _ _ Shared03.fact554 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact740 : BaireSpace (sp22) :=
  propLogic83 _ _ _ Shared01.fact839 Shared03.fact531 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact741 : T0Space (sp22) :=
  propLogic83 _ _ _ Shared03.fact720 Shared03.fact561 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition742 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1534 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1534
private theorem fact743 : ¬(AlexandrovDiscrete (sp40)) :=
  have _h1533 : Nonempty (CofiniteTopology ℝ) := condition51
  have _h1535 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition742
  propLogic50 _ _ _ Shared02.fact212 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact744 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  have _h1538 : Nonempty (CofiniteTopology ℝ) := condition51
  have _h1539 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition742
  propLogic53 _ _ _ _ _ Shared02.fact245 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact745 : ¬(TopologyByExample.BSpace (sp40)) :=
  have _h1542 : Nonempty (CofiniteTopology ℝ) := condition51
  have _h1543 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition742
  propLogic50 _ _ _ Shared02.fact219 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact746 : ¬(TopologyByExample.CSpace (sp40)) :=
  have _h1546 : Nonempty (CofiniteTopology ℝ) := condition51
  have _h1547 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition742
  propLogic50 _ _ _ Shared02.fact218 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact747 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  have _h1550 : Nonempty (CofiniteTopology ℝ) := condition51
  have _h1551 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition742
  propLogic46 _ _ _ Shared02.fact167 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact748 : ¬(Finite (sp40)) :=
  have _h1554 : Nonempty (CofiniteTopology ℝ) := condition51
  have _h1555 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition742
  propLogic50 _ _ _ Shared02.fact238 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact749 : ¬(SecondCountableTopology (sp40)) :=
  have _h1558 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition742
  propLogic12 _ _ Shared03.fact553 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact750 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic61 _ _ _ Shared03.fact729 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact751 : ¬(T1Space (sp33)) :=
  propLogic61 _ _ _ Shared02.fact590 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact752 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic61 _ _ _ Shared02.fact682 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact753 : ¬(T2Space (sp33)) :=
  propLogic64 _ _ _ fact518 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact754 : TopologyByExample.DSpace (sp33) :=
  propLogic74 _ _ _ Shared03.fact721 fact521 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact755 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic74 _ _ _ Shared03.fact713 fact525 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact756 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic64 _ _ _ fact517 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact757 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic64 _ _ _ fact530 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact758 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic64 _ _ _ fact533 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact759 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic64 _ _ _ fact536 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact760 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic64 _ _ _ fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact761 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic64 _ _ _ fact540 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact762 : ¬(CompactSpace (sp33)) :=
  propLogic64 _ _ _ fact543 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact763 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic64 _ _ _ fact546 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact764 : ¬(PrespectralSpace (sp33)) :=
  propLogic64 _ _ _ fact548 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact765 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic1 _ _ fact524 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp58)))
private theorem fact766 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic74 _ _ _ Shared01.fact841 fact765 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact767 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic64 _ _ _ fact551 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact768 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic64 _ _ _ fact554 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact769 : ¬(Finite (sp33)) :=
  propLogic64 _ _ _ fact542 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact770 : ¬(Countable (sp33)) :=
  propLogic64 _ _ _ fact558 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact771 : ¬(FirstCountableTopology (sp33)) :=
  propLogic64 _ _ _ fact562 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact772 : ¬(SecondCountableTopology (sp33)) :=
  propLogic64 _ _ _ fact564 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact773 : BaireSpace (sp33) :=
  propLogic74 _ _ _ Shared01.fact839 fact566 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact774 : T0Space (sp33) :=
  propLogic74 _ _ _ Shared03.fact720 fact539 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp58)))
private theorem fact775 : TopologyByExample.TDSpace (sp36) :=
  propLogic15 _ _ fact532 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact776 : ¬(T1Space (sp36)) :=
  have _h1613 : Nonempty (sp58) := condition620
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact777 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1616 : Nonempty (sp58) := condition620
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact778 : ¬(T2Space (sp36)) :=
  have _h1619 : Nonempty (sp58) := condition620
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact779 : TopologyByExample.DSpace (sp36) :=
  propLogic15 _ _ fact521 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact780 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic15 _ _ fact525 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact781 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic13 _ _ fact517 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact782 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic12 _ _ fact530 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact783 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic98 _ _ _ fact533 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact784 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic13 _ _ fact536 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact785 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic13 _ _ fact535 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact786 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic13 _ _ fact540 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact787 : ¬(CompactSpace (sp36)) :=
  propLogic13 _ _ fact543 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact788 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic13 _ _ fact546 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact789 : ¬(PrespectralSpace (sp36)) :=
  propLogic13 _ _ fact548 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact790 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic15 _ _ fact765 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact791 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic13 _ _ fact551 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact792 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1648 : Nonempty (sp58) := condition620
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact793 : ¬(Finite (sp36)) :=
  propLogic13 _ _ fact542 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact794 : ¬(Countable (sp36)) :=
  propLogic13 _ _ fact558 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact795 : ¬(FirstCountableTopology (sp36)) :=
  propLogic13 _ _ fact562 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact796 : ¬(SecondCountableTopology (sp36)) :=
  propLogic13 _ _ fact564 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact797 : BaireSpace (sp36) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact798 : T0Space (sp36) :=
  propLogic15 _ _ fact539 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact799 : TopologyByExample.TDSpace (sp32) :=
  propLogic73 _ _ _ Shared03.fact294 fact532 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact800 : T1Space (sp32) :=
  propLogic73 _ _ _ Shared03.fact284 fact520 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact801 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic50 _ _ _ Shared03.fact290 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact802 : ¬(T2Space (sp32)) :=
  propLogic46 _ _ _ fact518 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact803 : TopologyByExample.DSpace (sp32) :=
  propLogic73 _ _ _ Shared03.fact285 fact521 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact804 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic73 _ _ _ Shared03.fact298 fact525 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact805 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic46 _ _ _ fact517 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact806 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic46 _ _ _ fact530 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact807 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic46 _ _ _ fact533 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact808 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic46 _ _ _ fact536 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact809 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic46 _ _ _ fact535 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact810 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic46 _ _ _ fact540 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact811 : ¬(CompactSpace (sp32)) :=
  propLogic46 _ _ _ fact543 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact812 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic46 _ _ _ fact546 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact813 : ¬(PrespectralSpace (sp32)) :=
  propLogic46 _ _ _ fact548 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact814 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic73 _ _ _ Shared03.fact274 fact765 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact815 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic46 _ _ _ fact551 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact816 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic46 _ _ _ fact554 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact817 : ¬(Finite (sp32)) :=
  propLogic46 _ _ _ fact542 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact818 : ¬(Countable (sp32)) :=
  propLogic46 _ _ _ fact558 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact819 : ¬(FirstCountableTopology (sp32)) :=
  propLogic46 _ _ _ fact562 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact820 : ¬(SecondCountableTopology (sp32)) :=
  propLogic46 _ _ _ fact564 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact821 : BaireSpace (sp32) :=
  propLogic73 _ _ _ Shared03.fact272 fact566 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact822 : T0Space (sp32) :=
  propLogic73 _ _ _ Shared03.fact296 fact539 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp58)))
private theorem fact823 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic19 _ _ fact750 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition824 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1714 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition825 : Nonempty (sp33) := by
  have h1715 : Nonempty TopologyByExample.SpecRealSpace := condition824
  let : Nonempty TopologyByExample.SpecRealSpace := h1715
  have h1713 : Nonempty (sp33) := inferInstance
  exact h1713
private theorem fact826 : ¬(T1Space (sp16)) :=
  have _h1716 : Nonempty (sp33) := condition825
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact827 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1719 : Nonempty (sp33) := condition825
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact828 : ¬(T2Space (sp16)) :=
  have _h1722 : Nonempty (sp33) := condition825
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact829 : TopologyByExample.DSpace (sp16) :=
  propLogic20 _ _ fact754 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact830 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic20 _ _ fact755 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact831 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic19 _ _ fact756 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact832 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic19 _ _ fact757 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact833 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic19 _ _ fact758 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact834 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic19 _ _ fact759 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact835 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic19 _ _ fact760 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact836 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic19 _ _ fact761 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact837 : CompactSpace (sp16) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact838 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic19 _ _ fact763 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact839 : ¬(PrespectralSpace (sp16)) :=
  propLogic19 _ _ fact764 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact840 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic20 _ _ fact766 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact841 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic19 _ _ fact767 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact842 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1751 : Nonempty (sp33) := condition825
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact843 : ¬(Finite (sp16)) :=
  propLogic19 _ _ fact769 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact844 : ¬(Countable (sp16)) :=
  propLogic19 _ _ fact770 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact845 : ¬(FirstCountableTopology (sp16)) :=
  propLogic19 _ _ fact771 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact846 : ¬(SecondCountableTopology (sp16)) :=
  propLogic19 _ _ fact772 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact847 : BaireSpace (sp16) :=
  propLogic20 _ _ fact773 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact848 : T0Space (sp16) :=
  propLogic20 _ _ fact774 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact849 : TopologyByExample.TDSpace (sp38) :=
  propLogic20 _ _ fact532 («conditional_rule.open-extension-t-d» (X := (sp58)))
private theorem fact850 : ¬(T1Space (sp38)) :=
  have _h1768 : Nonempty (sp58) := condition620
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact851 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h1771 : Nonempty (sp58) := condition620
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact852 : ¬(T2Space (sp38)) :=
  have _h1774 : Nonempty (sp58) := condition620
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact853 : TopologyByExample.DSpace (sp38) :=
  propLogic20 _ _ fact521 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact854 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic20 _ _ fact525 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact855 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic19 _ _ fact517 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact856 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic19 _ _ fact530 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact857 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic19 _ _ fact533 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact858 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic19 _ _ fact536 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact859 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic19 _ _ fact535 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact860 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic19 _ _ fact540 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact861 : CompactSpace (sp38) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact862 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic19 _ _ fact546 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact863 : ¬(PrespectralSpace (sp38)) :=
  propLogic19 _ _ fact548 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact864 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic20 _ _ fact765 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact865 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic19 _ _ fact551 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact866 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h1803 : Nonempty (sp58) := condition620
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact867 : ¬(Finite (sp38)) :=
  propLogic19 _ _ fact542 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact868 : ¬(Countable (sp38)) :=
  propLogic19 _ _ fact558 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact869 : ¬(FirstCountableTopology (sp38)) :=
  propLogic19 _ _ fact562 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact870 : ¬(SecondCountableTopology (sp38)) :=
  propLogic19 _ _ fact564 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact871 : BaireSpace (sp38) :=
  propLogic20 _ _ fact566 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact872 : T0Space (sp38) :=
  propLogic20 _ _ fact539 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact873 : TopologyByExample.TDSpace (sp1) :=
  propLogic20 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition874 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1822 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition875 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h1823 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition874
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1823
  have h1821 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h1821
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition876 : Nonempty (sp10) := by
  have h1824 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition875
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1824
  have h1820 : Nonempty (sp10) := inferInstance
  exact h1820
private theorem fact877 : ¬(T1Space (sp1)) :=
  have _h1825 : Nonempty (sp10) := condition876
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp10)))
private theorem fact878 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h1828 : Nonempty (sp10) := condition876
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp10)))
private theorem fact879 : ¬(T2Space (sp1)) :=
  have _h1831 : Nonempty (sp10) := condition876
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp10)))
private theorem fact880 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic19 _ _ fact28 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact881 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic19 _ _ fact29 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact882 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic19 _ _ fact30 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact883 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic18 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact884 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact32 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact885 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic19 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact886 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic19 _ _ fact34 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact887 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic20 _ _ fact35 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact888 : CompactSpace (sp1) :=
  propLogic20 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact889 : LocallyCompactSpace (sp1) :=
  propLogic20 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact890 : PrespectralSpace (sp1) :=
  propLogic20 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact891 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic20 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact892 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic19 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact893 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h1860 : Nonempty (sp10) := condition876
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp10)))
private theorem fact894 : ¬(Finite (sp1)) :=
  propLogic19 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact895 : ¬(Countable (sp1)) :=
  propLogic19 _ _ fact43 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact896 : ¬(FirstCountableTopology (sp1)) :=
  propLogic19 _ _ fact44 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact897 : ¬(SecondCountableTopology (sp1)) :=
  propLogic19 _ _ fact45 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact898 : BaireSpace (sp1) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact899 : T0Space (sp1) :=
  propLogic20 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact900 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic84 _ _ _ Shared02.fact588 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact901 : ¬(T1Space (sp11)) :=
  propLogic82 _ _ _ Shared01.fact206 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact902 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic82 _ _ _ Shared01.fact190 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact903 : ¬(T2Space (sp11)) :=
  propLogic82 _ _ _ Shared01.fact208 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact904 : TopologyByExample.DSpace (sp11) :=
  propLogic83 _ _ _ Shared01.fact181 Shared02.fact578 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact905 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic84 _ _ _ Shared02.fact594 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact906 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic84 _ _ _ Shared02.fact586 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact907 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic84 _ _ _ Shared02.fact558 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact908 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic84 _ _ _ Shared02.fact584 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact909 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic84 _ _ _ Shared02.fact559 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact910 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic84 _ _ _ Shared02.fact566 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact911 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic83 _ _ _ Shared01.fact178 Shared02.fact574 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact912 : CompactSpace (sp11) :=
  propLogic83 _ _ _ Shared01.fact169 Shared02.fact571 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact913 : LocallyCompactSpace (sp11) :=
  propLogic83 _ _ _ Shared01.fact191 Shared02.fact583 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact914 : PrespectralSpace (sp11) :=
  propLogic83 _ _ _ Shared01.fact173 Shared02.fact572 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact915 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic83 _ _ _ Shared01.fact167 Shared02.fact568 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact916 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic82 _ _ _ Shared01.fact182 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact917 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic82 _ _ _ Shared01.fact219 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact918 : ¬(Finite (sp11)) :=
  propLogic82 _ _ _ Shared01.fact183 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact919 : ¬(Countable (sp11)) :=
  propLogic82 _ _ _ Shared01.fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact920 : ¬(FirstCountableTopology (sp11)) :=
  propLogic84 _ _ _ Shared02.fact580 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact921 : ¬(SecondCountableTopology (sp11)) :=
  propLogic82 _ _ _ Shared01.fact197 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact922 : BaireSpace (sp11) :=
  propLogic83 _ _ _ Shared01.fact163 Shared02.fact565 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact923 : T0Space (sp11) :=
  propLogic83 _ _ _ Shared01.fact205 Shared02.fact589 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp50)))
private theorem fact924 : TopologyByExample.TDSpace (sp31) :=
  propLogic74 _ _ _ Shared01.fact204 Shared03.fact558 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact925 : ¬(T1Space (sp31)) :=
  propLogic61 _ _ _ Shared01.fact206 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact926 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic64 _ _ _ Shared02.fact581 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact927 : ¬(T2Space (sp31)) :=
  propLogic64 _ _ _ Shared02.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact928 : TopologyByExample.DSpace (sp31) :=
  propLogic74 _ _ _ Shared01.fact181 Shared03.fact544 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact929 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic64 _ _ _ Shared03.fact555 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact930 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic64 _ _ _ Shared03.fact556 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact931 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic64 _ _ _ Shared02.fact212 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact932 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic64 _ _ _ Shared02.fact245 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact933 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic64 _ _ _ Shared02.fact219 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact934 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic64 _ _ _ Shared02.fact218 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact935 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic74 _ _ _ Shared01.fact178 Shared03.fact540 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact936 : CompactSpace (sp31) :=
  propLogic74 _ _ _ Shared01.fact169 Shared03.fact534 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact937 : LocallyCompactSpace (sp31) :=
  propLogic74 _ _ _ Shared01.fact191 Shared03.fact539 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact938 : PrespectralSpace (sp31) :=
  propLogic74 _ _ _ Shared01.fact173 Shared03.fact537 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact939 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic74 _ _ _ Shared01.fact167 Shared02.fact225 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact940 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic61 _ _ _ Shared01.fact182 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact941 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic64 _ _ _ Shared02.fact596 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact942 : ¬(Finite (sp31)) :=
  propLogic64 _ _ _ Shared02.fact238 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact943 : ¬(Countable (sp31)) :=
  propLogic64 _ _ _ Shared02.fact234 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact944 : ¬(FirstCountableTopology (sp31)) :=
  propLogic64 _ _ _ Shared03.fact547 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact945 : ¬(SecondCountableTopology (sp31)) :=
  propLogic64 _ _ _ Shared03.fact553 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact946 : BaireSpace (sp31) :=
  propLogic74 _ _ _ Shared01.fact163 Shared03.fact528 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact947 : T0Space (sp31) :=
  propLogic74 _ _ _ Shared01.fact205 Shared03.fact560 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact948 : TopologyByExample.TDSpace (sp28) :=
  propLogic20 _ _ Shared01.fact593 («conditional_rule.closed-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition949 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1975 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1975
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition950 : Nonempty (sp49) := by
  have h1974 : Nonempty (CofiniteTopology ℝ) := condition51
  let : Nonempty (CofiniteTopology ℝ) := h1974
  have h1976 : Nonempty TopologyByExample.NatUpperSpace := condition949
  let : Nonempty TopologyByExample.NatUpperSpace := h1976
  have h1973 : Nonempty (sp49) := inferInstance
  exact h1973
private theorem fact951 : ¬(T1Space (sp28)) :=
  have _h1977 : Nonempty (sp49) := condition950
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact952 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h1980 : Nonempty (sp49) := condition950
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact953 : ¬(T2Space (sp28)) :=
  have _h1983 : Nonempty (sp49) := condition950
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact954 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic19 _ _ Shared01.fact580 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact955 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic19 _ _ Shared01.fact600 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact956 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic19 _ _ Shared01.fact592 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact957 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic18 _ _ Shared01.fact555 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact958 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic97 _ _ _ Shared01.fact590 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact959 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic19 _ _ Shared01.fact562 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact960 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic19 _ _ Shared01.fact564 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact961 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic20 _ _ Shared01.fact574 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact962 : CompactSpace (sp28) :=
  propLogic20 _ _ Shared01.fact569 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact963 : LocallyCompactSpace (sp28) :=
  propLogic20 _ _ Shared01.fact587 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact964 : PrespectralSpace (sp28) :=
  propLogic20 _ _ Shared01.fact571 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact965 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic20 _ _ Shared01.fact567 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact966 : TopologicalSpace.NoetherianSpace (sp28) :=
  propLogic20 _ _ Shared01.fact566 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact967 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2012 : Nonempty (sp49) := condition950
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact968 : ¬(Finite (sp28)) :=
  propLogic19 _ _ Shared01.fact583 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact969 : ¬(Countable (sp28)) :=
  propLogic19 _ _ Shared01.fact578 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact970 : ¬(FirstCountableTopology (sp28)) :=
  propLogic19 _ _ Shared01.fact584 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact971 : ¬(SecondCountableTopology (sp28)) :=
  propLogic19 _ _ Shared01.fact591 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact972 : BaireSpace (sp28) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact973 : T0Space (sp28) :=
  propLogic20 _ _ Shared01.fact595 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact974 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
private theorem fact975 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic20 _ _ Shared03.fact536 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℝ)))
private theorem fact976 : T2Space TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact977 : T1Space TopologyByExample.CohenModifiedPlank :=
  propLogic1 _ _ fact976 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact978 : TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank :=
  propLogic1 _ _ fact977 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact979 : TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank :=
  propLogic1 _ _ fact976 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact980 : TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank :=
  propLogic1 _ _ fact977 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact981 : TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank :=
  propLogic2 _ _ fact979 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact982 : TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank :=
  propLogic1 _ _ fact976 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact983 : ¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_firstCountableTopology
private theorem fact984 : ¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact983 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact985 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank) :=
  propLogic11 _ _ _ fact978 fact984 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact986 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_weaklyLocallyCompactSpace
private theorem fact987 : ¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact986 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact988 : ¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact987 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact989 : ¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact988 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact990 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic10 _ _ _ fact982 fact987 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact991 : ¬(CompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact986 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact992 : ¬(PrespectralSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic0 _ _ fact987 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact993 : TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank :=
  propLogic1 _ _ fact979 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact994 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact991 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact995 : ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact996 : ¬(Countable TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_countable
private theorem fact997 : ¬(Finite TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact996 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact998 : ¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact983 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact999 : TopologyByExample.ScatteredSpace TopologyByExample.CohenModifiedPlank := TopologyByExample.CohenModifiedPlank.scatteredSpace
private theorem fact1000 : BaireSpace TopologyByExample.CohenModifiedPlank :=
  propLogic1 _ _ fact999 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1001 : T0Space TopologyByExample.CohenModifiedPlank :=
  propLogic2 _ _ fact999 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact1002 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic64 _ _ _ Shared03.fact423 («conditional_rule.sum-t-d» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1003 : ¬(T1Space (sp2)) :=
  propLogic64 _ _ _ Shared03.fact426 («conditional_rule.sum-t1» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1004 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic64 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1005 : ¬(T2Space (sp2)) :=
  propLogic64 _ _ _ Shared03.fact428 («conditional_rule.sum-t2» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1006 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic64 _ _ _ Shared03.fact404 («conditional_rule.sum-d-space» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1007 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic64 _ _ _ Shared03.fact429 («conditional_rule.sum-well-filtered» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1008 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic64 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1009 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic64 _ _ _ Shared03.fact372 («conditional_rule.sum-alexandrov» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic64 _ _ _ Shared03.fact418 («conditional_rule.sum-scott» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : TopologyByExample.BSpace (sp2) :=
  propLogic74 _ _ _ Shared02.fact605 Shared03.fact376 («conditional_rule.sum-b-space» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : TopologyByExample.CSpace (sp2) :=
  propLogic74 _ _ _ Shared02.fact620 Shared03.fact385 («conditional_rule.sum-c-space» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic74 _ _ _ Shared02.fact632 Shared03.fact399 («conditional_rule.sum-core-compact» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : ¬(CompactSpace (sp2)) :=
  propLogic61 _ _ _ Shared02.fact625 («conditional_rule.sum-compact» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1015 : LocallyCompactSpace (sp2) :=
  propLogic74 _ _ _ Shared02.fact645 Shared03.fact417 («conditional_rule.sum-locally-compact» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1016 : PrespectralSpace (sp2) :=
  propLogic74 _ _ _ Shared02.fact628 Shared03.fact395 («conditional_rule.sum-compact-open-basis» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1017 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic61 _ _ _ Shared02.fact622 («conditional_rule.sum-coherent» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1018 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic61 _ _ _ Shared02.fact647 («conditional_rule.sum-noetherian» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1019 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic64 _ _ _ Shared03.fact436 («conditional_rule.sum-zero-dimensional» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1020 : ¬(Finite (sp2)) :=
  propLogic64 _ _ _ Shared03.fact407 («conditional_rule.sum-finite» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1021 : ¬(Countable (sp2)) :=
  propLogic64 _ _ _ Shared03.fact402 («conditional_rule.sum-countable» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1022 : FirstCountableTopology (sp2) :=
  propLogic74 _ _ _ Shared02.fact642 Shared03.fact412 («conditional_rule.sum-first-countable» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1023 : ¬(SecondCountableTopology (sp2)) :=
  propLogic64 _ _ _ Shared03.fact420 («conditional_rule.sum-second-countable» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1024 : BaireSpace (sp2) :=
  propLogic74 _ _ _ Shared02.fact617 Shared03.fact383 («conditional_rule.sum-baire» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1025 : T0Space (sp2) :=
  propLogic74 _ _ _ Shared02.fact657 Shared03.fact424 («conditional_rule.sum-t0» (X := (sp46)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1026 : TopologyByExample.TDSpace (sp9) :=
  propLogic83 _ _ _ Shared03.fact88 Shared02.fact468 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1027 : ¬(T1Space (sp9)) :=
  propLogic84 _ _ _ Shared02.fact471 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1028 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic84 _ _ _ Shared02.fact459 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1029 : ¬(T2Space (sp9)) :=
  propLogic84 _ _ _ Shared02.fact473 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1030 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic84 _ _ _ Shared02.fact450 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1031 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic84 _ _ _ Shared02.fact474 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1032 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic84 _ _ _ Shared02.fact466 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1033 : AlexandrovDiscrete (sp9) :=
  propLogic83 _ _ _ Shared03.fact62 Shared02.fact429 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1034 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic84 _ _ _ Shared02.fact462 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1035 : TopologyByExample.BSpace (sp9) :=
  propLogic83 _ _ _ Shared03.fact63 Shared02.fact431 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1036 : TopologyByExample.CSpace (sp9) :=
  propLogic83 _ _ _ Shared03.fact66 Shared02.fact436 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1037 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic83 _ _ _ Shared03.fact77 Shared02.fact445 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1038 : ¬(CompactSpace (sp9)) :=
  propLogic82 _ _ _ Shared03.fact72 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1039 : LocallyCompactSpace (sp9) :=
  propLogic83 _ _ _ Shared03.fact76 Shared02.fact460 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1040 : PrespectralSpace (sp9) :=
  propLogic83 _ _ _ Shared03.fact73 Shared02.fact442 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1041 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic84 _ _ _ Shared02.fact437 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1042 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic82 _ _ _ Shared03.fact82 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1043 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic84 _ _ _ Shared02.fact481 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1044 : ¬(Finite (sp9)) :=
  propLogic82 _ _ _ Shared03.fact71 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1045 : ¬(Countable (sp9)) :=
  propLogic82 _ _ _ Shared03.fact78 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1046 : FirstCountableTopology (sp9) :=
  propLogic83 _ _ _ Shared03.fact81 Shared02.fact455 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1047 : ¬(SecondCountableTopology (sp9)) :=
  propLogic82 _ _ _ Shared03.fact85 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1048 : BaireSpace (sp9) :=
  propLogic83 _ _ _ Shared03.fact65 Shared02.fact434 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1049 : T0Space (sp9) :=
  propLogic83 _ _ _ Shared03.fact87 Shared02.fact469 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1050 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic61 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1051 : ¬(T1Space (sp5)) :=
  propLogic61 _ _ _ Shared03.fact659 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1052 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic61 _ _ _ Shared03.fact647 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1053 : ¬(T2Space (sp5)) :=
  propLogic61 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1054 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic64 _ _ _ Shared00.fact1003 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1055 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic64 _ _ _ Shared00.fact1035 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1056 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic64 _ _ _ Shared00.fact1028 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1057 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic61 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1058 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic74 _ _ _ Shared02.fact950 Shared00.fact1023 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1059 : TopologyByExample.BSpace (sp20) :=
  propLogic74 _ _ _ Shared03.fact222 Shared02.fact605 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact1060 : TopologyByExample.BSpace (sp5) :=
  propLogic74 _ _ _ Shared03.fact375 fact1059 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1061 : TopologyByExample.CSpace (sp20) :=
  propLogic74 _ _ _ Shared03.fact224 Shared02.fact620 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact1062 : TopologyByExample.CSpace (sp5) :=
  propLogic74 _ _ _ Shared03.fact378 fact1061 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1063 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic74 _ _ _ Shared03.fact398 Shared00.fact999 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1064 : ¬(CompactSpace (sp5)) :=
  propLogic64 _ _ _ Shared00.fact984 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1065 : LocallyCompactSpace (sp5) :=
  propLogic74 _ _ _ Shared03.fact379 Shared00.fact1012 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1066 : PrespectralSpace (sp5) :=
  propLogic74 _ _ _ Shared03.fact394 Shared00.fact994 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1067 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic64 _ _ _ Shared00.fact980 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1068 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic64 _ _ _ Shared00.fact1015 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1069 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic61 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1070 : ¬(Finite (sp5)) :=
  propLogic61 _ _ _ Shared03.fact643 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1071 : ¬(Countable (sp5)) :=
  propLogic64 _ _ _ Shared00.fact1002 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1072 : FirstCountableTopology (sp5) :=
  propLogic74 _ _ _ Shared03.fact411 Shared00.fact1008 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1073 : ¬(SecondCountableTopology (sp5)) :=
  propLogic64 _ _ _ Shared00.fact1027 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1074 : BaireSpace (sp5) :=
  propLogic74 _ _ _ Shared02.fact904 Shared00.fact978 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1075 : T0Space (sp5) :=
  propLogic74 _ _ _ Shared03.fact367 Shared00.fact1031 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1076 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic61 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1077 : ¬(T1Space (sp23)) :=
  propLogic61 _ _ _ Shared03.fact659 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1078 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic61 _ _ _ Shared03.fact647 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1079 : ¬(T2Space (sp23)) :=
  propLogic61 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1080 : TopologyByExample.DSpace (sp23) :=
  propLogic74 _ _ _ Shared03.fact380 Shared02.fact638 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1081 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic74 _ _ _ Shared03.fact382 Shared02.fact666 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1082 : TopologyByExample.SoberSpace (sp23) :=
  propLogic74 _ _ _ Shared03.fact381 Shared02.fact654 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1083 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic61 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1084 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic74 _ _ _ Shared02.fact950 Shared02.fact648 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1085 : TopologyByExample.BSpace (sp23) :=
  propLogic74 _ _ _ Shared03.fact375 Shared02.fact605 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1086 : TopologyByExample.CSpace (sp23) :=
  propLogic74 _ _ _ Shared03.fact378 Shared02.fact620 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1087 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic74 _ _ _ Shared03.fact398 Shared02.fact632 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1088 : ¬(CompactSpace (sp23)) :=
  propLogic64 _ _ _ Shared02.fact625 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1089 : LocallyCompactSpace (sp23) :=
  propLogic74 _ _ _ Shared03.fact379 Shared02.fact645 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1090 : PrespectralSpace (sp23) :=
  propLogic74 _ _ _ Shared03.fact394 Shared02.fact628 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1091 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic64 _ _ _ Shared02.fact622 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1092 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic64 _ _ _ Shared02.fact647 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1093 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic61 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1094 : ¬(Finite (sp23)) :=
  propLogic61 _ _ _ Shared03.fact643 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1095 : ¬(Countable (sp23)) :=
  propLogic64 _ _ _ Shared02.fact634 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1096 : FirstCountableTopology (sp23) :=
  propLogic74 _ _ _ Shared03.fact411 Shared02.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1097 : ¬(SecondCountableTopology (sp23)) :=
  propLogic64 _ _ _ Shared02.fact651 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1098 : BaireSpace (sp23) :=
  propLogic74 _ _ _ Shared02.fact904 Shared02.fact617 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1099 : T0Space (sp23) :=
  propLogic74 _ _ _ Shared03.fact367 Shared02.fact657 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact1100 : TopologyByExample.TDSpace (sp20) :=
  propLogic74 _ _ _ Shared03.fact241 fact230 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact1101 : AlexandrovDiscrete (sp20) :=
  propLogic74 _ _ _ Shared03.fact221 fact235 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp46)))
private theorem fact1102 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic84 _ _ _ Shared03.fact423 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1103 : ¬(T1Space (sp13)) :=
  propLogic84 _ _ _ Shared03.fact426 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1104 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic84 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1105 : ¬(T2Space (sp13)) :=
  propLogic84 _ _ _ Shared03.fact428 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1106 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic84 _ _ _ Shared03.fact404 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1107 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic84 _ _ _ Shared03.fact429 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1108 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic84 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1109 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic84 _ _ _ Shared03.fact372 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1110 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic84 _ _ _ Shared03.fact418 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1111 : TopologyByExample.BSpace (sp13) :=
  propLogic83 _ _ _ Shared03.fact63 Shared03.fact376 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1112 : TopologyByExample.CSpace (sp13) :=
  propLogic83 _ _ _ Shared03.fact66 Shared03.fact385 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1113 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic83 _ _ _ Shared03.fact77 Shared03.fact399 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1114 : ¬(CompactSpace (sp13)) :=
  propLogic82 _ _ _ Shared03.fact72 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1115 : LocallyCompactSpace (sp13) :=
  propLogic83 _ _ _ Shared03.fact76 Shared03.fact417 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1116 : PrespectralSpace (sp13) :=
  propLogic83 _ _ _ Shared03.fact73 Shared03.fact395 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1117 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic83 _ _ _ Shared03.fact70 Shared03.fact389 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1118 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic82 _ _ _ Shared03.fact82 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1119 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic84 _ _ _ Shared03.fact436 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1120 : ¬(Finite (sp13)) :=
  propLogic82 _ _ _ Shared03.fact71 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1121 : ¬(Countable (sp13)) :=
  propLogic82 _ _ _ Shared03.fact78 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1122 : FirstCountableTopology (sp13) :=
  propLogic83 _ _ _ Shared03.fact81 Shared03.fact412 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1123 : ¬(SecondCountableTopology (sp13)) :=
  propLogic82 _ _ _ Shared03.fact85 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1124 : BaireSpace (sp13) :=
  propLogic83 _ _ _ Shared03.fact65 Shared03.fact383 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1125 : T0Space (sp13) :=
  propLogic83 _ _ _ Shared03.fact87 Shared03.fact424 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1126 : TopologyByExample.TDSpace (sp34) :=
  propLogic74 _ _ _ Shared03.fact88 Shared02.fact467 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1127 : ¬(T1Space (sp34)) :=
  propLogic64 _ _ _ Shared03.fact425 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1128 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic64 _ _ _ Shared03.fact415 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1129 : ¬(T2Space (sp34)) :=
  propLogic64 _ _ _ Shared03.fact427 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1130 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic64 _ _ _ Shared03.fact403 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1131 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic64 _ _ _ Shared03.fact414 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1132 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic64 _ _ _ Shared03.fact421 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1133 : AlexandrovDiscrete (sp34) :=
  propLogic74 _ _ _ Shared03.fact62 Shared03.fact373 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1134 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic64 _ _ _ Shared03.fact405 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1135 : TopologyByExample.BSpace (sp34) :=
  propLogic74 _ _ _ Shared03.fact63 Shared03.fact374 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1136 : TopologyByExample.CSpace (sp34) :=
  propLogic74 _ _ _ Shared03.fact66 Shared03.fact384 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1137 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic74 _ _ _ Shared03.fact77 Shared03.fact397 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1138 : ¬(CompactSpace (sp34)) :=
  propLogic61 _ _ _ Shared03.fact72 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1139 : LocallyCompactSpace (sp34) :=
  propLogic74 _ _ _ Shared03.fact76 Shared03.fact396 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1140 : PrespectralSpace (sp34) :=
  propLogic74 _ _ _ Shared03.fact73 Shared03.fact393 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1141 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic74 _ _ _ Shared03.fact70 Shared01.fact89 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1142 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic61 _ _ _ Shared03.fact82 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1143 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic64 _ _ _ Shared03.fact435 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1144 : ¬(Finite (sp34)) :=
  propLogic64 _ _ _ Shared03.fact406 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1145 : ¬(Countable (sp34)) :=
  propLogic64 _ _ _ Shared03.fact401 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1146 : FirstCountableTopology (sp34) :=
  propLogic74 _ _ _ Shared03.fact81 Shared03.fact408 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1147 : ¬(SecondCountableTopology (sp34)) :=
  propLogic64 _ _ _ Shared03.fact419 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1148 : BaireSpace (sp34) :=
  propLogic74 _ _ _ Shared03.fact65 Shared03.fact377 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1149 : T0Space (sp34) :=
  propLogic74 _ _ _ Shared03.fact87 Shared03.fact413 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1150 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic61 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1151 : ¬(T1Space (sp18)) :=
  propLogic61 _ _ _ Shared03.fact659 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1152 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic61 _ _ _ Shared03.fact647 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1153 : ¬(T2Space (sp18)) :=
  propLogic61 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1154 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic64 _ _ _ Shared01.fact880 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1155 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic64 _ _ _ Shared01.fact913 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1156 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic64 _ _ _ Shared01.fact906 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1157 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic61 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1158 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic74 _ _ _ Shared02.fact950 Shared01.fact899 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1159 : TopologyByExample.BSpace (sp42) :=
  propLogic74 _ _ _ Shared03.fact63 Shared03.fact222 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1160 : TopologyByExample.BSpace (sp18) :=
  propLogic74 _ _ _ Shared03.fact375 fact1159 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1161 : TopologyByExample.CSpace (sp42) :=
  propLogic74 _ _ _ Shared03.fact66 Shared03.fact224 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1162 : TopologyByExample.CSpace (sp18) :=
  propLogic74 _ _ _ Shared03.fact378 fact1161 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1163 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic74 _ _ _ Shared03.fact398 Shared01.fact876 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1164 : ¬(CompactSpace (sp18)) :=
  propLogic64 _ _ _ Shared01.fact867 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1165 : LocallyCompactSpace (sp18) :=
  propLogic74 _ _ _ Shared03.fact379 Shared01.fact886 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1166 : PrespectralSpace (sp42) :=
  propLogic74 _ _ _ Shared03.fact73 Shared03.fact228 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1167 : PrespectralSpace (sp18) :=
  propLogic74 _ _ _ Shared03.fact394 fact1166 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1168 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic74 _ _ _ Shared03.fact70 Shared03.fact226 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1169 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic74 _ _ _ Shared02.fact860 fact1168 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1170 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic64 _ _ _ Shared01.fact888 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1171 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic61 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1172 : ¬(Finite (sp18)) :=
  propLogic61 _ _ _ Shared03.fact643 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1173 : ¬(Countable (sp18)) :=
  propLogic64 _ _ _ Shared01.fact878 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1174 : FirstCountableTopology (sp42) :=
  propLogic74 _ _ _ Shared03.fact81 Shared03.fact234 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1175 : FirstCountableTopology (sp18) :=
  propLogic74 _ _ _ Shared03.fact411 fact1174 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1176 : ¬(SecondCountableTopology (sp18)) :=
  propLogic64 _ _ _ Shared01.fact902 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1177 : BaireSpace (sp18) :=
  propLogic74 _ _ _ Shared02.fact904 Shared01.fact864 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1178 : T0Space (sp18) :=
  propLogic74 _ _ _ Shared03.fact367 Shared01.fact908 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1179 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic50 _ _ _ Shared03.fact368 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1180 : ¬(T1Space (sp45)) :=
  propLogic50 _ _ _ Shared03.fact659 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1181 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic50 _ _ _ Shared03.fact647 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1182 : ¬(T2Space (sp45)) :=
  propLogic50 _ _ _ Shared03.fact661 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1183 : TopologyByExample.DSpace (sp45) :=
  propLogic73 _ _ _ Shared03.fact380 Shared03.fact80 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1184 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic73 _ _ _ Shared03.fact382 Shared03.fact89 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1185 : TopologyByExample.SoberSpace (sp45) :=
  propLogic73 _ _ _ Shared03.fact381 Shared03.fact86 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1186 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic50 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1187 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic73 _ _ _ Shared02.fact950 Shared03.fact84 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1188 : TopologyByExample.BSpace (sp45) :=
  propLogic73 _ _ _ Shared03.fact375 Shared03.fact63 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1189 : TopologyByExample.CSpace (sp45) :=
  propLogic73 _ _ _ Shared03.fact378 Shared03.fact66 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1190 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic73 _ _ _ Shared03.fact398 Shared03.fact77 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1191 : ¬(CompactSpace (sp45)) :=
  propLogic46 _ _ _ Shared03.fact72 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1192 : LocallyCompactSpace (sp45) :=
  propLogic73 _ _ _ Shared03.fact379 Shared03.fact76 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1193 : PrespectralSpace (sp45) :=
  propLogic73 _ _ _ Shared03.fact394 Shared03.fact73 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1194 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic73 _ _ _ Shared02.fact860 Shared03.fact70 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1195 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic46 _ _ _ Shared03.fact82 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1196 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic50 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1197 : ¬(Finite (sp45)) :=
  propLogic46 _ _ _ Shared03.fact71 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1198 : ¬(Countable (sp45)) :=
  propLogic46 _ _ _ Shared03.fact78 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1199 : FirstCountableTopology (sp45) :=
  propLogic73 _ _ _ Shared03.fact411 Shared03.fact81 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1200 : ¬(SecondCountableTopology (sp45)) :=
  propLogic46 _ _ _ Shared03.fact85 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1201 : BaireSpace (sp45) :=
  propLogic73 _ _ _ Shared02.fact904 Shared03.fact65 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1202 : T0Space (sp45) :=
  propLogic73 _ _ _ Shared03.fact367 Shared03.fact87 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1203 : TopologyByExample.TDSpace (sp42) :=
  propLogic74 _ _ _ Shared03.fact88 Shared03.fact241 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1204 : AlexandrovDiscrete (sp42) :=
  propLogic74 _ _ _ Shared03.fact62 Shared03.fact221 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1205 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2477 : Nonempty ℕ := condition399
  have _h2478 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition400
  propLogic63 _ _ _ Shared03.fact503 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1206 : ¬(T2Space (sp54)) :=
  have _h2481 : Nonempty ℕ := condition399
  have _h2482 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition400
  propLogic64 _ _ _ Shared03.fact521 («conditional_rule.product-t2» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1207 : TopologyByExample.SoberSpace (sp54) :=
  propLogic62 _ _ _ Shared03.fact55 Shared03.fact529 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1208 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic2 _ _ fact1207 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact1209 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h2489 : Nonempty ℕ := condition399
  have _h2490 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition400
  propLogic64 _ _ _ Shared03.fact463 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1210 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h2493 : Nonempty ℕ := condition399
  have _h2494 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition400
  propLogic71 _ _ _ _ _ Shared03.fact508 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1211 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h2497 : Nonempty ℕ := condition399
  have _h2498 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition400
  propLogic64 _ _ _ Shared03.fact468 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1212 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h2501 : Nonempty ℕ := condition399
  have _h2502 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition400
  propLogic64 _ _ _ Shared03.fact467 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1213 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2505 : Nonempty ℕ := condition399
  have _h2506 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition400
  propLogic64 _ _ _ Shared03.fact461 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1214 : ¬(Finite (sp54)) :=
  have _h2509 : Nonempty ℕ := condition399
  have _h2510 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition400
  propLogic64 _ _ _ Shared03.fact496 («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1215 : BaireSpace (sp54) :=
  have _h2513 : Nonempty ℕ := condition399
  have _h2514 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition400
  propLogic59 _ _ _ _ _ _ _ Shared03.fact35 Shared03.fact488 Shared03.fact530 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1216 : TopologyByExample.TDSpace (sp21) :=
  propLogic20 _ _ fact423 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1217 : Nonempty (sp41) := by
  have h2520 : Nonempty (CofiniteTopology ℕ) := condition50
  let : Nonempty (CofiniteTopology ℕ) := h2520
  have h2519 : Nonempty (sp41) := inferInstance
  exact h2519
private theorem fact1218 : ¬(T1Space (sp21)) :=
  have _h2521 : Nonempty (sp41) := condition1217
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1219 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2524 : Nonempty (sp41) := condition1217
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1220 : ¬(T2Space (sp21)) :=
  have _h2527 : Nonempty (sp41) := condition1217
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1221 : TopologyByExample.DSpace (sp21) :=
  propLogic20 _ _ fact429 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1222 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic19 _ _ fact430 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1223 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic19 _ _ fact431 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1224 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic18 _ _ fact432 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1225 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic97 _ _ _ fact433 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1226 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic19 _ _ fact434 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1227 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic19 _ _ fact435 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1228 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic20 _ _ fact437 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1229 : ¬(CompactSpace (sp21)) :=
  propLogic19 _ _ fact439 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1230 : LocallyCompactSpace (sp21) :=
  propLogic20 _ _ fact441 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1231 : PrespectralSpace (sp21) :=
  propLogic20 _ _ fact443 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1232 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic19 _ _ fact445 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1233 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic19 _ _ fact447 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1234 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2556 : Nonempty (sp41) := condition1217
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1235 : ¬(Finite (sp21)) :=
  propLogic19 _ _ fact449 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1236 : Countable (sp21) :=
  propLogic20 _ _ fact451 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1237 : FirstCountableTopology (sp21) :=
  propLogic20 _ _ fact453 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1238 : SecondCountableTopology (sp21) :=
  propLogic20 _ _ fact455 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1239 : BaireSpace (sp21) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1240 : T0Space (sp21) :=
  propLogic20 _ _ fact458 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1241 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic64 _ _ _ Shared02.fact1041 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1242 : ¬(T2Space (sp57)) :=
  propLogic64 _ _ _ Shared02.fact1043 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1243 : TopologyByExample.WellFilteredSpace ℕ :=
  propLogic2 _ _ Shared03.fact38 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ)))
private theorem fact1244 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic74 _ _ _ fact1243 Shared02.fact1045 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1245 : TopologyByExample.SoberSpace (sp57) :=
  propLogic74 _ _ _ Shared03.fact55 Shared02.fact740 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1246 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic64 _ _ _ Shared02.fact703 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1247 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic64 _ _ _ Shared02.fact737 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1248 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic64 _ _ _ Shared02.fact705 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1249 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic64 _ _ _ Shared02.fact704 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1250 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic64 _ _ _ Shared02.fact1046 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1251 : ¬(Finite (sp57)) :=
  propLogic61 _ _ _ Shared03.fact40 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1252 : BaireSpace (sp57) :=
  propLogic74 _ _ _ Shared03.fact35 Shared02.fact708 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1253 : TopologyByExample.TDSpace (sp53) :=
  propLogic74 _ _ _ Shared03.fact151 fact148 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1254 : ¬(T1Space (sp53)) :=
  propLogic61 _ _ _ Shared03.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1255 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic61 _ _ _ Shared03.fact141 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1256 : ¬(T2Space (sp53)) :=
  propLogic61 _ _ _ Shared03.fact154 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1257 : TopologyByExample.DSpace (sp53) :=
  propLogic74 _ _ _ Shared03.fact135 fact153 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1258 : TopologyByExample.WellFilteredSpace (OnePoint (ℕ)) :=
  propLogic45 _ _ _ _ _ _ _ _ _ _ Shared03.fact37 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1259 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic74 _ _ _ Shared03.fact155 fact1258 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1260 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic42 _ _ _ _ _ _ _ _ _ _ Shared03.fact37 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1261 : TopologyByExample.SoberSpace (sp53) :=
  propLogic74 _ _ _ Shared03.fact148 fact1260 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1262 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic18 _ _ Shared03.fact41 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1263 : ¬(AlexandrovDiscrete (OnePoint (ℕ))) :=
  propLogic22 _ _ _ fact147 fact1262 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1264 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic64 _ _ _ fact1263 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1265 : ¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ))) :=
  propLogic11 _ _ _ fact148 fact1263 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1266 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic64 _ _ _ fact1265 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1267 : ¬(TopologyByExample.CSpace (OnePoint (ℕ))) :=
  propLogic11 _ _ _ fact148 fact1263 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1268 : ¬(TopologyByExample.BSpace (OnePoint (ℕ))) :=
  propLogic0 _ _ fact1267 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint (ℕ))))
private theorem fact1269 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic64 _ _ _ fact1268 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1270 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic64 _ _ _ fact1267 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1271 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic74 _ _ _ Shared03.fact133 fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1272 : ¬(CompactSpace (sp53)) :=
  propLogic61 _ _ _ Shared03.fact129 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1273 : LocallyCompactSpace (sp53) :=
  propLogic74 _ _ _ Shared03.fact132 fact164 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1274 : PrespectralSpace (sp53) :=
  propLogic74 _ _ _ Shared03.fact130 fact170 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1275 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic74 _ _ _ Shared03.fact126 fact172 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1276 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic61 _ _ _ Shared03.fact142 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1277 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic61 _ _ _ Shared03.fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1278 : ¬(Finite (sp53)) :=
  propLogic61 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1279 : Countable (sp53) :=
  propLogic74 _ _ _ Shared03.fact134 fact178 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1280 : FirstCountableTopology (sp53) :=
  propLogic74 _ _ _ Shared03.fact137 fact505 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1281 : SecondCountableTopology (sp53) :=
  propLogic74 _ _ _ Shared03.fact147 fact508 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1282 : BaireSpace (OnePoint (ℕ)) :=
  propLogic96 _ _ Shared03.fact35 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1283 : BaireSpace (sp53) :=
  propLogic74 _ _ _ Shared03.fact123 fact1282 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1284 : T0Space (sp53) :=
  propLogic74 _ _ _ Shared03.fact150 fact183 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1285 : TopologyByExample.TDSpace (sp55) :=
  propLogic20 _ _ fact148 («conditional_rule.open-extension-t-d» (X := (OnePoint (ℕ))))
private theorem fact1286 : PreconnectedSpace (sp55) :=
  propLogic14 _ («conditional_rule.open-extension-connected» (X := (OnePoint (ℕ))))
private theorem fact1287 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ Shared03.fact54 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact1288 : TopologyByExample.ScatteredSpace (sp55) :=
  propLogic20 _ _ fact1287 («conditional_rule.open-extension-scattered» (X := (OnePoint (ℕ))))
private theorem fact1289 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic31 _ _ _ fact1287 fact147 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact1290 : TopologyByExample.HasDispersionPoint (sp55) :=
  propLogic106 _ _ fact1289 («conditional_rule.open-extension-dispersion-point» (X := (OnePoint (ℕ))))
private theorem fact1291 : TopologyByExample.HasIsolatedPoint (sp55) :=
  propLogic107 _ _ _ fact1288 fact1290 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (sp55)) (h2 := h2))
private theorem fact1292 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic13 _ _ Shared03.fact40 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact1293 : ¬(Finite (sp55)) :=
  propLogic19 _ _ fact1292 («conditional_rule.open-extension-finite» (X := (OnePoint (ℕ))))
private theorem fact1294 : ¬(Subsingleton (sp55)) :=
  propLogic3 _ _ fact1293 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp55)))
private theorem fact1295 : ¬(T1Space (sp55)) :=
  propLogic4 _ _ _ _ fact1286 fact1291 fact1294 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp55)))
private theorem fact1296 : PrespectralSpace (sp55) :=
  propLogic20 _ _ fact170 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact1297 : T2Space (OnePoint (ℕ)) :=
  propLogic108 _ _ _ Shared03.fact37 Shared03.fact58 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact1298 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (ℕ))) :=
  propLogic94 _ _ _ fact1287 fact1262 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1299 : ¬(LocallyPathConnectedSpace (OnePoint (ℕ))) :=
  propLogic11 _ _ _ fact1297 fact1298 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (OnePoint (ℕ))))
private theorem fact1300 : ¬(LocallyPathConnectedSpace (sp55)) :=
  propLogic19 _ _ fact1299 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint (ℕ))))
private theorem fact1301 : ¬(IndiscreteTopology (sp55)) :=
  propLogic0 _ _ fact1300 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp55)))
private theorem fact1302 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic25 _ _ _ fact1286 fact1301 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp55)))
private theorem fact1303 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic36 _ _ _ fact1296 fact1302 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp55)))
private theorem fact1304 : CompactSpace (sp55) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (OnePoint (ℕ))))
private theorem fact1305 : Countable (sp55) :=
  propLogic20 _ _ fact178 («conditional_rule.open-extension-countable» (X := (OnePoint (ℕ))))
private theorem fact1306 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic94 _ _ _ fact1289 fact1262 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1307 : ¬(LocallyConnectedSpace (sp55)) :=
  propLogic19 _ _ fact1306 («conditional_rule.open-extension-locally-connected» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1308 : ¬(∃ o : LinearOrder (sp55), @OrderTopology (sp55) _ o.toPreorder) := by
  have h2706 : (∃ o : LinearOrder (sp55), @OrderTopology (sp55) _ o.toPreorder) → (PreconnectedSpace (sp55)) → (LocallyConnectedSpace (sp55)) := by
    clear * -
    let X : Type _ := sp55
    intro h1 h2
    let : PreconnectedSpace (sp55) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp55))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp55))
  have h2701 : ¬(∃ o : LinearOrder (sp55), @OrderTopology (sp55) _ o.toPreorder) := propLogic36 (PreconnectedSpace (sp55)) (∃ o : LinearOrder (sp55), @OrderTopology (sp55) _ o.toPreorder) (LocallyConnectedSpace (sp55)) fact1286 fact1307 h2706
  exact h2701
private theorem fact1309 : ¬(T2Space (sp55)) :=
  propLogic4 _ _ _ _ fact1304 fact1305 fact1308 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (sp55)))
private theorem fact1310 : TopologyByExample.DSpace (sp55) :=
  propLogic20 _ _ fact153 («conditional_rule.open-extension-d-space» (X := (OnePoint (ℕ))))
private theorem fact1311 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic20 _ _ fact1258 («conditional_rule.open-extension-well-filtered» (X := (OnePoint (ℕ))))
private theorem fact1312 : TopologyByExample.SoberSpace (sp55) :=
  propLogic20 _ _ fact1260 («conditional_rule.open-extension-sober» (X := (OnePoint (ℕ))))
private theorem fact1313 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic19 _ _ fact1263 («conditional_rule.open-extension-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1314 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic19 _ _ fact1265 («conditional_rule.open-extension-scott» (X := (OnePoint (ℕ))))
private theorem fact1315 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic19 _ _ fact1268 («conditional_rule.open-extension-b-space» (X := (OnePoint (ℕ))))
private theorem fact1316 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic19 _ _ fact1267 («conditional_rule.open-extension-c-space» (X := (OnePoint (ℕ))))
private theorem fact1317 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic20 _ _ fact165 («conditional_rule.open-extension-core-compact» (X := (OnePoint (ℕ))))
private theorem fact1318 : LocallyCompactSpace (sp55) :=
  propLogic20 _ _ fact164 («conditional_rule.open-extension-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact1319 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic20 _ _ fact172 («conditional_rule.open-extension-coherent» (X := (OnePoint (ℕ))))
private theorem fact1320 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic19 _ _ fact174 («conditional_rule.open-extension-noetherian» (X := (OnePoint (ℕ))))
private theorem fact1321 : FirstCountableTopology (sp55) :=
  propLogic20 _ _ fact505 («conditional_rule.open-extension-first-countable» (X := (OnePoint (ℕ))))
private theorem fact1322 : SecondCountableTopology (sp55) :=
  propLogic20 _ _ fact508 («conditional_rule.open-extension-second-countable» (X := (OnePoint (ℕ))))
private theorem fact1323 : BaireSpace (sp55) :=
  propLogic20 _ _ fact1282 («conditional_rule.open-extension-baire» (X := (OnePoint (ℕ))))
private theorem fact1324 : T0Space (sp55) :=
  propLogic20 _ _ fact183 («conditional_rule.open-extension-t0» (X := (OnePoint (ℕ))))
private theorem fact1325 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic19 _ _ Shared01.fact546 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1326 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2743 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1327 : Nonempty (sp48) := by
  have h2742 : Nonempty (CofiniteTopology ℕ) := condition50
  let : Nonempty (CofiniteTopology ℕ) := h2742
  have h2744 : Nonempty TopologyByExample.NatTopScottSpace := condition1326
  let : Nonempty TopologyByExample.NatTopScottSpace := h2744
  have h2741 : Nonempty (sp48) := inferInstance
  exact h2741
private theorem fact1328 : ¬(T1Space (sp26)) :=
  have _h2745 : Nonempty (sp48) := condition1327
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1329 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h2748 : Nonempty (sp48) := condition1327
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1330 : ¬(T2Space (sp26)) :=
  have _h2751 : Nonempty (sp48) := condition1327
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1331 : TopologyByExample.DSpace (sp26) :=
  propLogic20 _ _ Shared01.fact538 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1332 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic19 _ _ Shared01.fact550 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1333 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic19 _ _ Shared01.fact545 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1334 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic18 _ _ Shared01.fact528 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1335 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic97 _ _ _ Shared01.fact543 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1336 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic19 _ _ Shared01.fact529 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1337 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic19 _ _ Shared01.fact531 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1338 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic20 _ _ Shared01.fact536 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1339 : CompactSpace (sp26) :=
  propLogic20 _ _ Shared01.fact534 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1340 : LocallyCompactSpace (sp26) :=
  propLogic20 _ _ Shared01.fact542 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1341 : PrespectralSpace (sp26) :=
  propLogic20 _ _ Shared01.fact535 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1342 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic20 _ _ Shared01.fact533 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1343 : TopologicalSpace.NoetherianSpace (sp26) :=
  propLogic20 _ _ Shared01.fact532 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1344 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h2780 : Nonempty (sp48) := condition1327
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1345 : ¬(Finite (sp26)) :=
  propLogic19 _ _ Shared01.fact539 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1346 : Countable (sp26) :=
  propLogic20 _ _ Shared01.fact537 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1347 : FirstCountableTopology (sp26) :=
  propLogic20 _ _ Shared01.fact540 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1348 : SecondCountableTopology (sp26) :=
  propLogic20 _ _ Shared01.fact544 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1349 : BaireSpace (sp26) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1350 : T0Space (sp26) :=
  propLogic20 _ _ Shared01.fact547 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1351 : TopologyByExample.TDSpace (sp51) :=
  propLogic20 _ _ Shared03.fact514 («conditional_rule.closed-extension-t-d» (X := (CofiniteTopology ℕ)))
private theorem fact1352 : ¬(T1Space (sp51)) :=
  have _h2797 : Nonempty (CofiniteTopology ℕ) := condition50
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (CofiniteTopology ℕ)))
private theorem fact1353 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h2800 : Nonempty (CofiniteTopology ℕ) := condition50
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
private theorem fact1354 : ¬(T2Space (sp51)) :=
  have _h2803 : Nonempty (CofiniteTopology ℕ) := condition50
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (CofiniteTopology ℕ)))
private theorem fact1355 : TopologyByExample.DSpace (sp51) :=
  propLogic20 _ _ Shared03.fact493 («conditional_rule.closed-extension-d-space» (X := (CofiniteTopology ℕ)))
private theorem fact1356 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic19 _ _ Shared03.fact511 («conditional_rule.closed-extension-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem fact1357 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic19 _ _ Shared03.fact512 («conditional_rule.closed-extension-sober» (X := (CofiniteTopology ℕ)))
private theorem fact1358 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic18 _ _ Shared03.fact760 («conditional_rule.closed-extension-alexandrov-reflection» (X := (CofiniteTopology ℕ)))
private theorem fact1359 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic97 _ _ _ Shared03.fact802 («conditional_rule.closed-extension-scott» (X := (CofiniteTopology ℕ)))
private theorem fact1360 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic19 _ _ Shared03.fact763 («conditional_rule.closed-extension-b-space» (X := (CofiniteTopology ℕ)))
private theorem fact1361 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic19 _ _ Shared03.fact762 («conditional_rule.closed-extension-c-space» (X := (CofiniteTopology ℕ)))
private theorem fact1362 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic20 _ _ Shared03.fact487 («conditional_rule.closed-extension-core-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1363 : CompactSpace (sp51) :=
  propLogic20 _ _ Shared03.fact479 («conditional_rule.closed-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1364 : LocallyCompactSpace (sp51) :=
  propLogic20 _ _ Shared03.fact486 («conditional_rule.closed-extension-locally-compact» (X := (CofiniteTopology ℕ)))
private theorem fact1365 : PrespectralSpace (sp51) :=
  propLogic20 _ _ Shared03.fact483 («conditional_rule.closed-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
private theorem fact1366 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic20 _ _ Shared03.fact769 («conditional_rule.closed-extension-coherent» (X := (CofiniteTopology ℕ)))
private theorem fact1367 : TopologicalSpace.NoetherianSpace (sp51) :=
  propLogic20 _ _ Shared03.fact482 («conditional_rule.closed-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact1368 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h2832 : Nonempty (CofiniteTopology ℕ) := condition50
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
private theorem fact1369 : ¬(Finite (sp51)) :=
  propLogic19 _ _ Shared03.fact794 («conditional_rule.closed-extension-finite» (X := (CofiniteTopology ℕ)))
private theorem fact1370 : Countable (sp51) :=
  propLogic20 _ _ Shared03.fact470 («conditional_rule.closed-extension-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1371 : FirstCountableTopology (sp51) :=
  propLogic20 _ _ Shared03.fact499 («conditional_rule.closed-extension-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1372 : SecondCountableTopology (sp51) :=
  propLogic20 _ _ Shared03.fact498 («conditional_rule.closed-extension-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact1373 : BaireSpace (sp51) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (CofiniteTopology ℕ)))
private theorem fact1374 : T0Space (sp51) :=
  propLogic20 _ _ Shared03.fact517 («conditional_rule.closed-extension-t0» (X := (CofiniteTopology ℕ)))
private theorem fact1375 : TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact57 fact148 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1376 : T1Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact49 fact147 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1377 : TopologyByExample.KCSpace (OnePoint (ℕ)) :=
  propLogic43 _ _ _ _ _ _ _ _ _ _ Shared03.fact37 Shared03.fact52 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1378 : TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact38 fact1377 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1379 : T2Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact37 fact1297 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1380 : TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact50 fact153 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1381 : TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ fact1243 fact1258 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1382 : TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact55 fact1260 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1383 : ¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic64 _ _ _ fact1263 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1384 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic64 _ _ _ fact1265 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1385 : ¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic64 _ _ _ fact1268 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1386 : ¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic64 _ _ _ fact1267 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1387 : TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact45 fact165 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1388 : ¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic61 _ _ _ Shared03.fact41 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1389 : LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact43 fact164 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1390 : PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact44 fact170 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1391 : TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact39 fact172 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1392 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic61 _ _ _ Shared03.fact53 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1393 : ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact32 fact169 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1394 : ¬(Finite ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic61 _ _ _ Shared03.fact40 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1395 : Countable ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact46 fact178 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1396 : FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact52 fact505 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1397 : SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact51 fact508 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1398 : BaireSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact35 fact1282 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1399 : T0Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic74 _ _ _ Shared03.fact56 fact183 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1400 : TopologyByExample.BSpace ℕ :=
  propLogic2 _ _ Shared03.fact33 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (ℕ)))
private theorem fact1401 : TopologyByExample.CSpace ℕ :=
  propLogic2 _ _ fact1400 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ)))
private theorem fact1402 : TopologyByExample.ScottTopologySpace ℕ :=
  propLogic31 _ _ _ fact1401 Shared03.fact50 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (ℕ)))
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
theorem witness123 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact593, Shared01.fact597, Shared01.fact586, Shared01.fact599, Shared01.fact580, Shared01.fact600, Shared01.fact592, Shared01.fact555, Shared01.fact590, Shared01.fact562, Shared01.fact564, Shared01.fact574, Shared01.fact569, Shared01.fact587, Shared01.fact571, Shared01.fact567, Shared01.fact566, Shared01.fact603, Shared01.fact583, Shared01.fact578, Shared01.fact584, Shared01.fact591, Shared01.fact563⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (129025 : Nat).testBit i.val) :=
  Core.mk_realises 129025 (dec_true Shared01.fact593) (dec_false Shared01.fact597) (dec_false Shared01.fact586) (dec_false Shared01.fact599) (dec_false Shared01.fact580) (dec_false Shared01.fact600) (dec_false Shared01.fact592) (dec_false Shared01.fact555) (dec_false Shared01.fact590) (dec_false Shared01.fact562) (dec_false Shared01.fact564) (dec_true Shared01.fact574) (dec_true Shared01.fact569) (dec_true Shared01.fact587) (dec_true Shared01.fact571) (dec_true Shared01.fact567) (dec_true Shared01.fact566) (dec_false Shared01.fact603) (dec_false Shared01.fact583) (dec_false Shared01.fact578) (dec_false Shared01.fact584) (dec_false Shared01.fact591) (dec_false Shared01.fact563)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129025 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact595, realises123⟩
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
-- 00000000001101000000100: sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness233 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨Shared01.fact1043, fact185, fact186, fact187, Shared01.fact1026, Shared01.fact1047, Shared01.fact1042, Shared01.fact1011, Shared01.fact1038, Shared01.fact1013, Shared01.fact1016, Shared01.fact1022, Shared01.fact1019, Shared01.fact1033, Shared01.fact1020, Shared01.fact1018, Shared01.fact1036, fact188, Shared01.fact1028, Shared01.fact1024, Shared01.fact1031, Shared01.fact1040, Shared01.fact1014⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises233 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1059840 : Nat).testBit i.val) :=
  Core.mk_realises 1059840 (dec_false Shared01.fact1043) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false Shared01.fact1026) (dec_false Shared01.fact1047) (dec_false Shared01.fact1042) (dec_false Shared01.fact1011) (dec_false Shared01.fact1038) (dec_false Shared01.fact1013) (dec_true Shared01.fact1016) (dec_true Shared01.fact1022) (dec_false Shared01.fact1019) (dec_true Shared01.fact1033) (dec_false Shared01.fact1020) (dec_false Shared01.fact1018) (dec_false Shared01.fact1036) (dec_false fact188) (dec_false Shared01.fact1028) (dec_false Shared01.fact1024) (dec_true Shared01.fact1031) (dec_false Shared01.fact1040) (dec_false Shared01.fact1014)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow233 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared01.fact1045, realises233⟩
-- 00000000011101100000100: sum(nat-top-scott, sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness249 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact189, fact190, fact191, fact192, fact194, fact196, fact198, fact199, fact201, fact203, fact205, fact207, fact209, fact211, fact213, fact215, fact217, fact218, fact219, fact221, fact223, fact225, fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises249 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  Core.mk_realises 1076736 (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact194) (dec_false fact196) (dec_false fact198) (dec_false fact199) (dec_false fact201) (dec_true fact203) (dec_true fact205) (dec_true fact207) (dec_false fact209) (dec_true fact211) (dec_true fact213) (dec_false fact215) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact221) (dec_true fact223) (dec_false fact225) (dec_false fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow249 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact229, realises249⟩
-- 10000001011101100000100: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness250 : (TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact231, fact232, fact233, fact234, fact193, fact195, fact197, fact236, fact200, fact202, fact204, fact206, fact208, fact210, fact212, fact214, fact216, fact237, fact238, fact220, fact222, fact224, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises250 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  Core.mk_realises 1076865 (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact193) (dec_false fact195) (dec_false fact197) (dec_true fact236) (dec_false fact200) (dec_true fact202) (dec_true fact204) (dec_true fact206) (dec_false fact208) (dec_true fact210) (dec_true fact212) (dec_false fact214) (dec_false fact216) (dec_false fact237) (dec_false fact238) (dec_false fact220) (dec_true fact222) (dec_false fact224) (dec_false fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow250 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact228, realises250⟩
-- 00000000111101100000100: sum(nat-top-scott, sum(nat-upper-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness251 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact239, fact240, fact241, fact242, fact244, fact246, fact248, fact249, fact251, fact253, fact255, fact257, fact259, fact261, fact263, fact265, fact267, fact268, fact269, fact271, fact273, fact275, fact277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises251 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1076992 : Nat).testBit i.val) :=
  Core.mk_realises 1076992 (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact244) (dec_false fact246) (dec_false fact248) (dec_false fact249) (dec_true fact251) (dec_true fact253) (dec_true fact255) (dec_true fact257) (dec_false fact259) (dec_true fact261) (dec_true fact263) (dec_false fact265) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact271) (dec_true fact273) (dec_false fact275) (dec_false fact277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow251 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact279, realises251⟩
-- 10000001111101100000100: sum(nat-upper-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness252 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact280, fact281, fact282, fact283, fact243, fact245, fact247, fact284, fact250, fact252, fact254, fact256, fact258, fact260, fact262, fact264, fact266, fact285, fact286, fact270, fact272, fact274, fact276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises252 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1077121 : Nat).testBit i.val) :=
  Core.mk_realises 1077121 (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact243) (dec_false fact245) (dec_false fact247) (dec_true fact284) (dec_true fact250) (dec_true fact252) (dec_true fact254) (dec_true fact256) (dec_false fact258) (dec_true fact260) (dec_true fact262) (dec_false fact264) (dec_false fact266) (dec_false fact285) (dec_false fact286) (dec_false fact270) (dec_true fact272) (dec_false fact274) (dec_false fact276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow252 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1077121 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact278, realises252⟩
-- 00000000011101110000100: sum(nat-top-scott, sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness301 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact287, fact288, fact289, fact290, fact292, fact294, fact296, fact297, fact299, fact301, fact303, fact305, fact307, fact309, fact311, fact313, fact315, fact316, fact317, fact319, fact321, fact323, fact325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises301 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  Core.mk_realises 1109504 (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact292) (dec_false fact294) (dec_false fact296) (dec_false fact297) (dec_false fact299) (dec_true fact301) (dec_true fact303) (dec_true fact305) (dec_false fact307) (dec_true fact309) (dec_true fact311) (dec_true fact313) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact319) (dec_true fact321) (dec_false fact323) (dec_false fact325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow301 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact327, realises301⟩
-- 10000001011101110000100: sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness302 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact328, fact329, fact330, fact331, fact291, fact293, fact295, fact332, fact298, fact300, fact302, fact304, fact306, fact308, fact310, fact312, fact314, fact333, fact334, fact318, fact320, fact322, fact324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises302 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  Core.mk_realises 1109633 (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact291) (dec_false fact293) (dec_false fact295) (dec_true fact332) (dec_false fact298) (dec_true fact300) (dec_true fact302) (dec_true fact304) (dec_false fact306) (dec_true fact308) (dec_true fact310) (dec_true fact312) (dec_false fact314) (dec_false fact333) (dec_false fact334) (dec_false fact318) (dec_true fact320) (dec_false fact322) (dec_false fact324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow302 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact326, realises302⟩
-- 00000000111101110000100: sum(nat-top-scott, sum(discrete-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness303 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact335, fact336, fact337, fact338, fact340, fact342, fact344, fact345, fact347, fact349, fact351, fact353, fact355, fact357, fact359, fact361, fact363, fact364, fact365, fact367, fact369, fact371, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises303 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  Core.mk_realises 1109760 (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact340) (dec_false fact342) (dec_false fact344) (dec_false fact345) (dec_true fact347) (dec_true fact349) (dec_true fact351) (dec_true fact353) (dec_false fact355) (dec_true fact357) (dec_true fact359) (dec_true fact361) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact367) (dec_true fact369) (dec_false fact371) (dec_false fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow303 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact375, realises303⟩
-- 10000001111101110000100: sum(discrete-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness304 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact376, fact377, fact378, fact379, fact339, fact341, fact343, fact380, fact346, fact348, fact350, fact352, fact354, fact356, fact358, fact360, fact362, fact381, fact382, fact366, fact368, fact370, fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises304 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  Core.mk_realises 1109889 (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact339) (dec_false fact341) (dec_false fact343) (dec_true fact380) (dec_true fact346) (dec_true fact348) (dec_true fact350) (dec_true fact352) (dec_false fact354) (dec_true fact356) (dec_true fact358) (dec_true fact360) (dec_false fact362) (dec_false fact381) (dec_false fact382) (dec_false fact366) (dec_true fact368) (dec_false fact370) (dec_false fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow304 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact374, realises304⟩
-- 11001000000101100000110: sum(cofinite-naturals, product(discrete-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness359 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact384, fact386, fact387, fact388, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact398, fact402, fact404, fact406, fact408, fact410, fact411, fact412, fact414, fact416, fact418, fact419⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises359 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  Core.mk_realises 3172371 (dec_true fact384) (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact398) (dec_false fact402) (dec_true fact404) (dec_true fact406) (dec_false fact408) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact414) (dec_true fact416) (dec_true fact418) (dec_false fact419)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow359 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact421, realises359⟩
-- 11001000000101100001110: sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness438 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact423, fact425, fact426, fact427, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact437, fact439, fact441, fact443, fact445, fact447, fact448, fact449, fact451, fact453, fact455, fact456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises438 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  Core.mk_realises 3696659 (dec_true fact423) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact437) (dec_false fact439) (dec_true fact441) (dec_true fact443) (dec_false fact445) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact451) (dec_true fact453) (dec_true fact455) (dec_false fact456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow438 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact458, realises438⟩
-- 11001000000101110001110: sum(cofinite-naturals, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness472 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) := ⟨fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises472 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (ℕ)) = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  Core.mk_realises 3729427 (dec_true fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_true fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_true fact470) (dec_false fact471) (dec_true fact472) (dec_true fact473) (dec_true fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_true fact478) (dec_true fact479) (dec_true fact480) (dec_false fact481)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow472 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (ℕ)), inferInstance, fact482, realises472⟩
-- 11001000000111110001110: sum(cofinite-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness482 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) := ⟨fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact506, fact509, fact510⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises482 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  Core.mk_realises 3733523 (dec_true fact483) (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_true fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_true fact495) (dec_true fact496) (dec_true fact497) (dec_true fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_true fact502) (dec_true fact506) (dec_true fact509) (dec_false fact510)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow482 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact511, realises482⟩
-- 00001000000111111001110: product(cofinite-naturals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness490 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared01.fact546, Shared01.fact548, Shared01.fact541, Shared01.fact549, Shared01.fact538, Shared01.fact550, Shared01.fact545, Shared01.fact528, Shared01.fact543, Shared01.fact529, Shared01.fact531, Shared01.fact536, Shared01.fact534, Shared01.fact542, Shared01.fact535, Shared01.fact533, Shared01.fact532, Shared01.fact551, Shared01.fact539, Shared01.fact537, Shared01.fact540, Shared01.fact544, Shared01.fact530⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises490 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  Core.mk_realises 3799056 (dec_false Shared01.fact546) (dec_false Shared01.fact548) (dec_false Shared01.fact541) (dec_false Shared01.fact549) (dec_true Shared01.fact538) (dec_false Shared01.fact550) (dec_false Shared01.fact545) (dec_false Shared01.fact528) (dec_false Shared01.fact543) (dec_false Shared01.fact529) (dec_false Shared01.fact531) (dec_true Shared01.fact536) (dec_true Shared01.fact534) (dec_true Shared01.fact542) (dec_true Shared01.fact535) (dec_true Shared01.fact533) (dec_true Shared01.fact532) (dec_false Shared01.fact551) (dec_false Shared01.fact539) (dec_true Shared01.fact537) (dec_true Shared01.fact540) (dec_true Shared01.fact544) (dec_false Shared01.fact530)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow490 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared01.fact547, realises490⟩
-- 10001000000111111001110: open-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness491 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := ⟨Shared01.fact261, Shared01.fact263, Shared01.fact256, Shared01.fact264, Shared01.fact253, Shared01.fact265, Shared01.fact260, Shared01.fact245, Shared01.fact258, Shared01.fact246, Shared01.fact248, Shared01.fact251, fact512, Shared01.fact257, Shared01.fact250, Shared01.fact249, fact513, Shared01.fact266, Shared01.fact254, Shared01.fact252, Shared01.fact255, Shared01.fact259, Shared01.fact247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises491 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  Core.mk_realises 3799057 (dec_true Shared01.fact261) (dec_false Shared01.fact263) (dec_false Shared01.fact256) (dec_false Shared01.fact264) (dec_true Shared01.fact253) (dec_false Shared01.fact265) (dec_false Shared01.fact260) (dec_false Shared01.fact245) (dec_false Shared01.fact258) (dec_false Shared01.fact246) (dec_false Shared01.fact248) (dec_true Shared01.fact251) (dec_true fact512) (dec_true Shared01.fact257) (dec_true Shared01.fact250) (dec_true Shared01.fact249) (dec_true fact513) (dec_false Shared01.fact266) (dec_false Shared01.fact254) (dec_true Shared01.fact252) (dec_true Shared01.fact255) (dec_true Shared01.fact259) (dec_false Shared01.fact247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow491 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℕ)), inferInstance, Shared01.fact262, realises491⟩
-- 11001000000111111001110: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness492 : (TopologyByExample.TDSpace (CofiniteTopology ℕ)) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℕ))) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ)) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (LocallyCompactSpace (CofiniteTopology ℕ)) ∧ (PrespectralSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℕ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) ∧ (Countable (CofiniteTopology ℕ)) ∧ (FirstCountableTopology (CofiniteTopology ℕ)) ∧ (SecondCountableTopology (CofiniteTopology ℕ)) ∧ (¬(BaireSpace (CofiniteTopology ℕ))) := ⟨Shared03.fact514, Shared03.fact471, Shared02.fact541, Shared02.fact551, Shared03.fact493, Shared03.fact511, Shared03.fact512, Shared03.fact760, Shared03.fact802, Shared03.fact763, Shared03.fact762, Shared03.fact487, Shared03.fact479, Shared03.fact486, Shared03.fact483, Shared03.fact769, Shared03.fact482, Shared02.fact555, Shared03.fact794, Shared03.fact470, Shared03.fact499, Shared03.fact498, Shared03.fact474⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises492 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  Core.mk_realises 3799059 (dec_true Shared03.fact514) (dec_true Shared03.fact471) (dec_false Shared02.fact541) (dec_false Shared02.fact551) (dec_true Shared03.fact493) (dec_false Shared03.fact511) (dec_false Shared03.fact512) (dec_false Shared03.fact760) (dec_false Shared03.fact802) (dec_false Shared03.fact763) (dec_false Shared03.fact762) (dec_true Shared03.fact487) (dec_true Shared03.fact479) (dec_true Shared03.fact486) (dec_true Shared03.fact483) (dec_true Shared03.fact769) (dec_true Shared03.fact482) (dec_false Shared02.fact555) (dec_false Shared03.fact794) (dec_true Shared03.fact470) (dec_true Shared03.fact499) (dec_true Shared03.fact498) (dec_false Shared03.fact474)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow492 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, Shared03.fact517, realises492⟩
-- 00001100000000000000001: sum(cocountable-reals, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness504 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) := ⟨fact514, fact515, fact516, fact519, fact522, fact526, fact527, fact531, fact534, fact537, fact538, fact541, fact544, fact547, fact549, fact550, fact552, fact555, fact556, fact559, fact563, fact565, fact567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises504 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  Core.mk_realises 4194352 (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact519) (dec_true fact522) (dec_true fact526) (dec_false fact527) (dec_false fact531) (dec_false fact534) (dec_false fact537) (dec_false fact538) (dec_false fact541) (dec_false fact544) (dec_false fact547) (dec_false fact549) (dec_false fact550) (dec_false fact552) (dec_false fact555) (dec_false fact556) (dec_false fact559) (dec_false fact563) (dec_false fact565) (dec_true fact567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow504 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact568, realises504⟩
-- 10001100000000000000001: closed-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness505 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact570, fact573, fact574, fact575, fact577, fact579, fact581, fact583, fact585, fact587, fact589, fact591, fact593, fact595, fact597, fact599, fact601, fact602, fact604, fact606, fact608, fact610, fact611⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises505 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  Core.mk_realises 4194353 (dec_true fact570) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_true fact577) (dec_true fact579) (dec_false fact581) (dec_false fact583) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact591) (dec_false fact593) (dec_false fact595) (dec_false fact597) (dec_false fact599) (dec_false fact601) (dec_false fact602) (dec_false fact604) (dec_false fact606) (dec_false fact608) (dec_false fact610) (dec_true fact611)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow505 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact613, realises505⟩
-- 11001100000000000000001: sum(telophase, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness506 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact569, fact614, fact615, fact616, fact576, fact578, fact580, fact582, fact584, fact586, fact588, fact590, fact592, fact594, fact596, fact598, fact600, fact617, fact603, fact605, fact607, fact609, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises506 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  Core.mk_realises 4194355 (dec_true fact569) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_true fact576) (dec_true fact578) (dec_false fact580) (dec_false fact582) (dec_false fact584) (dec_false fact586) (dec_false fact588) (dec_false fact590) (dec_false fact592) (dec_false fact594) (dec_false fact596) (dec_false fact598) (dec_false fact600) (dec_false fact617) (dec_false fact603) (dec_false fact605) (dec_false fact607) (dec_false fact609) (dec_true fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow506 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact612, realises506⟩
-- 00001100000010000000001: open-extension(sum(cocountable-reals, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness518 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact619, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises518 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  Core.mk_realises 4198448 (dec_false fact619) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_true fact625) (dec_true fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_true fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_true fact643)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow518 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact644, realises518⟩
-- 10001100000010000000001: open-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness519 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises519 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  Core.mk_realises 4198449 (dec_true fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_true fact649) (dec_true fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true fact667)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow519 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact668, realises519⟩
-- 10000000000111000000001: closed-extension(sum(telophase, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness540 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact669, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises540 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  Core.mk_realises 4208641 (dec_true fact669) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_true fact681) (dec_true fact682) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_true fact692)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow540 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact693, realises540⟩
-- 00001000000111000000001: sum(telophase, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness541 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises541 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  Core.mk_realises 4208656 (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_true fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow541 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact717, realises541⟩
-- 00001000000111100000001: sum(spec-reals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness567 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises567 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  Core.mk_realises 4225040 (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_true fact730) (dec_true fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow567 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact741, realises567⟩
-- 10001000000111100000001: product(cofinite-reals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness568 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared01.fact630, Shared01.fact633, Shared01.fact625, Shared01.fact634, Shared01.fact623, Shared01.fact635, Shared01.fact627, fact743, fact744, fact745, fact746, Shared01.fact621, Shared01.fact617, Shared01.fact626, Shared01.fact619, Shared01.fact615, fact747, Shared01.fact636, fact748, Shared01.fact622, Shared01.fact624, fact749, Shared01.fact613⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises568 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  Core.mk_realises 4225041 (dec_true Shared01.fact630) (dec_false Shared01.fact633) (dec_false Shared01.fact625) (dec_false Shared01.fact634) (dec_true Shared01.fact623) (dec_false Shared01.fact635) (dec_false Shared01.fact627) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true Shared01.fact621) (dec_true Shared01.fact617) (dec_true Shared01.fact626) (dec_true Shared01.fact619) (dec_false Shared01.fact615) (dec_false fact747) (dec_false Shared01.fact636) (dec_false fact748) (dec_false Shared01.fact622) (dec_false Shared01.fact624) (dec_false fact749) (dec_true Shared01.fact613)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow568 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared01.fact631, realises568⟩
-- 11001000000111100000001: product(cofinite-reals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness569 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared03.fact559, Shared03.fact562, Shared03.fact549, Shared03.fact563, Shared03.fact545, Shared03.fact564, Shared03.fact557, Shared03.fact526, Shared03.fact552, Shared03.fact527, Shared03.fact532, Shared03.fact541, Shared03.fact535, Shared03.fact550, Shared03.fact538, Shared03.fact533, Shared03.fact551, Shared03.fact565, Shared03.fact546, Shared03.fact542, Shared03.fact548, Shared03.fact554, Shared03.fact531⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises569 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  Core.mk_realises 4225043 (dec_true Shared03.fact559) (dec_true Shared03.fact562) (dec_false Shared03.fact549) (dec_false Shared03.fact563) (dec_true Shared03.fact545) (dec_false Shared03.fact564) (dec_false Shared03.fact557) (dec_false Shared03.fact526) (dec_false Shared03.fact552) (dec_false Shared03.fact527) (dec_false Shared03.fact532) (dec_true Shared03.fact541) (dec_true Shared03.fact535) (dec_true Shared03.fact550) (dec_true Shared03.fact538) (dec_false Shared03.fact533) (dec_false Shared03.fact551) (dec_false Shared03.fact565) (dec_false Shared03.fact546) (dec_false Shared03.fact542) (dec_false Shared03.fact548) (dec_false Shared03.fact554) (dec_true Shared03.fact531)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow569 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared03.fact561, realises569⟩
-- 00001100000000010000001: sum(spec-reals, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness583 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises583 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  Core.mk_realises 4227120 (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_true fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_true fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow583 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact774, realises583⟩
-- 10001100000000010000001: closed-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness584 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises584 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  Core.mk_realises 4227121 (dec_true fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_true fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_true fact797)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow584 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact798, realises584⟩
-- 11001100000000010000001: sum(opc-arens-fort, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness585 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises585 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  Core.mk_realises 4227123 (dec_true fact799) (dec_true fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_true fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow585 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact822, realises585⟩
-- 11101100000000010000001: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness586 : (TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Countable (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (BaireSpace (TopologyByExample.CocountableTopology ℝ)) := ⟨fact532, fact520, fact524, fact518, fact521, fact525, fact517, fact530, fact533, fact536, fact535, fact540, fact543, fact546, fact548, fact765, fact551, fact554, fact542, fact558, fact562, fact564, fact566⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises586 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  Core.mk_realises 4227127 (dec_true fact532) (dec_true fact520) (dec_true fact524) (dec_false fact518) (dec_true fact521) (dec_true fact525) (dec_false fact517) (dec_false fact530) (dec_false fact533) (dec_false fact536) (dec_false fact535) (dec_false fact540) (dec_false fact543) (dec_false fact546) (dec_false fact548) (dec_true fact765) (dec_false fact551) (dec_false fact554) (dec_false fact542) (dec_false fact558) (dec_false fact562) (dec_false fact564) (dec_true fact566)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow586 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact539, realises586⟩
-- 00001100000010010000001: open-extension(sum(spec-reals, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness600 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact823, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises600 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  Core.mk_realises 4231216 (dec_false fact823) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_true fact829) (dec_true fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_true fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow600 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact848, realises600⟩
-- 10001100000010010000001: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness601 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises601 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  Core.mk_realises 4231217 (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853) (dec_true fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow601 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact872, realises601⟩
-- 10000000000111110000001: closed-extension(sum(either-or, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness648 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact873, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises648 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  Core.mk_realises 4257793 (dec_true fact873) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_true fact887) (dec_true fact888) (dec_true fact889) (dec_true fact890) (dec_true fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow648 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact899, realises648⟩
-- 00001000000111110000001: sum(either-or, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness649 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises649 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  Core.mk_realises 4257808 (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_true fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_true fact911) (dec_true fact912) (dec_true fact913) (dec_true fact914) (dec_true fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow649 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact923, realises649⟩
-- 10001000000111110000001: sum(either-or, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness650 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises650 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  Core.mk_realises 4257809 (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_true fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_true fact935) (dec_true fact936) (dec_true fact937) (dec_true fact938) (dec_true fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow650 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact947, realises650⟩
-- 10000000000111111000001: closed-extension(product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness660 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact948, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises660 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  Core.mk_realises 4323329 (dec_true fact948) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_true fact961) (dec_true fact962) (dec_true fact963) (dec_true fact964) (dec_true fact965) (dec_true fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_true fact972)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow660 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact973, realises660⟩
-- 00001000000111111000001: product(cofinite-reals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness661 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) := ⟨Shared02.fact588, Shared02.fact591, Shared02.fact582, Shared02.fact593, Shared02.fact578, Shared02.fact594, Shared02.fact586, Shared02.fact558, Shared02.fact584, Shared02.fact559, Shared02.fact566, Shared02.fact574, Shared02.fact571, Shared02.fact583, Shared02.fact572, Shared02.fact568, Shared02.fact567, Shared02.fact597, Shared02.fact579, Shared02.fact575, Shared02.fact580, Shared02.fact585, Shared02.fact565⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises661 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  Core.mk_realises 4323344 (dec_false Shared02.fact588) (dec_false Shared02.fact591) (dec_false Shared02.fact582) (dec_false Shared02.fact593) (dec_true Shared02.fact578) (dec_false Shared02.fact594) (dec_false Shared02.fact586) (dec_false Shared02.fact558) (dec_false Shared02.fact584) (dec_false Shared02.fact559) (dec_false Shared02.fact566) (dec_true Shared02.fact574) (dec_true Shared02.fact571) (dec_true Shared02.fact583) (dec_true Shared02.fact572) (dec_true Shared02.fact568) (dec_true Shared02.fact567) (dec_false Shared02.fact597) (dec_false Shared02.fact579) (dec_false Shared02.fact575) (dec_false Shared02.fact580) (dec_false Shared02.fact585) (dec_true Shared02.fact565)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow661 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact589, realises661⟩
-- 10001000000111111000001: open-extension(cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness662 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) := ⟨Shared02.fact249, Shared02.fact252, Shared02.fact242, Shared02.fact253, Shared02.fact236, Shared02.fact254, Shared02.fact248, Shared02.fact213, Shared02.fact246, Shared02.fact220, Shared02.fact223, Shared02.fact231, fact974, Shared02.fact243, Shared02.fact228, Shared02.fact226, fact975, Shared02.fact255, Shared02.fact239, Shared02.fact235, Shared02.fact240, Shared02.fact247, Shared02.fact222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises662 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  Core.mk_realises 4323345 (dec_true Shared02.fact249) (dec_false Shared02.fact252) (dec_false Shared02.fact242) (dec_false Shared02.fact253) (dec_true Shared02.fact236) (dec_false Shared02.fact254) (dec_false Shared02.fact248) (dec_false Shared02.fact213) (dec_false Shared02.fact246) (dec_false Shared02.fact220) (dec_false Shared02.fact223) (dec_true Shared02.fact231) (dec_true fact974) (dec_true Shared02.fact243) (dec_true Shared02.fact228) (dec_true Shared02.fact226) (dec_true fact975) (dec_false Shared02.fact255) (dec_false Shared02.fact239) (dec_false Shared02.fact235) (dec_false Shared02.fact240) (dec_false Shared02.fact247) (dec_true Shared02.fact222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow662 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℝ)), inferInstance, Shared02.fact251, realises662⟩
-- 11001000000111111000001: cofinite-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness663 : (TopologyByExample.TDSpace (CofiniteTopology ℝ)) ∧ (T1Space (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℝ))) ∧ (¬(T2Space (CofiniteTopology ℝ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ)) ∧ (CompactSpace (CofiniteTopology ℝ)) ∧ (LocallyCompactSpace (CofiniteTopology ℝ)) ∧ (PrespectralSpace (CofiniteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℝ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℝ))) ∧ (¬(Finite (CofiniteTopology ℝ))) ∧ (¬(Countable (CofiniteTopology ℝ))) ∧ (¬(FirstCountableTopology (CofiniteTopology ℝ))) ∧ (¬(SecondCountableTopology (CofiniteTopology ℝ))) ∧ (BaireSpace (CofiniteTopology ℝ)) := ⟨Shared03.fact558, Shared03.fact543, Shared02.fact581, Shared02.fact592, Shared03.fact544, Shared03.fact555, Shared03.fact556, Shared02.fact212, Shared02.fact245, Shared02.fact219, Shared02.fact218, Shared03.fact540, Shared03.fact534, Shared03.fact539, Shared03.fact537, Shared02.fact225, Shared03.fact536, Shared02.fact596, Shared02.fact238, Shared02.fact234, Shared03.fact547, Shared03.fact553, Shared03.fact528⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises663 : Core.studyRow (CofiniteTopology ℝ) = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  Core.mk_realises 4323347 (dec_true Shared03.fact558) (dec_true Shared03.fact543) (dec_false Shared02.fact581) (dec_false Shared02.fact592) (dec_true Shared03.fact544) (dec_false Shared03.fact555) (dec_false Shared03.fact556) (dec_false Shared02.fact212) (dec_false Shared02.fact245) (dec_false Shared02.fact219) (dec_false Shared02.fact218) (dec_true Shared03.fact540) (dec_true Shared03.fact534) (dec_true Shared03.fact539) (dec_true Shared03.fact537) (dec_true Shared02.fact225) (dec_true Shared03.fact536) (dec_false Shared02.fact596) (dec_false Shared02.fact238) (dec_false Shared02.fact234) (dec_false Shared03.fact547) (dec_false Shared03.fact553) (dec_true Shared03.fact528)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow663 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℝ), inferInstance, Shared03.fact560, realises663⟩
-- 11111110000000010100001: cohen-modified-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness670 : (TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank) ∧ (T1Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank) ∧ (T2Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(CompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(PrespectralSpace TopologyByExample.CohenModifiedPlank)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(Finite TopologyByExample.CohenModifiedPlank)) ∧ (¬(Countable TopologyByExample.CohenModifiedPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (BaireSpace TopologyByExample.CohenModifiedPlank) := ⟨fact978, fact977, fact979, fact976, fact980, fact981, fact982, fact984, fact985, fact989, fact988, fact990, fact991, fact987, fact992, fact993, fact994, fact995, fact997, fact996, fact983, fact998, fact1000⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises670 : Core.studyRow (TopologyByExample.CohenModifiedPlank) = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  Core.mk_realises 4358271 (dec_true fact978) (dec_true fact977) (dec_true fact979) (dec_true fact976) (dec_true fact980) (dec_true fact981) (dec_true fact982) (dec_false fact984) (dec_false fact985) (dec_false fact989) (dec_false fact988) (dec_false fact990) (dec_false fact991) (dec_false fact987) (dec_false fact992) (dec_true fact993) (dec_false fact994) (dec_true fact995) (dec_false fact997) (dec_false fact996) (dec_false fact983) (dec_false fact998) (dec_true fact1000)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow670 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CohenModifiedPlank), inferInstance, fact1001, realises670⟩
-- 00000000011101100000101: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness789 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises789 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  Core.mk_realises 5271040 (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1011) (dec_true fact1012) (dec_true fact1013) (dec_false fact1014) (dec_true fact1015) (dec_true fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1023) (dec_true fact1024)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow789 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1025, realises789⟩
-- 10000001011101100000101: sum(discrete-reals, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness790 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises790 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  Core.mk_realises 5271169 (dec_true fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_true fact1035) (dec_true fact1036) (dec_true fact1037) (dec_false fact1038) (dec_true fact1039) (dec_true fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046) (dec_false fact1047) (dec_true fact1048)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow790 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1049, realises790⟩
-- 00000000111101100000101: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness791 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1060, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises791 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  Core.mk_realises 5271296 (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_true fact1060) (dec_true fact1062) (dec_true fact1063) (dec_false fact1064) (dec_true fact1065) (dec_true fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_true fact1072) (dec_false fact1073) (dec_true fact1074)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow791 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1075, realises791⟩
-- 00001110111101100000101: sum(nat-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness792 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises792 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  Core.mk_realises 5271408 (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_true fact1081) (dec_true fact1082) (dec_false fact1083) (dec_true fact1084) (dec_true fact1085) (dec_true fact1086) (dec_true fact1087) (dec_false fact1088) (dec_true fact1089) (dec_true fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_true fact1096) (dec_false fact1097) (dec_true fact1098)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow792 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1099, realises792⟩
-- 10000001111101100000101: sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness793 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1100, Shared00.fact1032, Shared00.fact1010, Shared00.fact1034, Shared00.fact1003, Shared00.fact1035, Shared00.fact1028, fact1101, Shared00.fact1023, fact1059, fact1061, Shared00.fact999, Shared00.fact984, Shared00.fact1012, Shared00.fact994, Shared00.fact980, Shared00.fact1015, Shared00.fact1038, Shared00.fact1005, Shared00.fact1002, Shared00.fact1008, Shared00.fact1027, Shared00.fact978⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises793 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  Core.mk_realises 5271425 (dec_true fact1100) (dec_false Shared00.fact1032) (dec_false Shared00.fact1010) (dec_false Shared00.fact1034) (dec_false Shared00.fact1003) (dec_false Shared00.fact1035) (dec_false Shared00.fact1028) (dec_true fact1101) (dec_true Shared00.fact1023) (dec_true fact1059) (dec_true fact1061) (dec_true Shared00.fact999) (dec_false Shared00.fact984) (dec_true Shared00.fact1012) (dec_true Shared00.fact994) (dec_false Shared00.fact980) (dec_false Shared00.fact1015) (dec_false Shared00.fact1038) (dec_false Shared00.fact1005) (dec_false Shared00.fact1002) (dec_true Shared00.fact1008) (dec_false Shared00.fact1027) (dec_true Shared00.fact978)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow793 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, Shared00.fact1031, realises793⟩
-- 10001111111101100000101: product(poset-two-zeros, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness794 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) := ⟨fact230, Shared02.fact663, Shared02.fact644, Shared02.fact665, Shared02.fact638, Shared02.fact666, Shared02.fact654, fact235, Shared02.fact648, Shared02.fact605, Shared02.fact620, Shared02.fact632, Shared02.fact625, Shared02.fact645, Shared02.fact628, Shared02.fact622, Shared02.fact647, Shared02.fact670, Shared02.fact639, Shared02.fact634, Shared02.fact642, Shared02.fact651, Shared02.fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises794 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  Core.mk_realises 5271537 (dec_true fact230) (dec_false Shared02.fact663) (dec_false Shared02.fact644) (dec_false Shared02.fact665) (dec_true Shared02.fact638) (dec_true Shared02.fact666) (dec_true Shared02.fact654) (dec_true fact235) (dec_true Shared02.fact648) (dec_true Shared02.fact605) (dec_true Shared02.fact620) (dec_true Shared02.fact632) (dec_false Shared02.fact625) (dec_true Shared02.fact645) (dec_true Shared02.fact628) (dec_false Shared02.fact622) (dec_false Shared02.fact647) (dec_false Shared02.fact670) (dec_false Shared02.fact639) (dec_false Shared02.fact634) (dec_true Shared02.fact642) (dec_false Shared02.fact651) (dec_true Shared02.fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow794 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)), inferInstance, Shared02.fact657, realises794⟩
-- 00000000011101110000101: sum(discrete-reals, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness857 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises857 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  Core.mk_realises 5303808 (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_true fact1112) (dec_true fact1113) (dec_false fact1114) (dec_true fact1115) (dec_true fact1116) (dec_true fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_true fact1124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow857 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1125, realises857⟩
-- 10000001011101110000101: sum(discrete-reals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness858 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises858 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  Core.mk_realises 5303937 (dec_true fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_true fact1133) (dec_false fact1134) (dec_true fact1135) (dec_true fact1136) (dec_true fact1137) (dec_false fact1138) (dec_true fact1139) (dec_true fact1140) (dec_true fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146) (dec_false fact1147) (dec_true fact1148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow858 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1149, realises858⟩
-- 00000000111101110000101: sum(nat-top-scott, sum(discrete-reals, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness859 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1160, fact1162, fact1163, fact1164, fact1165, fact1167, fact1169, fact1170, fact1171, fact1172, fact1173, fact1175, fact1176, fact1177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises859 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  Core.mk_realises 5304064 (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_true fact1158) (dec_true fact1160) (dec_true fact1162) (dec_true fact1163) (dec_false fact1164) (dec_true fact1165) (dec_true fact1167) (dec_true fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1175) (dec_false fact1176) (dec_true fact1177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow859 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1178, realises859⟩
-- 00001110111101110000101: sum(nat-top-scott, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness860 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises860 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  Core.mk_realises 5304176 (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_true fact1183) (dec_true fact1184) (dec_true fact1185) (dec_false fact1186) (dec_true fact1187) (dec_true fact1188) (dec_true fact1189) (dec_true fact1190) (dec_false fact1191) (dec_true fact1192) (dec_true fact1193) (dec_true fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_false fact1200) (dec_true fact1201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow860 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1202, realises860⟩
-- 10000001111101110000101: sum(discrete-reals, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness861 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1203, Shared01.fact910, Shared01.fact885, Shared01.fact912, Shared01.fact880, Shared01.fact913, Shared01.fact906, fact1204, Shared01.fact899, fact1159, fact1161, Shared01.fact876, Shared01.fact867, Shared01.fact886, fact1166, fact1168, Shared01.fact888, Shared01.fact916, Shared01.fact881, Shared01.fact878, fact1174, Shared01.fact902, Shared01.fact864⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises861 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  Core.mk_realises 5304193 (dec_true fact1203) (dec_false Shared01.fact910) (dec_false Shared01.fact885) (dec_false Shared01.fact912) (dec_false Shared01.fact880) (dec_false Shared01.fact913) (dec_false Shared01.fact906) (dec_true fact1204) (dec_true Shared01.fact899) (dec_true fact1159) (dec_true fact1161) (dec_true Shared01.fact876) (dec_false Shared01.fact867) (dec_true Shared01.fact886) (dec_true fact1166) (dec_true fact1168) (dec_false Shared01.fact888) (dec_false Shared01.fact916) (dec_false Shared01.fact881) (dec_false Shared01.fact878) (dec_true fact1174) (dec_false Shared01.fact902) (dec_true Shared01.fact864)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow861 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared01.fact908, realises861⟩
-- 11111111111101110100101: discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness886 : (TopologyByExample.TDSpace (WithDiscreteTopology ℝ)) ∧ (T1Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (WithDiscreteTopology ℝ)) ∧ (T2Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (WithDiscreteTopology ℝ)) ∧ (AlexandrovDiscrete (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.BSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ)) ∧ (¬(CompactSpace (WithDiscreteTopology ℝ))) ∧ (LocallyCompactSpace (WithDiscreteTopology ℝ)) ∧ (PrespectralSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) ∧ (¬(Finite (WithDiscreteTopology ℝ))) ∧ (¬(Countable (WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (WithDiscreteTopology ℝ))) ∧ (BaireSpace (WithDiscreteTopology ℝ)) := ⟨Shared03.fact88, Shared03.fact79, Shared03.fact69, Shared03.fact68, Shared03.fact80, Shared03.fact89, Shared03.fact86, Shared03.fact62, Shared03.fact84, Shared03.fact63, Shared03.fact66, Shared03.fact77, Shared03.fact72, Shared03.fact76, Shared03.fact73, Shared03.fact70, Shared03.fact82, Shared03.fact61, Shared03.fact71, Shared03.fact78, Shared03.fact81, Shared03.fact85, Shared03.fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises886 : Core.studyRow (WithDiscreteTopology ℝ) = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  Core.mk_realises 5435391 (dec_true Shared03.fact88) (dec_true Shared03.fact79) (dec_true Shared03.fact69) (dec_true Shared03.fact68) (dec_true Shared03.fact80) (dec_true Shared03.fact89) (dec_true Shared03.fact86) (dec_true Shared03.fact62) (dec_true Shared03.fact84) (dec_true Shared03.fact63) (dec_true Shared03.fact66) (dec_true Shared03.fact77) (dec_false Shared03.fact72) (dec_true Shared03.fact76) (dec_true Shared03.fact73) (dec_true Shared03.fact70) (dec_false Shared03.fact82) (dec_true Shared03.fact61) (dec_false Shared03.fact71) (dec_false Shared03.fact78) (dec_true Shared03.fact81) (dec_false Shared03.fact85) (dec_true Shared03.fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow886 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  ⟨(WithDiscreteTopology ℝ), inferInstance, Shared03.fact87, realises886⟩
-- 11001110000101100000111: product(discrete-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness933 : (TopologyByExample.TDSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact383, fact385, fact1205, fact1206, fact389, fact1208, fact1207, fact1209, fact1210, fact1211, fact1212, fact397, fact401, fact403, fact405, fact407, fact409, fact1213, fact1214, fact413, fact415, fact417, fact1215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises933 : Core.studyRow ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  Core.mk_realises 7366771 (dec_true fact383) (dec_true fact385) (dec_false fact1205) (dec_false fact1206) (dec_true fact389) (dec_true fact1208) (dec_true fact1207) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_true fact397) (dec_false fact401) (dec_true fact403) (dec_true fact405) (dec_false fact407) (dec_false fact409) (dec_false fact1213) (dec_false fact1214) (dec_false fact413) (dec_true fact415) (dec_true fact417) (dec_true fact1215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow933 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact420, realises933⟩
-- 10001000000101100001111: closed-extension(sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1031 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact1216, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1031 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  Core.mk_realises 7890961 (dec_true fact1216) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_true fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_false fact1229) (dec_true fact1230) (dec_true fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_true fact1237) (dec_true fact1238) (dec_true fact1239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1031 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))), inferInstance, fact1240, realises1031⟩
-- 11001110000101100001111: sum(discrete-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1034 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact422, fact424, fact1241, fact1242, fact428, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact436, fact438, fact440, fact442, fact444, fact446, fact1250, fact1251, fact450, fact452, fact454, fact1252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1034 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  Core.mk_realises 7891059 (dec_true fact422) (dec_true fact424) (dec_false fact1241) (dec_false fact1242) (dec_true fact428) (dec_true fact1244) (dec_true fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_true fact436) (dec_false fact438) (dec_true fact440) (dec_true fact442) (dec_false fact444) (dec_false fact446) (dec_false fact1250) (dec_false fact1251) (dec_true fact450) (dec_true fact452) (dec_true fact454) (dec_true fact1252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1034 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact457, realises1034⟩
-- 10001110000101110001111: sum(khalimsky-line, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1076 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) := ⟨fact1253, fact1254, fact1255, fact1256, fact1257, fact1259, fact1261, fact1264, fact1266, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1076 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))) = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  Core.mk_realises 7923825 (dec_true fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_true fact1259) (dec_true fact1261) (dec_false fact1264) (dec_false fact1266) (dec_false fact1269) (dec_false fact1270) (dec_true fact1271) (dec_false fact1272) (dec_true fact1273) (dec_true fact1274) (dec_true fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_true fact1279) (dec_true fact1280) (dec_true fact1281) (dec_true fact1283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1076 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))), inferInstance, fact1284, realises1076⟩
-- 10001110000111110001111: open-extension(one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1090 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) := ⟨fact1285, fact1295, fact1303, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1304, fact1318, fact1296, fact1319, fact1320, fact1302, fact1293, fact1305, fact1321, fact1322, fact1323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1090 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint (ℕ))) = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  Core.mk_realises 7927921 (dec_true fact1285) (dec_false fact1295) (dec_false fact1303) (dec_false fact1309) (dec_true fact1310) (dec_true fact1311) (dec_true fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_true fact1304) (dec_true fact1318) (dec_true fact1296) (dec_true fact1319) (dec_false fact1320) (dec_false fact1302) (dec_false fact1293) (dec_true fact1305) (dec_true fact1321) (dec_true fact1322) (dec_true fact1323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1090 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint (ℕ))), inferInstance, fact1324, realises1090⟩
-- 00001000000111111001111: closed-extension(product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1101 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1325, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1101 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  Core.mk_realises 7993360 (dec_false fact1325) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_true fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact1338) (dec_true fact1339) (dec_true fact1340) (dec_true fact1341) (dec_true fact1342) (dec_true fact1343) (dec_false fact1344) (dec_false fact1345) (dec_true fact1346) (dec_true fact1347) (dec_true fact1348) (dec_true fact1349)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1350, realises1101⟩
-- 10001000000111111001111: closed-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1102 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) := ⟨fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1102 : Core.studyRow (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)) = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  Core.mk_realises 7993361 (dec_true fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_true fact1362) (dec_true fact1363) (dec_true fact1364) (dec_true fact1365) (dec_true fact1366) (dec_true fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_true fact1371) (dec_true fact1372) (dec_true fact1373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (CofiniteTopology ℕ)), inferInstance, fact1374, realises1102⟩
-- 11111110000101110101111: sum(discrete-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1112 : (TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T2Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(Finite ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((ℕ) ⊕ (OnePoint (ℕ)))) := ⟨fact1375, fact1376, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1112 : Core.studyRow ((ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  Core.mk_realises 8054911 (dec_true fact1375) (dec_true fact1376) (dec_true fact1378) (dec_true fact1379) (dec_true fact1380) (dec_true fact1381) (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_true fact1387) (dec_false fact1388) (dec_true fact1389) (dec_true fact1390) (dec_true fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_true fact1395) (dec_true fact1396) (dec_true fact1397) (dec_true fact1398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact1399, realises1112⟩
-- 11111111111101110101111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1113 : (TopologyByExample.TDSpace ℕ) ∧ (T1Space ℕ) ∧ (TopologyByExample.KCSpace ℕ) ∧ (T2Space ℕ) ∧ (TopologyByExample.DSpace ℕ) ∧ (TopologyByExample.WellFilteredSpace ℕ) ∧ (TopologyByExample.SoberSpace ℕ) ∧ (AlexandrovDiscrete ℕ) ∧ (TopologyByExample.ScottTopologySpace ℕ) ∧ (TopologyByExample.BSpace ℕ) ∧ (TopologyByExample.CSpace ℕ) ∧ (TopologyByExample.CoreCompactSpace ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (PrespectralSpace ℕ) ∧ (TopologyByExample.CoherentSpace ℕ) ∧ (¬(TopologicalSpace.NoetherianSpace ℕ)) ∧ (ZeroDimensionalSpace ℕ) ∧ (¬(Finite ℕ)) ∧ (Countable ℕ) ∧ (FirstCountableTopology ℕ) ∧ (SecondCountableTopology ℕ) ∧ (BaireSpace ℕ) := ⟨Shared03.fact57, Shared03.fact49, Shared03.fact38, Shared03.fact37, Shared03.fact50, fact1243, Shared03.fact55, Shared03.fact33, fact1402, fact1400, fact1401, Shared03.fact45, Shared03.fact41, Shared03.fact43, Shared03.fact44, Shared03.fact39, Shared03.fact53, Shared03.fact32, Shared03.fact40, Shared03.fact46, Shared03.fact52, Shared03.fact51, Shared03.fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1113 : Core.studyRow (ℕ) = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  Core.mk_realises 8056831 (dec_true Shared03.fact57) (dec_true Shared03.fact49) (dec_true Shared03.fact38) (dec_true Shared03.fact37) (dec_true Shared03.fact50) (dec_true fact1243) (dec_true Shared03.fact55) (dec_true Shared03.fact33) (dec_true fact1402) (dec_true fact1400) (dec_true fact1401) (dec_true Shared03.fact45) (dec_false Shared03.fact41) (dec_true Shared03.fact43) (dec_true Shared03.fact44) (dec_true Shared03.fact39) (dec_false Shared03.fact53) (dec_true Shared03.fact32) (dec_false Shared03.fact40) (dec_true Shared03.fact46) (dec_true Shared03.fact52) (dec_true Shared03.fact51) (dec_true Shared03.fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared03.fact56, realises1113⟩
-- 11111110000111110101111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1114 : (TopologyByExample.TDSpace (OnePoint (ℕ))) ∧ (T1Space (OnePoint (ℕ))) ∧ (TopologyByExample.KCSpace (OnePoint (ℕ))) ∧ (T2Space (OnePoint (ℕ))) ∧ (TopologyByExample.DSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (ℕ))) ∧ (TopologyByExample.SoberSpace (OnePoint (ℕ))) ∧ (¬(AlexandrovDiscrete (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint (ℕ))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (PrespectralSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CoherentSpace (OnePoint (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (SecondCountableTopology (OnePoint (ℕ))) ∧ (BaireSpace (OnePoint (ℕ))) := ⟨fact148, fact147, fact1377, fact1297, fact153, fact1258, fact1260, fact1263, fact1265, fact1268, fact1267, fact165, fact162, fact164, fact170, fact172, fact174, fact169, fact1292, fact178, fact505, fact508, fact1282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1114 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  Core.mk_realises 8059007 (dec_true fact148) (dec_true fact147) (dec_true fact1377) (dec_true fact1297) (dec_true fact153) (dec_true fact1258) (dec_true fact1260) (dec_false fact1263) (dec_false fact1265) (dec_false fact1268) (dec_false fact1267) (dec_true fact165) (dec_true fact162) (dec_true fact164) (dec_true fact170) (dec_true fact172) (dec_false fact174) (dec_true fact169) (dec_false fact1292) (dec_true fact178) (dec_true fact505) (dec_true fact508) (dec_true fact1282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, fact183, realises1114⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
