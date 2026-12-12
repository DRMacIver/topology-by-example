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
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp3 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp4 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp5 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp6 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp7 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp10 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp11 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp12 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp14 := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp15 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp17 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp18 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp19 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp20 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))
private noncomputable abbrev sp22 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp25 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp26 := (TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp28 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp29 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp31 := (ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp34 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp35 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp36 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev sp37 := (WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (CofiniteTopology ℝ))
private noncomputable abbrev sp39 := (TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp40 := (CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp41 := (CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp42 := (CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp43 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp44 := (CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp45 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp46 := (TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp48 := (TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp49 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp50 := (CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp51 := (CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp52 := (CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp53 := (CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp54 := (TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp55 := (TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp56 := (ℕ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp57 := (TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp58 := (ℕ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension (OnePoint (ℕ))
private noncomputable abbrev sp60 := (CofiniteTopology ℕ) × (CofiniteTopology ℝ)
private noncomputable abbrev sp61 := (ℕ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp62 := (CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))
private noncomputable abbrev sp63 := (CofiniteTopology ℕ) ⊕ (ℕ)
private theorem fact0 : TopologyByExample.TDSpace (sp34) :=
  propLogic72 _ _ _ Shared01.fact813 Shared03.fact687 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact1 : ¬(T1Space (sp34)) :=
  propLogic71 _ _ _ Shared03.fact690 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact681 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact3 : ¬(T2Space (sp34)) :=
  propLogic71 _ _ _ Shared03.fact692 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact677 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact693 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact685 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic71 _ _ _ Shared03.fact662 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact683 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact663 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact666 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact11 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic72 _ _ _ Shared03.fact756 Shared03.fact675 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact12 : CompactSpace (sp34) :=
  propLogic72 _ _ _ Shared01.fact818 Shared03.fact672 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact13 : LocallyCompactSpace (sp34) :=
  propLogic72 _ _ _ Shared03.fact755 Shared03.fact682 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact14 : ¬(PrespectralSpace (sp34)) :=
  propLogic70 _ _ _ Shared01.fact805 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic70 _ _ _ Shared03.fact751 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic70 _ _ _ Shared01.fact1253 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact696 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact18 : ¬(Finite (sp34)) :=
  propLogic71 _ _ _ Shared03.fact678 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact19 : ¬(Countable (sp34)) :=
  propLogic71 _ _ _ Shared03.fact676 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact20 : ¬(FirstCountableTopology (sp34)) :=
  propLogic71 _ _ _ Shared03.fact679 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact21 : ¬(SecondCountableTopology (sp34)) :=
  propLogic71 _ _ _ Shared03.fact684 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact22 : ¬(BaireSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact665 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact23 : T0Space (sp34) :=
  propLogic72 _ _ _ Shared03.fact773 Shared03.fact688 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp52)))
private theorem fact24 : TopologyByExample.TDSpace (sp11) :=
  propLogic72 _ _ _ Shared01.fact267 Shared03.fact687 («conditional_rule.sum-t-d» (X := (sp47)) (Y := (sp52)))
private theorem fact25 : ¬(T1Space (sp11)) :=
  propLogic70 _ _ _ Shared01.fact269 («conditional_rule.sum-t1» (X := (sp47)) (Y := (sp52)))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic70 _ _ _ Shared01.fact249 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := (sp52)))
private theorem fact27 : ¬(T2Space (sp11)) :=
  propLogic70 _ _ _ Shared01.fact271 («conditional_rule.sum-t2» (X := (sp47)) (Y := (sp52)))
private theorem fact28 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic71 _ _ _ Shared03.fact677 («conditional_rule.sum-d-space» (X := (sp47)) (Y := (sp52)))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic71 _ _ _ Shared03.fact693 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := (sp52)))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic71 _ _ _ Shared03.fact685 («conditional_rule.sum-sober» (X := (sp47)) (Y := (sp52)))
private theorem fact31 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic71 _ _ _ Shared03.fact662 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := (sp52)))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic71 _ _ _ Shared03.fact683 («conditional_rule.sum-scott» (X := (sp47)) (Y := (sp52)))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic71 _ _ _ Shared03.fact663 («conditional_rule.sum-b-space» (X := (sp47)) (Y := (sp52)))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic71 _ _ _ Shared03.fact666 («conditional_rule.sum-c-space» (X := (sp47)) (Y := (sp52)))
private theorem fact35 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic72 _ _ _ Shared01.fact234 Shared03.fact675 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := (sp52)))
private theorem fact36 : CompactSpace (sp11) :=
  propLogic72 _ _ _ Shared01.fact225 Shared03.fact672 («conditional_rule.sum-compact» (X := (sp47)) (Y := (sp52)))
private theorem fact37 : LocallyCompactSpace (sp11) :=
  propLogic72 _ _ _ Shared01.fact250 Shared03.fact682 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := (sp52)))
private theorem fact38 : PrespectralSpace (sp11) :=
  propLogic72 _ _ _ Shared01.fact229 Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := (sp52)))
private theorem fact39 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic72 _ _ _ Shared01.fact222 Shared03.fact669 («conditional_rule.sum-coherent» (X := (sp47)) (Y := (sp52)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic70 _ _ _ Shared01.fact238 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := (sp52)))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic70 _ _ _ Shared01.fact282 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := (sp52)))
private theorem fact42 : ¬(Finite (sp11)) :=
  propLogic70 _ _ _ Shared01.fact239 («conditional_rule.sum-finite» (X := (sp47)) (Y := (sp52)))
private theorem fact43 : ¬(Countable (sp11)) :=
  propLogic70 _ _ _ Shared01.fact236 («conditional_rule.sum-countable» (X := (sp47)) (Y := (sp52)))
private theorem fact44 : ¬(FirstCountableTopology (sp11)) :=
  propLogic71 _ _ _ Shared03.fact679 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := (sp52)))
private theorem fact45 : ¬(SecondCountableTopology (sp11)) :=
  propLogic70 _ _ _ Shared01.fact256 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := (sp52)))
private theorem fact46 : ¬(BaireSpace (sp11)) :=
  propLogic71 _ _ _ Shared03.fact665 («conditional_rule.sum-baire» (X := (sp47)) (Y := (sp52)))
private theorem fact47 : T0Space (sp11) :=
  propLogic72 _ _ _ Shared01.fact268 Shared03.fact688 («conditional_rule.sum-t0» (X := (sp47)) (Y := (sp52)))
private theorem fact48 : TopologyByExample.TDSpace (sp16) :=
  propLogic24 _ _ _ Shared01.fact267 Shared03.fact21 («conditional_rule.sum-t-d» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact49 : ¬(T1Space (sp16)) :=
  propLogic23 _ _ _ Shared01.fact269 («conditional_rule.sum-t1» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact51 : ¬(T2Space (sp16)) :=
  propLogic18 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact52 : TopologyByExample.DSpace (sp16) :=
  propLogic24 _ _ _ Shared01.fact237 Shared03.fact13 («conditional_rule.sum-d-space» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact55 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic18 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact59 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic24 _ _ _ Shared01.fact234 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact60 : CompactSpace (sp16) :=
  propLogic24 _ _ _ Shared01.fact225 Shared03.fact7 («conditional_rule.sum-compact» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact61 : LocallyCompactSpace (sp16) :=
  propLogic24 _ _ _ Shared01.fact250 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact62 : PrespectralSpace (sp16) :=
  propLogic24 _ _ _ Shared01.fact229 Shared03.fact8 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact63 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic24 _ _ _ Shared01.fact222 Shared03.fact6 («conditional_rule.sum-coherent» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic23 _ _ _ Shared01.fact238 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact66 : ¬(Finite (sp16)) :=
  propLogic18 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact67 : ¬(Countable (sp16)) :=
  propLogic23 _ _ _ Shared01.fact236 («conditional_rule.sum-countable» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact68 : ¬(FirstCountableTopology (sp16)) :=
  propLogic18 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact69 : ¬(SecondCountableTopology (sp16)) :=
  propLogic18 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact70 : ¬(BaireSpace (sp16)) :=
  propLogic18 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact71 : T0Space (sp16) :=
  propLogic24 _ _ _ Shared01.fact268 Shared03.fact22 («conditional_rule.sum-t0» (X := (sp47)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact72 : TopologyByExample.TDSpace (sp60) :=
  propLogic9 _ _ _ Shared03.fact392 Shared03.fact326 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact73 : TopologyByExample.TDSpace (sp38) :=
  propLogic6 _ _ fact72 («conditional_rule.open-extension-t-d» (X := (sp60)))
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
private theorem condition76 : Nonempty (sp60) := by
  have h153 : Nonempty (CofiniteTopology ℕ) := condition74
  let : Nonempty (CofiniteTopology ℕ) := h153
  have h158 : Nonempty (CofiniteTopology ℝ) := condition75
  let : Nonempty (CofiniteTopology ℝ) := h158
  have h150 : Nonempty (sp60) := inferInstance
  exact h150
private theorem fact77 : ¬(T1Space (sp38)) :=
  have _h159 : Nonempty (sp60) := condition76
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact78 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h162 : Nonempty (sp60) := condition76
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact79 : ¬(T2Space (sp38)) :=
  have _h165 : Nonempty (sp60) := condition76
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact80 : TopologyByExample.DSpace (sp60) :=
  propLogic9 _ _ _ Shared03.fact365 Shared03.fact297 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact81 : TopologyByExample.DSpace (sp38) :=
  propLogic6 _ _ fact80 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact82 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  have _h173 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h174 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic28 _ _ _ _ _ Shared03.fact388 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact83 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic20 _ _ fact82 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact84 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  have _h179 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h180 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic17 _ _ _ Shared03.fact389 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact85 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic20 _ _ fact84 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact86 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h185 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h186 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic17 _ _ _ Shared03.fact626 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact87 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic20 _ _ fact86 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h191 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h192 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic28 _ _ _ _ _ Shared03.fact648 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact89 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic20 _ _ fact88 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact90 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h197 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h198 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic17 _ _ _ Shared03.fact629 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact91 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic20 _ _ fact90 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact92 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h203 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h204 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic17 _ _ _ Shared03.fact628 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact93 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic20 _ _ fact92 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact94 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic9 _ _ _ Shared03.fact614 Shared03.fact312 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact95 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic6 _ _ fact94 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact96 : CompactSpace (sp38) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact97 : LocallyCompactSpace (sp60) :=
  propLogic9 _ _ _ Shared03.fact613 Shared03.fact311 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact98 : LocallyCompactSpace (sp38) :=
  propLogic6 _ _ fact97 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact99 : PrespectralSpace (sp60) :=
  propLogic9 _ _ _ Shared03.fact611 Shared03.fact309 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact100 : PrespectralSpace (sp38) :=
  propLogic6 _ _ fact99 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact101 : TopologicalSpace.NoetherianSpace (sp60) :=
  propLogic9 _ _ _ Shared03.fact610 Shared03.fact306 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact102 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic5 _ _ fact101 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp60)))
private theorem fact103 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic6 _ _ fact102 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact104 : TopologicalSpace.NoetherianSpace (sp38) :=
  propLogic6 _ _ fact101 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact105 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h230 : Nonempty (sp60) := condition76
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact106 : ¬(Finite (sp60)) :=
  have _h234 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h235 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic17 _ _ _ Shared03.fact640 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact107 : ¬(Finite (sp38)) :=
  propLogic20 _ _ fact106 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact108 : ¬(Countable (sp60)) :=
  have _h240 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h241 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic25 _ _ _ Shared03.fact316 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact109 : ¬(Countable (sp38)) :=
  propLogic20 _ _ fact108 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact110 : ¬(FirstCountableTopology (sp60)) :=
  have _h246 : Nonempty (CofiniteTopology ℕ) := condition74
  propLogic26 _ _ Shared03.fact293 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact111 : ¬(FirstCountableTopology (sp38)) :=
  propLogic20 _ _ fact110 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact112 : ¬(SecondCountableTopology (sp60)) :=
  have _h251 : Nonempty (CofiniteTopology ℕ) := condition74
  propLogic26 _ _ Shared03.fact319 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact113 : ¬(SecondCountableTopology (sp38)) :=
  propLogic20 _ _ fact112 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact114 : ¬(BaireSpace (sp60)) :=
  have _h256 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h257 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic48 _ _ _ _ _ _ _ Shared03.fact354 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact115 : ¬(BaireSpace (sp38)) :=
  propLogic20 _ _ fact114 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact116 : T0Space (sp60) :=
  propLogic9 _ _ _ Shared03.fact396 Shared03.fact332 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact117 : T0Space (sp38) :=
  propLogic6 _ _ fact116 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact118 : T1Space (sp60) :=
  propLogic9 _ _ _ Shared03.fact351 Shared03.fact296 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact119 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h267 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h268 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic50 _ _ _ Shared03.fact643 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact120 : ¬(T2Space (sp60)) :=
  have _h271 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h272 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic17 _ _ _ Shared03.fact656 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact121 : CompactSpace (sp60) :=
  propLogic9 _ _ _ Shared03.fact608 Shared03.fact670 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact122 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h277 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h278 : Nonempty (CofiniteTopology ℝ) := condition75
  propLogic17 _ _ _ Shared03.fact660 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (CofiniteTopology ℝ)))
private theorem fact123 : TopologyByExample.TDSpace (sp31) :=
  propLogic72 _ _ _ Shared01.fact203 Shared00.fact902 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact124 : T1Space (sp31) :=
  propLogic72 _ _ _ Shared02.fact1093 Shared00.fact905 («conditional_rule.sum-t1» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact125 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic71 _ _ _ Shared00.fact894 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact126 : ¬(T2Space (sp31)) :=
  propLogic71 _ _ _ Shared00.fact906 («conditional_rule.sum-t2» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact127 : TopologyByExample.DSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact1094 Shared00.fact891 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact128 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic71 _ _ _ Shared00.fact907 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact129 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic71 _ _ _ Shared00.fact900 («conditional_rule.sum-sober» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact130 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic71 _ _ _ Shared00.fact872 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact131 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic71 _ _ _ Shared00.fact898 («conditional_rule.sum-scott» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact132 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic71 _ _ _ Shared00.fact873 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact133 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic71 _ _ _ Shared00.fact875 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact134 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact1085 Shared00.fact884 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact135 : ¬(CompactSpace (sp31)) :=
  propLogic70 _ _ _ Shared02.fact1067 («conditional_rule.sum-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact136 : LocallyCompactSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact1075 Shared00.fact895 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact137 : PrespectralSpace (sp31) :=
  propLogic72 _ _ _ Shared02.fact1076 Shared00.fact881 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact138 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic71 _ _ _ Shared00.fact877 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic70 _ _ _ Shared01.fact199 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic71 _ _ _ Shared00.fact908 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact141 : ¬(Finite (sp31)) :=
  propLogic70 _ _ _ Shared02.fact1066 («conditional_rule.sum-finite» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact142 : Countable (sp31) :=
  propLogic72 _ _ _ Shared01.fact192 Shared00.fact888 («conditional_rule.sum-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact143 : ¬(FirstCountableTopology (sp31)) :=
  propLogic71 _ _ _ Shared00.fact893 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact144 : ¬(SecondCountableTopology (sp31)) :=
  propLogic71 _ _ _ Shared00.fact899 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact145 : ¬(BaireSpace (sp31)) :=
  propLogic71 _ _ _ Shared00.fact874 («conditional_rule.sum-baire» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact146 : T0Space (sp31) :=
  propLogic72 _ _ _ Shared02.fact1126 Shared00.fact904 («conditional_rule.sum-t0» (X := (ℕ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact147 : TopologyByExample.TDSpace (sp56) :=
  propLogic24 _ _ _ Shared01.fact203 Shared03.fact21 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : T1Space (sp56) :=
  propLogic24 _ _ _ Shared02.fact1093 Shared03.fact12 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic18 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(T2Space (sp56)) :=
  propLogic18 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : TopologyByExample.DSpace (sp56) :=
  propLogic24 _ _ _ Shared02.fact1094 Shared03.fact13 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic18 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic18 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic18 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact155 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic18 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic18 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact157 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic18 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic24 _ _ _ Shared02.fact1085 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : ¬(CompactSpace (sp56)) :=
  propLogic23 _ _ _ Shared02.fact1067 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact160 : LocallyCompactSpace (sp56) :=
  propLogic24 _ _ _ Shared02.fact1075 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact161 : PrespectralSpace (sp56) :=
  propLogic24 _ _ _ Shared02.fact1076 Shared03.fact8 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact162 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic24 _ _ _ Shared01.fact185 Shared03.fact6 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact163 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic23 _ _ _ Shared01.fact199 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact164 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic18 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact165 : ¬(Finite (sp56)) :=
  propLogic18 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact166 : Countable (sp56) :=
  propLogic24 _ _ _ Shared01.fact192 Shared03.fact11 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact167 : ¬(FirstCountableTopology (sp56)) :=
  propLogic18 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact168 : ¬(SecondCountableTopology (sp56)) :=
  propLogic18 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact169 : ¬(BaireSpace (sp56)) :=
  propLogic18 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact170 : T0Space (sp56) :=
  propLogic24 _ _ _ Shared02.fact1126 Shared03.fact22 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact171 : T1Space (OnePoint (ℕ)) :=
  propLogic42 _ _ Shared02.fact1093 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact172 : TopologyByExample.TDSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ fact171 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint (ℕ))))
private theorem fact173 : TopologyByExample.TDSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact21 fact172 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact174 : T1Space (sp45) :=
  propLogic24 _ _ _ Shared03.fact12 fact171 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact175 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic23 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact176 : ¬(T2Space (sp45)) :=
  propLogic23 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact177 : TopologyByExample.DSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ fact171 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint (ℕ))))
private theorem fact178 : TopologyByExample.DSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact13 fact177 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact179 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic23 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact180 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic23 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact181 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic23 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact182 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic23 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact183 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic23 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact184 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic23 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact185 : RegularSpace (OnePoint (ℕ)) :=
  propLogic101 _ _ _ _ Shared02.fact1058 Shared01.fact204 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact186 : CompactSpace (OnePoint (ℕ)) :=
  propLogic21 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact187 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact188 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic9 _ _ _ fact185 fact187 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact189 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ fact188 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint (ℕ))))
private theorem fact190 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact10 fact189 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact191 : CompactSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact7 fact186 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact192 : LocallyCompactSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact9 fact188 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact193 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic95 _ _ _ Shared02.fact1072 Shared01.fact204 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact194 : PrespectralSpace (OnePoint (ℕ)) :=
  propLogic10 _ _ _ fact193 fact188 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact195 : PrespectralSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact8 fact194 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact196 : TopologyByExample.CoherentSpace (OnePoint (ℕ)) :=
  propLogic79 _ _ _ _ _ _ _ _ _ _ Shared02.fact1058 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact197 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic24 _ _ _ Shared03.fact6 fact196 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact198 : ¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ))) :=
  propLogic26 _ _ Shared01.fact199 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℕ)))
private theorem fact199 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic18 _ _ _ fact198 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact200 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic23 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact201 : ¬(Finite (sp45)) :=
  propLogic23 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact202 : Countable (OnePoint (ℕ)) :=
  propLogic42 _ _ Shared01.fact192 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact203 : Countable (sp45) :=
  propLogic24 _ _ _ Shared03.fact11 fact202 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact204 : ¬(FirstCountableTopology (sp45)) :=
  propLogic23 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact205 : ¬(SecondCountableTopology (sp45)) :=
  propLogic23 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact206 : ¬(BaireSpace (sp45)) :=
  propLogic23 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact207 : T0Space (OnePoint (ℕ)) :=
  propLogic42 _ _ Shared02.fact1126 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact208 : T0Space (sp45) :=
  propLogic24 _ _ _ Shared03.fact22 fact207 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (OnePoint (ℕ))))
private theorem fact209 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic18 _ _ _ Shared02.fact1123 («conditional_rule.sum-t-d» (X := (sp54)) (Y := (sp50)))
private theorem fact210 : ¬(T1Space (sp14)) :=
  propLogic18 _ _ _ Shared00.fact617 («conditional_rule.sum-t1» (X := (sp54)) (Y := (sp50)))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic18 _ _ _ Shared00.fact607 («conditional_rule.sum-kc-space» (X := (sp54)) (Y := (sp50)))
private theorem fact212 : ¬(T2Space (sp14)) :=
  propLogic18 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (sp54)) (Y := (sp50)))
private theorem fact213 : TopologyByExample.DSpace (sp54) :=
  propLogic9 _ _ _ Shared01.fact1017 Shared03.fact1045 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact214 : TopologyByExample.DSpace (sp14) :=
  propLogic24 _ _ _ fact213 Shared02.fact1098 («conditional_rule.sum-d-space» (X := (sp54)) (Y := (sp50)))
private theorem fact215 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic18 _ _ _ Shared02.fact1130 («conditional_rule.sum-well-filtered» (X := (sp54)) (Y := (sp50)))
private theorem fact216 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic18 _ _ _ Shared02.fact1121 («conditional_rule.sum-sober» (X := (sp54)) (Y := (sp50)))
private theorem fact217 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic18 _ _ _ Shared02.fact1050 («conditional_rule.sum-alexandrov» (X := (sp54)) (Y := (sp50)))
private theorem fact218 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic18 _ _ _ Shared02.fact1116 («conditional_rule.sum-scott» (X := (sp54)) (Y := (sp50)))
private theorem fact219 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic18 _ _ _ Shared02.fact1052 («conditional_rule.sum-b-space» (X := (sp54)) (Y := (sp50)))
private theorem fact220 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic18 _ _ _ Shared02.fact1054 («conditional_rule.sum-c-space» (X := (sp54)) (Y := (sp50)))
private theorem fact221 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic9 _ _ _ Shared03.fact756 Shared03.fact1022 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact222 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic24 _ _ _ fact221 Shared02.fact1088 («conditional_rule.sum-core-compact» (X := (sp54)) (Y := (sp50)))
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
private theorem fact225 : ¬(CompactSpace (sp54)) :=
  have _h483 : Nonempty TopologyByExample.Telophase := condition223
  have _h487 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic25 _ _ _ Shared03.fact1008 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact226 : ¬(CompactSpace (sp14)) :=
  propLogic23 _ _ _ fact225 («conditional_rule.sum-compact» (X := (sp54)) (Y := (sp50)))
private theorem fact227 : LocallyCompactSpace (sp54) :=
  propLogic9 _ _ _ Shared03.fact755 Shared03.fact998 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact228 : LocallyCompactSpace (sp14) :=
  propLogic24 _ _ _ fact227 Shared02.fact1109 («conditional_rule.sum-locally-compact» (X := (sp54)) (Y := (sp50)))
private theorem fact229 : ¬(PrespectralSpace (sp54)) :=
  have _h496 : Nonempty TopologyByExample.Telophase := condition223
  have _h497 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic17 _ _ _ Shared01.fact805 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact230 : ¬(PrespectralSpace (sp14)) :=
  propLogic23 _ _ _ fact229 («conditional_rule.sum-compact-open-basis» (X := (sp54)) (Y := (sp50)))
private theorem fact231 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h502 : Nonempty TopologyByExample.Telophase := condition223
  have _h503 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic58 _ _ _ _ _ Shared03.fact751 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact232 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic23 _ _ _ fact231 («conditional_rule.sum-coherent» (X := (sp54)) (Y := (sp50)))
private theorem fact233 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h508 : Nonempty TopologyByExample.Telophase := condition223
  have _h509 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic25 _ _ _ Shared03.fact1038 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact234 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic23 _ _ _ fact233 («conditional_rule.sum-noetherian» (X := (sp54)) (Y := (sp50)))
private theorem fact235 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic18 _ _ _ Shared00.fact623 («conditional_rule.sum-zero-dimensional» (X := (sp54)) (Y := (sp50)))
private theorem fact236 : ¬(Finite (sp14)) :=
  propLogic18 _ _ _ Shared02.fact1100 («conditional_rule.sum-finite» (X := (sp54)) (Y := (sp50)))
private theorem fact237 : ¬(Countable (sp54)) :=
  have _h518 : Nonempty TopologyByExample.Telophase := condition223
  have _h519 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic25 _ _ _ Shared03.fact1025 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact238 : ¬(Countable (sp14)) :=
  propLogic23 _ _ _ fact237 («conditional_rule.sum-countable» (X := (sp54)) (Y := (sp50)))
private theorem fact239 : FirstCountableTopology (sp54) :=
  propLogic9 _ _ _ Shared03.fact762 Shared03.fact1031 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact240 : FirstCountableTopology (sp14) :=
  propLogic24 _ _ _ fact239 Shared02.fact1106 («conditional_rule.sum-first-countable» (X := (sp54)) (Y := (sp50)))
private theorem fact241 : ¬(SecondCountableTopology (sp54)) :=
  have _h528 : Nonempty TopologyByExample.Telophase := condition223
  propLogic26 _ _ Shared03.fact1050 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact242 : ¬(SecondCountableTopology (sp14)) :=
  propLogic23 _ _ _ fact241 («conditional_rule.sum-second-countable» (X := (sp54)) (Y := (sp50)))
private theorem fact243 : ¬(BaireSpace (sp14)) :=
  propLogic18 _ _ _ Shared00.fact585 («conditional_rule.sum-baire» (X := (sp54)) (Y := (sp50)))
private theorem fact244 : T0Space (sp54) :=
  propLogic9 _ _ _ Shared03.fact773 Shared03.fact1054 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact245 : T0Space (sp14) :=
  propLogic24 _ _ _ fact244 Shared02.fact1128 («conditional_rule.sum-t0» (X := (sp54)) (Y := (sp50)))
private theorem fact246 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact1168 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact247 : ¬(T1Space (sp27)) :=
  propLogic71 _ _ _ Shared00.fact818 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact248 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact805 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact249 : ¬(T2Space (sp27)) :=
  propLogic71 _ _ _ Shared00.fact820 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact250 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact1155 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact251 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact1165 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact252 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact1166 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact253 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic70 _ _ _ Shared03.fact1132 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact254 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic72 _ _ _ Shared03.fact1162 Shared03.fact1047 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact255 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact1135 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact256 : TopologyByExample.CSpace (sp27) :=
  propLogic72 _ _ _ Shared03.fact1148 Shared03.fact1043 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact257 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic72 _ _ _ Shared03.fact1150 Shared03.fact1023 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact258 : ¬(CompactSpace (sp27)) :=
  propLogic71 _ _ _ Shared03.fact1009 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact259 : LocallyCompactSpace (sp27) :=
  propLogic72 _ _ _ Shared03.fact1149 Shared03.fact1036 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact260 : ¬(PrespectralSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact1134 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact261 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic71 _ _ _ Shared03.fact1005 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact262 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic71 _ _ _ Shared03.fact1039 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact825 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact264 : ¬(Finite (sp27)) :=
  propLogic71 _ _ _ Shared00.fact800 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact265 : ¬(Countable (sp27)) :=
  propLogic71 _ _ _ Shared03.fact1026 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact266 : FirstCountableTopology (sp27) :=
  propLogic72 _ _ _ Shared03.fact1157 Shared03.fact1032 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact267 : ¬(SecondCountableTopology (sp27)) :=
  propLogic71 _ _ _ Shared03.fact1051 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact268 : ¬(BaireSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact1137 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact269 : T0Space (sp27) :=
  propLogic72 _ _ _ Shared03.fact1129 Shared03.fact1055 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact270 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic20 _ _ fact246 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition271 : Nonempty TopologyByExample.RealScottSpace := by
  have h589 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition272 : Nonempty (sp27) := by
  have h590 : Nonempty TopologyByExample.RealScottSpace := condition271
  let : Nonempty TopologyByExample.RealScottSpace := h590
  have h588 : Nonempty (sp27) := inferInstance
  exact h588
private theorem fact273 : ¬(T1Space (sp9)) :=
  have _h591 : Nonempty (sp27) := condition272
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact274 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h594 : Nonempty (sp27) := condition272
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact275 : ¬(T2Space (sp9)) :=
  have _h597 : Nonempty (sp27) := condition272
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact276 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic20 _ _ fact250 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact277 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic20 _ _ fact251 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact278 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic20 _ _ fact252 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact279 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic20 _ _ fact253 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact280 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic6 _ _ fact254 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact281 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic20 _ _ fact255 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact282 : TopologyByExample.CSpace (sp9) :=
  propLogic6 _ _ fact256 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact283 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic6 _ _ fact257 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact284 : CompactSpace (sp9) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact285 : LocallyCompactSpace (sp9) :=
  propLogic6 _ _ fact259 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact286 : ¬(PrespectralSpace (sp9)) :=
  propLogic20 _ _ fact260 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact287 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic20 _ _ fact261 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact288 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic20 _ _ fact262 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact289 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h626 : Nonempty (sp27) := condition272
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact290 : ¬(Finite (sp9)) :=
  propLogic20 _ _ fact264 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact291 : ¬(Countable (sp9)) :=
  propLogic20 _ _ fact265 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact292 : FirstCountableTopology (sp9) :=
  propLogic6 _ _ fact266 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact293 : ¬(SecondCountableTopology (sp9)) :=
  propLogic20 _ _ fact267 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact294 : ¬(BaireSpace (sp9)) :=
  propLogic20 _ _ fact268 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact295 : T0Space (sp9) :=
  propLogic6 _ _ fact269 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact296 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic70 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact297 : ¬(T1Space (sp0)) :=
  propLogic70 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact298 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic70 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact299 : ¬(T2Space (sp0)) :=
  propLogic70 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact300 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic18 _ _ _ Shared00.fact502 («conditional_rule.sum-d-space» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact301 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic71 _ _ _ fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact302 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic18 _ _ _ Shared00.fact527 («conditional_rule.sum-well-filtered» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact303 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic71 _ _ _ fact302 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact304 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic18 _ _ _ Shared00.fact518 («conditional_rule.sum-sober» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact305 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic71 _ _ _ fact304 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact306 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic70 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact307 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic18 _ _ _ Shared00.fact514 («conditional_rule.sum-scott» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact308 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic71 _ _ _ fact307 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact309 : TopologyByExample.BSpace (sp5) :=
  propLogic24 _ _ _ Shared00.fact773 Shared00.fact480 («conditional_rule.sum-b-space» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact310 : TopologyByExample.BSpace (sp0) :=
  propLogic72 _ _ _ Shared03.fact128 fact309 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact311 : TopologyByExample.CSpace (sp5) :=
  propLogic24 _ _ _ Shared03.fact1043 Shared00.fact486 («conditional_rule.sum-c-space» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact312 : TopologyByExample.CSpace (sp0) :=
  propLogic72 _ _ _ Shared03.fact129 fact311 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact313 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic24 _ _ _ Shared03.fact1023 Shared00.fact497 («conditional_rule.sum-core-compact» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact314 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic72 _ _ _ Shared03.fact131 fact313 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact315 : ¬(CompactSpace (sp5)) :=
  propLogic23 _ _ _ Shared03.fact1009 («conditional_rule.sum-compact» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact316 : ¬(CompactSpace (sp0)) :=
  propLogic71 _ _ _ fact315 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact317 : LocallyCompactSpace (sp5) :=
  propLogic24 _ _ _ Shared03.fact1036 Shared00.fact513 («conditional_rule.sum-locally-compact» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : LocallyCompactSpace (sp0) :=
  propLogic72 _ _ _ Shared03.fact130 fact317 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact319 : PrespectralSpace (sp5) :=
  propLogic24 _ _ _ Shared03.fact1018 Shared00.fact494 («conditional_rule.sum-compact-open-basis» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact320 : PrespectralSpace (sp0) :=
  propLogic72 _ _ _ Shared03.fact510 fact319 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact321 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic23 _ _ _ Shared03.fact1005 («conditional_rule.sum-coherent» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact322 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic71 _ _ _ fact321 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact323 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic23 _ _ _ Shared03.fact1039 («conditional_rule.sum-noetherian» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact324 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic71 _ _ _ fact323 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact325 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic70 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact326 : ¬(Finite (sp0)) :=
  propLogic70 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact327 : ¬(Countable (sp5)) :=
  propLogic18 _ _ _ Shared00.fact500 («conditional_rule.sum-countable» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact328 : ¬(Countable (sp0)) :=
  propLogic71 _ _ _ fact327 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact329 : FirstCountableTopology (sp5) :=
  propLogic24 _ _ _ Shared03.fact1032 Shared00.fact508 («conditional_rule.sum-first-countable» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact330 : FirstCountableTopology (sp0) :=
  propLogic72 _ _ _ Shared03.fact516 fact329 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact331 : ¬(SecondCountableTopology (sp5)) :=
  propLogic18 _ _ _ Shared00.fact516 («conditional_rule.sum-second-countable» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact332 : ¬(SecondCountableTopology (sp0)) :=
  propLogic71 _ _ _ fact331 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact333 : ¬(BaireSpace (sp5)) :=
  propLogic18 _ _ _ Shared00.fact483 («conditional_rule.sum-baire» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact334 : ¬(BaireSpace (sp0)) :=
  propLogic71 _ _ _ fact333 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact335 : T0Space (sp5) :=
  propLogic24 _ _ _ Shared03.fact1055 Shared00.fact522 («conditional_rule.sum-t0» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact336 : T0Space (sp0) :=
  propLogic72 _ _ _ Shared03.fact98 fact335 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp5)))
private theorem fact337 : TopologyByExample.TDSpace (sp48) :=
  propLogic9 _ _ _ Shared03.fact488 Shared02.fact218 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact338 : TopologyByExample.TDSpace (sp5) :=
  propLogic24 _ _ _ fact337 Shared00.fact521 («conditional_rule.sum-t-d» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact339 : ¬(T1Space (sp5)) :=
  propLogic18 _ _ _ Shared00.fact524 («conditional_rule.sum-t1» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact340 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic18 _ _ _ Shared00.fact512 («conditional_rule.sum-kc-space» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact341 : ¬(T2Space (sp5)) :=
  propLogic18 _ _ _ Shared00.fact526 («conditional_rule.sum-t2» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact342 : AlexandrovDiscrete (sp48) :=
  propLogic9 _ _ _ Shared03.fact463 Shared03.fact1015 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact343 : AlexandrovDiscrete (sp5) :=
  propLogic24 _ _ _ fact342 Shared00.fact477 («conditional_rule.sum-alexandrov» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact344 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic18 _ _ _ Shared00.fact534 («conditional_rule.sum-zero-dimensional» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact345 : ¬(Finite (sp5)) :=
  propLogic18 _ _ _ Shared00.fact505 («conditional_rule.sum-finite» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact346 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic23 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact347 : ¬(T1Space (sp7)) :=
  propLogic23 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact348 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic23 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact349 : ¬(T2Space (sp7)) :=
  propLogic23 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact350 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic23 _ _ _ Shared03.fact155 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact351 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic18 _ _ _ fact350 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact352 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic23 _ _ _ Shared03.fact941 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact353 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic18 _ _ _ fact352 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact354 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic23 _ _ _ Shared03.fact942 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact355 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic18 _ _ _ fact354 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact356 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic23 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact357 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact937 Shared03.fact1047 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact358 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic24 _ _ _ Shared02.fact925 fact357 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact359 : TopologyByExample.BSpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact1064 Shared00.fact773 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact360 : TopologyByExample.BSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact128 fact359 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact361 : TopologyByExample.CSpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact1067 Shared03.fact1043 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact362 : TopologyByExample.CSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact129 fact361 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact363 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact141 Shared03.fact1023 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact364 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact131 fact363 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact365 : ¬(CompactSpace (sp28)) :=
  propLogic18 _ _ _ Shared03.fact1009 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact366 : ¬(CompactSpace (sp7)) :=
  propLogic18 _ _ _ fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact367 : LocallyCompactSpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact140 Shared03.fact1036 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact368 : LocallyCompactSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact130 fact367 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact369 : PrespectralSpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact673 Shared03.fact1018 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact370 : PrespectralSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact510 fact369 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact371 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic18 _ _ _ Shared03.fact1005 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact372 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic18 _ _ _ fact371 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact373 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic18 _ _ _ Shared03.fact1039 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact374 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic18 _ _ _ fact373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact375 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic23 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact376 : ¬(Finite (sp7)) :=
  propLogic23 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact377 : ¬(Countable (sp28)) :=
  propLogic18 _ _ _ Shared03.fact1026 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact378 : ¬(Countable (sp7)) :=
  propLogic18 _ _ _ fact377 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact379 : FirstCountableTopology (sp28) :=
  propLogic24 _ _ _ Shared03.fact932 Shared03.fact1032 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact380 : FirstCountableTopology (sp7) :=
  propLogic24 _ _ _ Shared03.fact516 fact379 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact381 : ¬(SecondCountableTopology (sp28)) :=
  propLogic18 _ _ _ Shared03.fact1051 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact382 : ¬(SecondCountableTopology (sp7)) :=
  propLogic18 _ _ _ fact381 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact383 : ¬(BaireSpace (sp28)) :=
  propLogic23 _ _ _ Shared03.fact664 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact384 : ¬(BaireSpace (sp7)) :=
  propLogic18 _ _ _ fact383 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact385 : T0Space (sp28) :=
  propLogic24 _ _ _ Shared03.fact198 Shared03.fact1055 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact386 : T0Space (sp7) :=
  propLogic24 _ _ _ Shared03.fact98 fact385 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp28)))
private theorem fact387 : TopologyByExample.TDSpace (sp28) :=
  propLogic24 _ _ _ Shared03.fact686 fact337 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact388 : ¬(T1Space (sp28)) :=
  propLogic23 _ _ _ Shared03.fact689 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact389 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic23 _ _ _ Shared03.fact1093 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact390 : ¬(T2Space (sp28)) :=
  propLogic23 _ _ _ Shared03.fact1102 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact391 : AlexandrovDiscrete (sp28) :=
  propLogic24 _ _ _ Shared03.fact139 fact342 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact392 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic23 _ _ _ Shared03.fact1106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact393 : ¬(Finite (sp28)) :=
  propLogic23 _ _ _ Shared03.fact1092 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact394 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
private theorem fact395 : T2Space TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact394 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact396 : T1Space TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact395 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
private theorem fact397 : TopologyByExample.TDSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact396 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.DoubleArrow)))
private theorem fact398 : TopologyByExample.TDSpace (sp26) :=
  propLogic72 _ _ _ fact397 Shared03.fact394 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact399 : T1Space (sp26) :=
  propLogic72 _ _ _ fact396 Shared03.fact619 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact400 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic71 _ _ _ Shared03.fact617 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact401 : ¬(T2Space (sp26)) :=
  propLogic71 _ _ _ Shared03.fact621 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact402 : TopologyByExample.DSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact396 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact403 : TopologyByExample.DSpace (sp26) :=
  propLogic72 _ _ _ fact402 Shared03.fact367 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact404 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic71 _ _ _ Shared03.fact402 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact405 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic71 _ _ _ Shared03.fact390 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact406 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
private theorem fact407 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
private theorem fact408 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic12 _ _ _ fact406 fact407 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact409 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ fact408 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact410 : ¬(AlexandrovDiscrete TopologyByExample.DoubleArrow) :=
  propLogic12 _ _ _ fact396 fact409 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact411 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic70 _ _ _ fact410 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact412 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow) :=
  propLogic7 _ _ _ fact397 fact410 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact413 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic70 _ _ _ fact412 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact414 : ¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow) :=
  propLogic7 _ _ _ fact397 fact410 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact415 : ¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ fact414 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact416 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic70 _ _ _ fact415 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact417 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic70 _ _ _ fact414 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact418 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h884 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h883 : CompactSpace TopologyByExample.DoubleArrow := propLogic5 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact418 h884
    exact h883
private theorem fact420 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact419 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact421 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic9 _ _ _ fact395 fact420 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact422 : LocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic9 _ _ _ fact421 fact420 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact423 : TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact422 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact424 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic72 _ _ _ fact423 Shared03.fact615 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact425 : CompactSpace (sp26) :=
  propLogic72 _ _ _ fact419 Shared03.fact609 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact426 : LocallyCompactSpace (sp26) :=
  propLogic72 _ _ _ fact422 Shared03.fact618 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact427 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact394 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact428 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic64 _ _ _ _ fact395 fact427 fact420 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
private theorem fact429 : PrespectralSpace TopologyByExample.DoubleArrow :=
  propLogic10 _ _ _ fact428 fact422 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.DoubleArrow)))
private theorem fact430 : PrespectralSpace (sp26) :=
  propLogic72 _ _ _ fact429 Shared03.fact612 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact431 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic71 _ _ _ Shared03.fact360 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact432 : TopologyByExample.SoberSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact395 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DoubleArrow)))
private theorem fact433 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
private theorem fact434 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
private theorem fact435 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow) :=
  propLogic102 _ _ _ _ fact432 fact433 fact434 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact436 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic70 _ _ _ fact435 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact437 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic71 _ _ _ Shared03.fact622 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact438 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ fact407 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact439 : ¬(Finite (sp26)) :=
  propLogic70 _ _ _ fact438 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact440 : ¬(Countable (sp26)) :=
  propLogic70 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact441 : FirstCountableTopology (sp26) :=
  propLogic72 _ _ _ fact433 Shared03.fact376 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact442 : ¬(SecondCountableTopology (sp26)) :=
  propLogic70 _ _ _ fact407 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact443 : ¬(BaireSpace (sp26)) :=
  propLogic71 _ _ _ Shared03.fact355 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact444 : T0Space TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact396 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
private theorem fact445 : T0Space (sp26) :=
  propLogic72 _ _ _ fact444 Shared03.fact398 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact446 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic23 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact447 : ¬(T1Space (sp4)) :=
  propLogic23 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact448 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic23 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact449 : ¬(T2Space (sp4)) :=
  propLogic23 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact450 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic71 _ _ _ Shared00.fact502 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic18 _ _ _ fact450 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact452 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic71 _ _ _ Shared00.fact527 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic18 _ _ _ fact452 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact454 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic71 _ _ _ Shared00.fact518 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact455 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic18 _ _ _ fact454 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact456 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic23 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact457 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic71 _ _ _ Shared00.fact514 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic18 _ _ _ fact457 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact459 : TopologyByExample.BSpace (sp17) :=
  propLogic72 _ _ _ Shared03.fact1016 Shared00.fact480 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : TopologyByExample.BSpace (sp4) :=
  propLogic24 _ _ _ Shared03.fact128 fact459 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact461 : TopologyByExample.CSpace (sp17) :=
  propLogic72 _ _ _ Shared03.fact1042 Shared00.fact486 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact462 : TopologyByExample.CSpace (sp4) :=
  propLogic24 _ _ _ Shared03.fact129 fact461 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact463 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic72 _ _ _ Shared03.fact1022 Shared00.fact497 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact464 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic24 _ _ _ Shared03.fact131 fact463 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact465 : ¬(CompactSpace (sp17)) :=
  propLogic70 _ _ _ Shared03.fact1008 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact466 : ¬(CompactSpace (sp4)) :=
  propLogic18 _ _ _ fact465 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact467 : LocallyCompactSpace (sp17) :=
  propLogic72 _ _ _ Shared03.fact998 Shared00.fact513 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact468 : LocallyCompactSpace (sp4) :=
  propLogic24 _ _ _ Shared03.fact130 fact467 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact469 : PrespectralSpace (sp17) :=
  propLogic72 _ _ _ Shared03.fact1017 Shared00.fact494 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact470 : PrespectralSpace (sp4) :=
  propLogic24 _ _ _ Shared03.fact510 fact469 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact471 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic72 _ _ _ Shared02.fact200 Shared00.fact489 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact472 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic24 _ _ _ Shared02.fact61 fact471 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact473 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic70 _ _ _ Shared03.fact1038 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact474 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic18 _ _ _ fact473 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact475 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic23 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact476 : ¬(Finite (sp4)) :=
  propLogic23 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact477 : ¬(Countable (sp17)) :=
  propLogic70 _ _ _ Shared03.fact1025 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact478 : ¬(Countable (sp4)) :=
  propLogic18 _ _ _ fact477 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact479 : FirstCountableTopology (sp17) :=
  propLogic72 _ _ _ Shared03.fact1031 Shared00.fact508 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact480 : FirstCountableTopology (sp4) :=
  propLogic24 _ _ _ Shared03.fact516 fact479 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact481 : ¬(SecondCountableTopology (sp17)) :=
  propLogic70 _ _ _ Shared03.fact1050 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact482 : ¬(SecondCountableTopology (sp4)) :=
  propLogic18 _ _ _ fact481 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact483 : ¬(BaireSpace (sp17)) :=
  propLogic71 _ _ _ Shared00.fact483 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact484 : ¬(BaireSpace (sp4)) :=
  propLogic18 _ _ _ fact483 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact485 : T0Space (sp17) :=
  propLogic72 _ _ _ Shared03.fact1054 Shared00.fact522 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact486 : T0Space (sp4) :=
  propLogic24 _ _ _ Shared03.fact98 fact485 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact487 : TopologyByExample.TDSpace (sp17) :=
  propLogic72 _ _ _ Shared02.fact218 Shared00.fact521 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact488 : ¬(T1Space (sp17)) :=
  propLogic71 _ _ _ Shared00.fact524 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact489 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic71 _ _ _ Shared00.fact512 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact490 : ¬(T2Space (sp17)) :=
  propLogic71 _ _ _ Shared00.fact526 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact491 : AlexandrovDiscrete (sp17) :=
  propLogic72 _ _ _ Shared03.fact1015 Shared00.fact477 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact492 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic71 _ _ _ Shared00.fact534 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact493 : ¬(Finite (sp17)) :=
  propLogic70 _ _ _ Shared03.fact1007 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact494 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic23 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact495 : ¬(T1Space (sp25)) :=
  propLogic23 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact496 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic23 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact497 : ¬(T2Space (sp25)) :=
  propLogic23 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact498 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic18 _ _ _ Shared03.fact155 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact499 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic18 _ _ _ fact498 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact500 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic18 _ _ _ Shared03.fact941 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact501 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic18 _ _ _ fact500 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact502 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic18 _ _ _ Shared03.fact942 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact503 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic18 _ _ _ fact502 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact504 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic23 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact505 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic24 _ _ _ Shared02.fact214 Shared03.fact937 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact506 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic24 _ _ _ Shared02.fact925 fact505 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact507 : TopologyByExample.BSpace (sp49) :=
  propLogic24 _ _ _ Shared03.fact1016 Shared03.fact1064 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact508 : TopologyByExample.BSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact128 fact507 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact509 : TopologyByExample.CSpace (sp49) :=
  propLogic24 _ _ _ Shared03.fact1042 Shared03.fact1067 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : TopologyByExample.CSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact129 fact509 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact511 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic24 _ _ _ Shared03.fact1022 Shared03.fact141 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact131 fact511 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact513 : ¬(CompactSpace (sp49)) :=
  propLogic23 _ _ _ Shared03.fact1008 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : ¬(CompactSpace (sp25)) :=
  propLogic18 _ _ _ fact513 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact515 : LocallyCompactSpace (sp49) :=
  propLogic24 _ _ _ Shared03.fact998 Shared03.fact140 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact516 : LocallyCompactSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact130 fact515 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact517 : PrespectralSpace (sp49) :=
  propLogic24 _ _ _ Shared03.fact1017 Shared03.fact673 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact518 : PrespectralSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact510 fact517 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact519 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic24 _ _ _ Shared02.fact200 Shared02.fact324 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact520 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic24 _ _ _ Shared02.fact61 fact519 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact521 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic23 _ _ _ Shared03.fact1038 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic18 _ _ _ fact521 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact523 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic23 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact524 : ¬(Finite (sp25)) :=
  propLogic23 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact525 : ¬(Countable (sp49)) :=
  propLogic23 _ _ _ Shared03.fact1025 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : ¬(Countable (sp25)) :=
  propLogic18 _ _ _ fact525 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact527 : FirstCountableTopology (sp49) :=
  propLogic24 _ _ _ Shared03.fact1031 Shared03.fact932 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : FirstCountableTopology (sp25) :=
  propLogic24 _ _ _ Shared03.fact516 fact527 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact529 : ¬(SecondCountableTopology (sp49)) :=
  propLogic23 _ _ _ Shared03.fact1050 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : ¬(SecondCountableTopology (sp25)) :=
  propLogic18 _ _ _ fact529 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact531 : ¬(BaireSpace (sp49)) :=
  propLogic18 _ _ _ Shared03.fact664 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : ¬(BaireSpace (sp25)) :=
  propLogic18 _ _ _ fact531 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact533 : T0Space (sp49) :=
  propLogic24 _ _ _ Shared03.fact1054 Shared03.fact198 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : T0Space (sp25) :=
  propLogic24 _ _ _ Shared03.fact98 fact533 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact535 : TopologyByExample.TDSpace (sp49) :=
  propLogic24 _ _ _ Shared02.fact218 Shared03.fact686 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : ¬(T1Space (sp49)) :=
  propLogic18 _ _ _ Shared03.fact689 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact537 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic18 _ _ _ Shared03.fact1093 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact538 : ¬(T2Space (sp49)) :=
  propLogic18 _ _ _ Shared03.fact1102 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact539 : AlexandrovDiscrete (sp49) :=
  propLogic24 _ _ _ Shared03.fact1015 Shared03.fact139 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact540 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic18 _ _ _ Shared03.fact1106 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact541 : ¬(Finite (sp49)) :=
  propLogic23 _ _ _ Shared03.fact1007 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact542 : TopologyByExample.TDSpace (sp55) :=
  propLogic24 _ _ _ fact397 Shared03.fact392 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact543 : T1Space (sp55) :=
  propLogic24 _ _ _ fact396 Shared03.fact351 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact544 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic18 _ _ _ Shared03.fact643 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact545 : ¬(T2Space (sp55)) :=
  propLogic18 _ _ _ Shared03.fact656 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact546 : TopologyByExample.DSpace (sp55) :=
  propLogic24 _ _ _ fact402 Shared03.fact365 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact547 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic18 _ _ _ Shared03.fact388 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact548 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic18 _ _ _ Shared03.fact389 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact549 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic18 _ _ _ Shared03.fact626 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact550 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic18 _ _ _ Shared03.fact648 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact551 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic18 _ _ _ Shared03.fact629 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact552 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic18 _ _ _ Shared03.fact628 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact553 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic24 _ _ _ fact423 Shared03.fact614 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact554 : CompactSpace (sp55) :=
  propLogic24 _ _ _ fact419 Shared03.fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact555 : LocallyCompactSpace (sp55) :=
  propLogic24 _ _ _ fact422 Shared03.fact613 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact556 : PrespectralSpace (sp55) :=
  propLogic24 _ _ _ fact429 Shared03.fact611 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact557 : TopologyByExample.KCSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact395 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleArrow)))
private theorem fact558 : TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact557 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleArrow)))
private theorem fact559 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic24 _ _ _ fact558 Shared02.fact488 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact560 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic23 _ _ _ fact435 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact561 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic18 _ _ _ Shared03.fact660 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact562 : ¬(Finite (sp55)) :=
  propLogic18 _ _ _ Shared03.fact640 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact563 : ¬(Countable (sp55)) :=
  propLogic23 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact564 : FirstCountableTopology (sp55) :=
  propLogic24 _ _ _ fact433 Shared03.fact373 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact565 : ¬(SecondCountableTopology (sp55)) :=
  propLogic23 _ _ _ fact407 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact566 : ¬(BaireSpace (sp55)) :=
  propLogic18 _ _ _ Shared03.fact354 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact567 : T0Space (sp55) :=
  propLogic24 _ _ _ fact444 Shared03.fact396 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact568 : TopologyByExample.TDSpace (sp58) :=
  propLogic10 _ _ _ Shared01.fact203 Shared03.fact393 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact569 : TopologyByExample.TDSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact392 fact568 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact570 : T1Space (sp58) :=
  propLogic10 _ _ _ Shared02.fact1093 Shared03.fact338 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact571 : T1Space (sp40) :=
  propLogic24 _ _ _ Shared03.fact351 fact570 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact572 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic23 _ _ _ Shared03.fact643 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact573 : ¬(T2Space (sp40)) :=
  propLogic23 _ _ _ Shared03.fact656 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact574 : TopologyByExample.DSpace (sp58) :=
  propLogic10 _ _ _ Shared02.fact1094 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact575 : TopologyByExample.DSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact365 fact574 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact576 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic23 _ _ _ Shared03.fact388 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact577 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic23 _ _ _ Shared03.fact389 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact578 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic23 _ _ _ Shared03.fact626 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact579 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic23 _ _ _ Shared03.fact648 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact580 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic23 _ _ _ Shared03.fact629 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact581 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic23 _ _ _ Shared03.fact628 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact582 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic10 _ _ _ Shared02.fact1085 Shared03.fact512 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact583 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact614 fact582 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition584 : Nonempty ℕ := by
  have h1207 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1207
  have h1206 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1207
    exact (inferInstance))
  exact h1206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition585 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1209 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1209
private theorem fact586 : ¬(CompactSpace (sp58)) :=
  have _h1208 : Nonempty ℕ := condition584
  have _h1210 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic23 _ _ _ Shared02.fact1067 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact587 : ¬(CompactSpace (sp40)) :=
  propLogic18 _ _ _ fact586 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact588 : LocallyCompactSpace (sp58) :=
  propLogic10 _ _ _ Shared02.fact1075 Shared03.fact496 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact589 : LocallyCompactSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact613 fact588 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact590 : PrespectralSpace (sp58) :=
  propLogic10 _ _ _ Shared02.fact1076 Shared03.fact495 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact591 : PrespectralSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact611 fact590 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact592 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  have _h1223 : Nonempty ℕ := condition584
  have _h1224 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic69 _ _ _ _ _ Shared03.fact359 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact593 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic18 _ _ _ fact592 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact594 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  have _h1229 : Nonempty ℕ := condition584
  have _h1230 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact380 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact595 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic18 _ _ _ fact594 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact596 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic23 _ _ _ Shared03.fact660 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact597 : ¬(Finite (sp40)) :=
  propLogic23 _ _ _ Shared03.fact640 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact598 : ¬(Countable (sp58)) :=
  have _h1239 : Nonempty ℕ := condition584
  have _h1240 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact362 («conditional_rule.product-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact599 : ¬(Countable (sp40)) :=
  propLogic18 _ _ _ fact598 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact600 : FirstCountableTopology (sp58) :=
  propLogic10 _ _ _ Shared02.fact1103 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact601 : FirstCountableTopology (sp40) :=
  propLogic24 _ _ _ Shared03.fact373 fact600 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact602 : SecondCountableTopology (sp58) :=
  propLogic10 _ _ _ Shared02.fact1102 Shared03.fact374 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact603 : SecondCountableTopology (sp40) :=
  propLogic24 _ _ _ Shared03.fact372 fact602 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact604 : ¬(BaireSpace (sp40)) :=
  propLogic23 _ _ _ Shared03.fact354 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact605 : T0Space (sp58) :=
  propLogic10 _ _ _ Shared02.fact1126 Shared03.fact397 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact606 : T0Space (sp40) :=
  propLogic24 _ _ _ Shared03.fact396 fact605 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp58)))
private theorem fact607 : TopologyByExample.TDSpace (sp61) :=
  propLogic24 _ _ _ Shared01.fact203 Shared03.fact807 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact608 : TopologyByExample.TDSpace (sp42) :=
  propLogic24 _ _ _ Shared03.fact392 fact607 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact609 : T1Space (sp61) :=
  propLogic24 _ _ _ Shared02.fact1093 Shared03.fact797 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact610 : T1Space (sp42) :=
  propLogic24 _ _ _ Shared03.fact351 fact609 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact611 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact643 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact612 : ¬(T2Space (sp42)) :=
  propLogic23 _ _ _ Shared03.fact656 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact613 : TopologyByExample.DSpace (sp61) :=
  propLogic24 _ _ _ Shared02.fact1094 Shared03.fact798 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact614 : TopologyByExample.DSpace (sp42) :=
  propLogic24 _ _ _ Shared03.fact365 fact613 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact615 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact388 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact616 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact389 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact617 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic23 _ _ _ Shared03.fact626 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact618 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact648 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact619 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact629 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact620 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact628 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact621 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic24 _ _ _ Shared02.fact1085 Shared03.fact967 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact622 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic24 _ _ _ Shared03.fact614 fact621 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact623 : ¬(CompactSpace (sp61)) :=
  propLogic23 _ _ _ Shared02.fact1067 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact624 : ¬(CompactSpace (sp42)) :=
  propLogic18 _ _ _ fact623 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact625 : LocallyCompactSpace (sp61) :=
  propLogic24 _ _ _ Shared02.fact1075 Shared03.fact966 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact626 : LocallyCompactSpace (sp42) :=
  propLogic24 _ _ _ Shared03.fact613 fact625 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact627 : PrespectralSpace (sp61) :=
  propLogic24 _ _ _ Shared02.fact1076 Shared03.fact963 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact628 : PrespectralSpace (sp42) :=
  propLogic24 _ _ _ Shared03.fact611 fact627 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact629 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact791 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact630 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic18 _ _ _ fact629 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact631 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic23 _ _ _ Shared01.fact199 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact632 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic18 _ _ _ fact631 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact633 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact660 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact634 : ¬(Finite (sp42)) :=
  propLogic23 _ _ _ Shared03.fact640 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact635 : Countable (sp61) :=
  propLogic24 _ _ _ Shared01.fact192 Shared03.fact795 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact636 : Countable (sp42) :=
  propLogic24 _ _ _ Shared03.fact350 fact635 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact637 : FirstCountableTopology (sp61) :=
  propLogic24 _ _ _ Shared02.fact1103 Shared03.fact975 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact638 : FirstCountableTopology (sp42) :=
  propLogic24 _ _ _ Shared03.fact373 fact637 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact639 : SecondCountableTopology (sp61) :=
  propLogic24 _ _ _ Shared02.fact1102 Shared03.fact793 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact640 : SecondCountableTopology (sp42) :=
  propLogic24 _ _ _ Shared03.fact372 fact639 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact641 : ¬(BaireSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact354 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact642 : T0Space (sp61) :=
  propLogic24 _ _ _ Shared02.fact1126 Shared03.fact810 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact643 : T0Space (sp42) :=
  propLogic24 _ _ _ Shared03.fact396 fact642 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact644 : TopologyByExample.TDSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact392 Shared01.fact203 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact645 : T1Space (sp63) :=
  propLogic62 _ _ _ Shared03.fact351 Shared02.fact1093 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact646 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact643 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact647 : ¬(T2Space (sp63)) :=
  propLogic17 _ _ _ Shared03.fact656 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact648 : TopologyByExample.DSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact365 Shared02.fact1094 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact649 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact388 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact650 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact389 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact651 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic17 _ _ _ Shared03.fact626 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact652 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact648 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact653 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact629 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact654 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact628 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact655 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact614 Shared02.fact1085 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact656 : ¬(CompactSpace (sp63)) :=
  propLogic25 _ _ _ Shared02.fact1067 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact657 : LocallyCompactSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact613 Shared02.fact1075 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact658 : PrespectralSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact611 Shared02.fact1076 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact659 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic62 _ _ _ Shared02.fact488 Shared01.fact185 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic25 _ _ _ Shared01.fact199 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact661 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact660 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact662 : ¬(Finite (sp63)) :=
  propLogic17 _ _ _ Shared03.fact640 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact663 : Countable (sp63) :=
  propLogic62 _ _ _ Shared03.fact350 Shared01.fact192 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact664 : FirstCountableTopology (sp63) :=
  propLogic62 _ _ _ Shared03.fact373 Shared02.fact1103 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact665 : SecondCountableTopology (sp63) :=
  propLogic62 _ _ _ Shared03.fact372 Shared02.fact1102 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact666 : ¬(BaireSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact354 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact667 : T0Space (sp63) :=
  propLogic62 _ _ _ Shared03.fact396 Shared02.fact1126 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact668 : TopologyByExample.TDSpace (sp62) :=
  propLogic62 _ _ _ Shared03.fact392 fact172 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact669 : T1Space (sp62) :=
  propLogic62 _ _ _ Shared03.fact351 fact171 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact670 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact643 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact671 : ¬(T2Space (sp62)) :=
  propLogic17 _ _ _ Shared03.fact656 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact672 : TopologyByExample.DSpace (sp62) :=
  propLogic62 _ _ _ Shared03.fact365 fact177 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact673 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact388 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact674 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact389 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact675 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic17 _ _ _ Shared03.fact626 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact676 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact648 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact677 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact629 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact678 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact628 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact679 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic62 _ _ _ Shared03.fact614 fact189 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact680 : CompactSpace (sp62) :=
  propLogic62 _ _ _ Shared03.fact608 fact186 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact681 : LocallyCompactSpace (sp62) :=
  propLogic62 _ _ _ Shared03.fact613 fact188 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact682 : PrespectralSpace (sp62) :=
  propLogic62 _ _ _ Shared03.fact611 fact194 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact683 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic62 _ _ _ Shared02.fact488 fact196 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact684 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic25 _ _ _ fact198 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact685 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact660 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact686 : ¬(Finite (sp62)) :=
  propLogic17 _ _ _ Shared03.fact640 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact687 : Countable (sp62) :=
  propLogic62 _ _ _ Shared03.fact350 fact202 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact688 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1422 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h1421 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic103 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared01.fact192 Shared02.fact1056 h1422
    exact h1421
private theorem fact689 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic42 _ _ Shared01.fact194 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact690 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h1425 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h1420 : FirstCountableTopology (OnePoint (ℕ)) := propLogic35 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact688 fact689 h1425
    exact h1420
private theorem fact691 : FirstCountableTopology (sp62) :=
  propLogic62 _ _ _ Shared03.fact373 fact690 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact692 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic104 _ _ _ _ _ _ _ _ Shared02.fact1056 Shared01.fact192 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact693 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic4 _ _ fact692 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact694 : SecondCountableTopology (sp62) :=
  propLogic62 _ _ _ Shared03.fact372 fact693 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact695 : ¬(BaireSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact354 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact696 : T0Space (sp62) :=
  propLogic62 _ _ _ Shared03.fact396 fact207 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact697 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic70 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact698 : ¬(T1Space (sp29)) :=
  propLogic70 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact699 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic70 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact700 : ¬(T2Space (sp29)) :=
  propLogic70 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact701 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact605 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact702 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact613 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact703 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact610 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact704 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic70 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact705 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact608 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact706 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact596 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact707 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact598 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact708 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic72 _ _ _ Shared03.fact131 Shared01.fact603 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact709 : CompactSpace (sp29) :=
  propLogic72 _ _ _ Shared03.fact508 Shared01.fact601 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact710 : LocallyCompactSpace (sp29) :=
  propLogic72 _ _ _ Shared03.fact130 Shared01.fact607 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact711 : PrespectralSpace (sp29) :=
  propLogic72 _ _ _ Shared03.fact510 Shared01.fact602 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact712 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic72 _ _ _ Shared02.fact61 Shared01.fact600 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact713 : TopologicalSpace.NoetherianSpace (sp29) :=
  propLogic72 _ _ _ Shared03.fact507 Shared01.fact599 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact714 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic70 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact715 : ¬(Finite (sp29)) :=
  propLogic70 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact716 : Countable (sp29) :=
  propLogic72 _ _ _ Shared03.fact146 Shared01.fact604 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact717 : FirstCountableTopology (sp29) :=
  propLogic72 _ _ _ Shared03.fact516 Shared01.fact606 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact718 : SecondCountableTopology (sp29) :=
  propLogic72 _ _ _ Shared03.fact515 Shared01.fact609 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact719 : ¬(BaireSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact597 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact720 : T0Space (sp29) :=
  propLogic72 _ _ _ Shared03.fact98 Shared01.fact612 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition721 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1487 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1487
private theorem fact722 : ¬(T1Space (sp51)) :=
  have _h1486 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h1488 : Nonempty TopologyByExample.NatUpperSpace := condition721
  propLogic25 _ _ _ Shared03.fact689 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact723 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1491 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h1492 : Nonempty TopologyByExample.NatUpperSpace := condition721
  propLogic50 _ _ _ Shared03.fact643 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact724 : ¬(T2Space (sp51)) :=
  have _h1495 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h1496 : Nonempty TopologyByExample.NatUpperSpace := condition721
  propLogic17 _ _ _ Shared03.fact656 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact725 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1499 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h1500 : Nonempty TopologyByExample.NatUpperSpace := condition721
  propLogic17 _ _ _ Shared03.fact660 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact726 : ¬(Finite (sp51)) :=
  have _h1503 : Nonempty (CofiniteTopology ℕ) := condition74
  have _h1504 : Nonempty TopologyByExample.NatUpperSpace := condition721
  propLogic17 _ _ _ Shared03.fact640 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact727 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact728 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic6 _ _ Shared03.fact610 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact729 : TopologyByExample.TDSpace (sp13) :=
  propLogic6 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition730 : Nonempty (sp34) := by
  have h1514 : Nonempty TopologyByExample.Telophase := condition223
  let : Nonempty TopologyByExample.Telophase := h1514
  have h1513 : Nonempty (sp34) := inferInstance
  exact h1513
private theorem fact731 : ¬(T1Space (sp13)) :=
  have _h1515 : Nonempty (sp34) := condition730
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact732 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h1518 : Nonempty (sp34) := condition730
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact733 : ¬(T2Space (sp13)) :=
  have _h1521 : Nonempty (sp34) := condition730
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact734 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic20 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact735 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic20 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact736 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic20 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact737 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic19 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact738 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic29 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact739 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic20 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact740 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic20 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact741 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic6 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact742 : CompactSpace (sp13) :=
  propLogic6 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact743 : LocallyCompactSpace (sp13) :=
  propLogic6 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact744 : ¬(PrespectralSpace (sp13)) :=
  propLogic20 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact745 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic20 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact746 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic20 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact747 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h1550 : Nonempty (sp34) := condition730
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact748 : ¬(Finite (sp13)) :=
  propLogic20 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact749 : ¬(Countable (sp13)) :=
  propLogic20 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact750 : ¬(FirstCountableTopology (sp13)) :=
  propLogic20 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact751 : ¬(SecondCountableTopology (sp13)) :=
  propLogic20 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact752 : BaireSpace (sp13) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact753 : T0Space (sp13) :=
  propLogic6 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact754 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic71 _ _ _ Shared00.fact676 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact755 : ¬(T1Space (sp35)) :=
  propLogic71 _ _ _ Shared00.fact680 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact756 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic71 _ _ _ Shared00.fact668 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact757 : ¬(T2Space (sp35)) :=
  propLogic71 _ _ _ Shared00.fact682 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact758 : TopologyByExample.DSpace (sp35) :=
  propLogic72 _ _ _ Shared01.fact1017 Shared00.fact662 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact759 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic71 _ _ _ Shared00.fact683 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact760 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic71 _ _ _ Shared00.fact674 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact761 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic71 _ _ _ Shared00.fact628 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact762 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic71 _ _ _ Shared00.fact672 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact763 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic71 _ _ _ Shared00.fact635 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact764 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic71 _ _ _ Shared00.fact643 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact765 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic72 _ _ _ Shared03.fact756 Shared00.fact655 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact766 : CompactSpace (sp35) :=
  propLogic72 _ _ _ Shared01.fact818 Shared00.fact649 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact767 : LocallyCompactSpace (sp35) :=
  propLogic72 _ _ _ Shared03.fact755 Shared00.fact669 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact768 : ¬(PrespectralSpace (sp35)) :=
  propLogic70 _ _ _ Shared01.fact805 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact769 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic70 _ _ _ Shared03.fact751 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact770 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic70 _ _ _ Shared01.fact1253 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact771 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic71 _ _ _ Shared00.fact686 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact772 : ¬(Finite (sp35)) :=
  propLogic71 _ _ _ Shared00.fact665 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact773 : ¬(Countable (sp35)) :=
  propLogic71 _ _ _ Shared00.fact659 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact774 : ¬(FirstCountableTopology (sp35)) :=
  propLogic71 _ _ _ Shared00.fact666 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact775 : ¬(SecondCountableTopology (sp35)) :=
  propLogic71 _ _ _ Shared00.fact673 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact776 : BaireSpace (sp35) :=
  propLogic72 _ _ _ Shared01.fact1251 Shared00.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact777 : T0Space (sp35) :=
  propLogic72 _ _ _ Shared03.fact773 Shared00.fact678 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp53)))
private theorem fact778 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic70 _ _ _ Shared02.fact636 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact779 : ¬(T1Space (sp22)) :=
  propLogic70 _ _ _ Shared01.fact648 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact780 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic71 _ _ _ Shared02.fact674 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact781 : ¬(T2Space (sp22)) :=
  propLogic71 _ _ _ Shared02.fact688 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact782 : TopologyByExample.DSpace (sp22) :=
  propLogic72 _ _ _ Shared01.fact634 Shared02.fact670 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact783 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic71 _ _ _ Shared02.fact689 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact784 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic71 _ _ _ Shared02.fact682 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact785 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic71 _ _ _ Shared02.fact652 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact786 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic71 _ _ _ Shared02.fact677 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact787 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic71 _ _ _ Shared02.fact653 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact788 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic71 _ _ _ Shared02.fact656 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact789 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact621 Shared02.fact665 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact790 : CompactSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact618 Shared02.fact659 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact791 : LocallyCompactSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact611 Shared02.fact675 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact792 : PrespectralSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact610 Shared02.fact662 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact793 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic71 _ _ _ Shared02.fact657 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact794 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic71 _ _ _ Shared02.fact676 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact795 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic71 _ _ _ Shared02.fact690 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact796 : ¬(Finite (sp22)) :=
  propLogic71 _ _ _ Shared02.fact671 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact797 : ¬(Countable (sp22)) :=
  propLogic71 _ _ _ Shared02.fact666 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact798 : ¬(FirstCountableTopology (sp22)) :=
  propLogic71 _ _ _ Shared02.fact673 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact799 : ¬(SecondCountableTopology (sp22)) :=
  propLogic71 _ _ _ Shared02.fact679 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact800 : BaireSpace (sp22) :=
  propLogic72 _ _ _ Shared00.fact947 Shared02.fact655 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact801 : T0Space (sp22) :=
  propLogic72 _ _ _ Shared02.fact638 Shared02.fact686 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition802 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1662 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1662
private theorem fact803 : ¬(AlexandrovDiscrete (sp41)) :=
  have _h1661 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h1663 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition802
  propLogic17 _ _ _ Shared03.fact294 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact804 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  have _h1666 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h1667 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition802
  propLogic28 _ _ _ _ _ Shared03.fact327 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact805 : ¬(TopologyByExample.BSpace (sp41)) :=
  have _h1670 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h1671 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition802
  propLogic17 _ _ _ Shared03.fact301 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact806 : ¬(TopologyByExample.CSpace (sp41)) :=
  have _h1674 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h1675 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition802
  propLogic17 _ _ _ Shared03.fact300 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact807 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  have _h1678 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h1679 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition802
  propLogic25 _ _ _ Shared03.fact646 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact808 : ¬(Finite (sp41)) :=
  have _h1682 : Nonempty (CofiniteTopology ℝ) := condition75
  have _h1683 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition802
  propLogic17 _ _ _ Shared03.fact320 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact809 : ¬(SecondCountableTopology (sp41)) :=
  have _h1686 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition802
  propLogic26 _ _ Shared03.fact319 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact810 : TopologyByExample.TDSpace (sp1) :=
  propLogic6 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition811 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1693 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition812 : Nonempty (sp47) := by
  have h1694 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition811
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1694
  have h1692 : Nonempty (sp47) := inferInstance
  exact h1692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition813 : Nonempty (sp11) := by
  have h1695 : Nonempty (sp47) := condition812
  let : Nonempty (sp47) := h1695
  have h1691 : Nonempty (sp11) := inferInstance
  exact h1691
private theorem fact814 : ¬(T1Space (sp1)) :=
  have _h1696 : Nonempty (sp11) := condition813
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp11)))
private theorem fact815 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h1699 : Nonempty (sp11) := condition813
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp11)))
private theorem fact816 : ¬(T2Space (sp1)) :=
  have _h1702 : Nonempty (sp11) := condition813
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp11)))
private theorem fact817 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic20 _ _ fact28 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact818 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic20 _ _ fact29 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact819 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic20 _ _ fact30 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact820 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic19 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact821 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic29 _ _ _ fact32 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact822 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic20 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact823 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic20 _ _ fact34 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact824 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic6 _ _ fact35 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact825 : CompactSpace (sp1) :=
  propLogic6 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact826 : LocallyCompactSpace (sp1) :=
  propLogic6 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact827 : PrespectralSpace (sp1) :=
  propLogic6 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact828 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic6 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact829 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic20 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact830 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h1731 : Nonempty (sp11) := condition813
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact831 : ¬(Finite (sp1)) :=
  propLogic20 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact832 : ¬(Countable (sp1)) :=
  propLogic20 _ _ fact43 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact833 : ¬(FirstCountableTopology (sp1)) :=
  propLogic20 _ _ fact44 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact834 : ¬(SecondCountableTopology (sp1)) :=
  propLogic20 _ _ fact45 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact835 : BaireSpace (sp1) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact836 : T0Space (sp1) :=
  propLogic6 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact837 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic71 _ _ _ Shared00.fact676 («conditional_rule.sum-t-d» (X := (sp47)) (Y := (sp53)))
private theorem fact838 : ¬(T1Space (sp12)) :=
  propLogic70 _ _ _ Shared01.fact269 («conditional_rule.sum-t1» (X := (sp47)) (Y := (sp53)))
private theorem fact839 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic70 _ _ _ Shared01.fact249 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := (sp53)))
private theorem fact840 : ¬(T2Space (sp12)) :=
  propLogic70 _ _ _ Shared01.fact271 («conditional_rule.sum-t2» (X := (sp47)) (Y := (sp53)))
private theorem fact841 : TopologyByExample.DSpace (sp12) :=
  propLogic72 _ _ _ Shared01.fact237 Shared00.fact662 («conditional_rule.sum-d-space» (X := (sp47)) (Y := (sp53)))
private theorem fact842 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic71 _ _ _ Shared00.fact683 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := (sp53)))
private theorem fact843 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic71 _ _ _ Shared00.fact674 («conditional_rule.sum-sober» (X := (sp47)) (Y := (sp53)))
private theorem fact844 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic71 _ _ _ Shared00.fact628 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := (sp53)))
private theorem fact845 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic71 _ _ _ Shared00.fact672 («conditional_rule.sum-scott» (X := (sp47)) (Y := (sp53)))
private theorem fact846 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic71 _ _ _ Shared00.fact635 («conditional_rule.sum-b-space» (X := (sp47)) (Y := (sp53)))
private theorem fact847 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic71 _ _ _ Shared00.fact643 («conditional_rule.sum-c-space» (X := (sp47)) (Y := (sp53)))
private theorem fact848 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic72 _ _ _ Shared01.fact234 Shared00.fact655 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := (sp53)))
private theorem fact849 : CompactSpace (sp12) :=
  propLogic72 _ _ _ Shared01.fact225 Shared00.fact649 («conditional_rule.sum-compact» (X := (sp47)) (Y := (sp53)))
private theorem fact850 : LocallyCompactSpace (sp12) :=
  propLogic72 _ _ _ Shared01.fact250 Shared00.fact669 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := (sp53)))
private theorem fact851 : PrespectralSpace (sp12) :=
  propLogic72 _ _ _ Shared01.fact229 Shared00.fact651 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := (sp53)))
private theorem fact852 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic72 _ _ _ Shared01.fact222 Shared00.fact646 («conditional_rule.sum-coherent» (X := (sp47)) (Y := (sp53)))
private theorem fact853 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic70 _ _ _ Shared01.fact238 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := (sp53)))
private theorem fact854 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic70 _ _ _ Shared01.fact282 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := (sp53)))
private theorem fact855 : ¬(Finite (sp12)) :=
  propLogic70 _ _ _ Shared01.fact239 («conditional_rule.sum-finite» (X := (sp47)) (Y := (sp53)))
private theorem fact856 : ¬(Countable (sp12)) :=
  propLogic70 _ _ _ Shared01.fact236 («conditional_rule.sum-countable» (X := (sp47)) (Y := (sp53)))
private theorem fact857 : ¬(FirstCountableTopology (sp12)) :=
  propLogic71 _ _ _ Shared00.fact666 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := (sp53)))
private theorem fact858 : ¬(SecondCountableTopology (sp12)) :=
  propLogic70 _ _ _ Shared01.fact256 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := (sp53)))
private theorem fact859 : BaireSpace (sp12) :=
  propLogic72 _ _ _ Shared01.fact218 Shared00.fact642 («conditional_rule.sum-baire» (X := (sp47)) (Y := (sp53)))
private theorem fact860 : T0Space (sp12) :=
  propLogic72 _ _ _ Shared01.fact268 Shared00.fact678 («conditional_rule.sum-t0» (X := (sp47)) (Y := (sp53)))
private theorem fact861 : TopologyByExample.TDSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact267 Shared03.fact326 («conditional_rule.sum-t-d» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact862 : ¬(T1Space (sp36)) :=
  propLogic23 _ _ _ Shared01.fact269 («conditional_rule.sum-t1» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact863 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact680 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact864 : ¬(T2Space (sp36)) :=
  propLogic18 _ _ _ Shared03.fact691 («conditional_rule.sum-t2» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact865 : TopologyByExample.DSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact237 Shared03.fact297 («conditional_rule.sum-d-space» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact866 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact298 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact867 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact299 («conditional_rule.sum-sober» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact868 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic18 _ _ _ Shared03.fact294 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact869 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact327 («conditional_rule.sum-scott» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact870 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact301 («conditional_rule.sum-b-space» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact871 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact300 («conditional_rule.sum-c-space» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact872 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact234 Shared03.fact312 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact873 : CompactSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact225 Shared03.fact670 («conditional_rule.sum-compact» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact874 : LocallyCompactSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact250 Shared03.fact311 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact875 : PrespectralSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact229 Shared03.fact309 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact876 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact222 Shared03.fact307 («conditional_rule.sum-coherent» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact877 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic23 _ _ _ Shared01.fact238 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact878 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic18 _ _ _ Shared03.fact695 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact879 : ¬(Finite (sp36)) :=
  propLogic18 _ _ _ Shared03.fact320 («conditional_rule.sum-finite» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact880 : ¬(Countable (sp36)) :=
  propLogic18 _ _ _ Shared03.fact316 («conditional_rule.sum-countable» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact881 : ¬(FirstCountableTopology (sp36)) :=
  propLogic18 _ _ _ Shared03.fact293 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact882 : ¬(SecondCountableTopology (sp36)) :=
  propLogic18 _ _ _ Shared03.fact319 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact883 : BaireSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact218 Shared03.fact303 («conditional_rule.sum-baire» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact884 : T0Space (sp36) :=
  propLogic24 _ _ _ Shared01.fact268 Shared03.fact332 («conditional_rule.sum-t0» (X := (sp47)) (Y := (CofiniteTopology ℝ)))
private theorem fact885 : TopologyByExample.TDSpace (sp33) :=
  propLogic6 _ _ Shared03.fact687 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition886 : Nonempty (sp52) := by
  have h1845 : Nonempty (CofiniteTopology ℝ) := condition75
  let : Nonempty (CofiniteTopology ℝ) := h1845
  have h1846 : Nonempty TopologyByExample.NatUpperSpace := condition721
  let : Nonempty TopologyByExample.NatUpperSpace := h1846
  have h1844 : Nonempty (sp52) := inferInstance
  exact h1844
private theorem fact887 : ¬(T1Space (sp33)) :=
  have _h1847 : Nonempty (sp52) := condition886
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact888 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1850 : Nonempty (sp52) := condition886
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact889 : ¬(T2Space (sp33)) :=
  have _h1853 : Nonempty (sp52) := condition886
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact890 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic20 _ _ Shared03.fact677 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact891 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic20 _ _ Shared03.fact693 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact892 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic20 _ _ Shared03.fact685 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact893 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic19 _ _ Shared03.fact662 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact894 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic29 _ _ _ Shared03.fact683 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact895 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic20 _ _ Shared03.fact663 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact896 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic20 _ _ Shared03.fact666 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact897 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic6 _ _ Shared03.fact675 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact898 : CompactSpace (sp33) :=
  propLogic6 _ _ Shared03.fact672 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact899 : LocallyCompactSpace (sp33) :=
  propLogic6 _ _ Shared03.fact682 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact900 : PrespectralSpace (sp33) :=
  propLogic6 _ _ Shared03.fact674 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact901 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic6 _ _ Shared03.fact669 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact902 : TopologicalSpace.NoetherianSpace (sp33) :=
  propLogic6 _ _ Shared03.fact668 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact903 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1882 : Nonempty (sp52) := condition886
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact904 : ¬(Finite (sp33)) :=
  propLogic20 _ _ Shared03.fact678 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact905 : ¬(Countable (sp33)) :=
  propLogic20 _ _ Shared03.fact676 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact906 : ¬(FirstCountableTopology (sp33)) :=
  propLogic20 _ _ Shared03.fact679 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact907 : ¬(SecondCountableTopology (sp33)) :=
  propLogic20 _ _ Shared03.fact684 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact908 : BaireSpace (sp33) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact909 : T0Space (sp33) :=
  propLogic6 _ _ Shared03.fact688 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact910 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
private theorem fact911 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic6 _ _ Shared03.fact306 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℝ)))
private theorem fact912 : T2Space TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact913 : T1Space TopologyByExample.CohenModifiedPlank :=
  propLogic5 _ _ fact912 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact914 : TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank :=
  propLogic5 _ _ fact913 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact915 : TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank :=
  propLogic5 _ _ fact912 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact916 : TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank :=
  propLogic5 _ _ fact913 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact917 : TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank :=
  propLogic4 _ _ fact915 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact918 : TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank :=
  propLogic5 _ _ fact912 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact919 : ¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_firstCountableTopology
private theorem fact920 : ¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact919 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact921 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank) :=
  propLogic7 _ _ _ fact914 fact920 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact922 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_weaklyLocallyCompactSpace
private theorem fact923 : ¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact922 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact924 : ¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact923 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact925 : ¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact924 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact926 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic30 _ _ _ fact918 fact923 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact927 : ¬(CompactSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact922 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact928 : ¬(PrespectralSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic3 _ _ fact923 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact929 : TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank :=
  propLogic5 _ _ fact915 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact930 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact927 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact931 : ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank := inferInstance
private theorem fact932 : ¬(Countable TopologyByExample.CohenModifiedPlank) := TopologyByExample.CohenModifiedPlank.not_countable
private theorem fact933 : ¬(Finite TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact932 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact934 : ¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank) :=
  propLogic1 _ _ fact919 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact935 : TopologyByExample.ScatteredSpace TopologyByExample.CohenModifiedPlank := TopologyByExample.CohenModifiedPlank.scatteredSpace
private theorem fact936 : BaireSpace TopologyByExample.CohenModifiedPlank :=
  propLogic5 _ _ fact935 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact937 : T0Space TopologyByExample.CohenModifiedPlank :=
  propLogic4 _ _ fact935 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.CohenModifiedPlank)))
private theorem fact938 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic20 _ _ fact209 («conditional_rule.closed-extension-t-d» (X := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition939 : Nonempty (sp54) := by
  have h1945 : Nonempty TopologyByExample.Telophase := condition223
  let : Nonempty TopologyByExample.Telophase := h1945
  have h1946 : Nonempty (WithDiscreteTopology ℝ) := condition224
  let : Nonempty (WithDiscreteTopology ℝ) := h1946
  have h1944 : Nonempty (sp54) := inferInstance
  exact h1944
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition940 : Nonempty (sp14) := by
  have h1947 : Nonempty (sp54) := condition939
  let : Nonempty (sp54) := h1947
  have h1943 : Nonempty (sp14) := inferInstance
  exact h1943
private theorem fact941 : ¬(T1Space (sp2)) :=
  have _h1948 : Nonempty (sp14) := condition940
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact942 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h1951 : Nonempty (sp14) := condition940
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact943 : ¬(T2Space (sp2)) :=
  have _h1954 : Nonempty (sp14) := condition940
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact944 : TopologyByExample.DSpace (sp2) :=
  propLogic6 _ _ fact214 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact945 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic20 _ _ fact215 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact946 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic20 _ _ fact216 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact947 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic19 _ _ fact217 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact948 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic29 _ _ _ fact218 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact949 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic20 _ _ fact219 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact950 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic20 _ _ fact220 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact951 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic6 _ _ fact222 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact952 : ¬(CompactSpace (sp2)) :=
  propLogic20 _ _ fact226 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact953 : LocallyCompactSpace (sp2) :=
  propLogic6 _ _ fact228 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact954 : ¬(PrespectralSpace (sp2)) :=
  propLogic20 _ _ fact230 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact955 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic20 _ _ fact232 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact956 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic20 _ _ fact234 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact957 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h1983 : Nonempty (sp14) := condition940
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact958 : ¬(Finite (sp2)) :=
  propLogic20 _ _ fact236 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact959 : ¬(Countable (sp2)) :=
  propLogic20 _ _ fact238 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact960 : FirstCountableTopology (sp2) :=
  propLogic6 _ _ fact240 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact961 : ¬(SecondCountableTopology (sp2)) :=
  propLogic20 _ _ fact242 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact962 : BaireSpace (sp2) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact963 : T0Space (sp2) :=
  propLogic6 _ _ fact245 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact964 : TopologyByExample.TDSpace (sp54) :=
  propLogic9 _ _ _ Shared01.fact813 Shared02.fact218 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact965 : T1Space (sp54) :=
  propLogic9 _ _ _ Shared03.fact772 Shared03.fact1044 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact966 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2002 : Nonempty TopologyByExample.Telophase := condition223
  have _h2003 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic50 _ _ _ Shared01.fact1252 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact967 : ¬(T2Space (sp54)) :=
  have _h2006 : Nonempty TopologyByExample.Telophase := condition223
  have _h2007 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic17 _ _ _ Shared01.fact1254 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact968 : TopologyByExample.SoberSpace (sp54) :=
  propLogic9 _ _ _ Shared01.fact1041 Shared02.fact216 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact969 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic4 _ _ fact968 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact970 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h2014 : Nonempty TopologyByExample.Telophase := condition223
  have _h2015 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic17 _ _ _ Shared01.fact807 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact971 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h2018 : Nonempty TopologyByExample.Telophase := condition223
  have _h2019 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic28 _ _ _ _ _ Shared01.fact837 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact972 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h2022 : Nonempty TopologyByExample.Telophase := condition223
  have _h2023 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic17 _ _ _ Shared01.fact806 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact973 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h2026 : Nonempty TopologyByExample.Telophase := condition223
  have _h2027 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic17 _ _ _ Shared01.fact814 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact974 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2030 : Nonempty TopologyByExample.Telophase := condition223
  have _h2031 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic17 _ _ _ Shared01.fact1256 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact975 : ¬(Finite (sp54)) :=
  have _h2034 : Nonempty TopologyByExample.Telophase := condition223
  have _h2035 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic25 _ _ _ Shared03.fact1007 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact976 : BaireSpace (sp54) :=
  have _h2038 : Nonempty TopologyByExample.Telophase := condition223
  have _h2039 : Nonempty (WithDiscreteTopology ℝ) := condition224
  propLogic51 _ _ _ _ _ _ _ Shared01.fact1251 Shared03.fact998 Shared03.fact1001 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact977 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic18 _ _ _ Shared03.fact602 («conditional_rule.sum-t-d» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact978 : ¬(T1Space (sp3)) :=
  propLogic18 _ _ _ Shared03.fact604 («conditional_rule.sum-t1» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact979 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic18 _ _ _ Shared03.fact597 («conditional_rule.sum-kc-space» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact980 : ¬(T2Space (sp3)) :=
  propLogic18 _ _ _ Shared03.fact605 («conditional_rule.sum-t2» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact981 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic18 _ _ _ Shared03.fact594 («conditional_rule.sum-d-space» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact982 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic18 _ _ _ Shared03.fact606 («conditional_rule.sum-well-filtered» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact983 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic18 _ _ _ Shared03.fact601 («conditional_rule.sum-sober» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact984 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic18 _ _ _ Shared03.fact584 («conditional_rule.sum-alexandrov» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact985 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic18 _ _ _ Shared03.fact599 («conditional_rule.sum-scott» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact986 : TopologyByExample.BSpace (sp3) :=
  propLogic24 _ _ _ Shared00.fact773 Shared03.fact585 («conditional_rule.sum-b-space» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact987 : TopologyByExample.CSpace (sp3) :=
  propLogic24 _ _ _ Shared03.fact1043 Shared03.fact587 («conditional_rule.sum-c-space» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact988 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic24 _ _ _ Shared03.fact1023 Shared03.fact592 («conditional_rule.sum-core-compact» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact989 : ¬(CompactSpace (sp3)) :=
  propLogic23 _ _ _ Shared03.fact1009 («conditional_rule.sum-compact» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact990 : LocallyCompactSpace (sp3) :=
  propLogic24 _ _ _ Shared03.fact1036 Shared03.fact598 («conditional_rule.sum-locally-compact» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact991 : PrespectralSpace (sp3) :=
  propLogic24 _ _ _ Shared03.fact1018 Shared03.fact591 («conditional_rule.sum-compact-open-basis» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact992 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic23 _ _ _ Shared03.fact1005 («conditional_rule.sum-coherent» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact993 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic23 _ _ _ Shared03.fact1039 («conditional_rule.sum-noetherian» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact994 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic18 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact995 : ¬(Finite (sp3)) :=
  propLogic18 _ _ _ Shared03.fact595 («conditional_rule.sum-finite» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact996 : ¬(Countable (sp3)) :=
  propLogic18 _ _ _ Shared03.fact593 («conditional_rule.sum-countable» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact997 : FirstCountableTopology (sp3) :=
  propLogic24 _ _ _ Shared03.fact1032 Shared03.fact596 («conditional_rule.sum-first-countable» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact998 : ¬(SecondCountableTopology (sp3)) :=
  propLogic18 _ _ _ Shared03.fact600 («conditional_rule.sum-second-countable» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact999 : BaireSpace (sp3) :=
  propLogic24 _ _ _ Shared03.fact1003 Shared03.fact586 («conditional_rule.sum-baire» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : T0Space (sp3) :=
  propLogic24 _ _ _ Shared03.fact1055 Shared03.fact603 («conditional_rule.sum-t0» (X := (sp48)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1001 : TopologyByExample.TDSpace (sp10) :=
  propLogic72 _ _ _ Shared02.fact218 Shared01.fact581 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1002 : ¬(T1Space (sp10)) :=
  propLogic71 _ _ _ Shared01.fact584 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1003 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic71 _ _ _ Shared01.fact572 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1004 : ¬(T2Space (sp10)) :=
  propLogic71 _ _ _ Shared01.fact586 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1005 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic71 _ _ _ Shared01.fact563 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1006 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic71 _ _ _ Shared01.fact587 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1007 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic71 _ _ _ Shared01.fact579 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1008 : AlexandrovDiscrete (sp10) :=
  propLogic72 _ _ _ Shared03.fact1015 Shared01.fact541 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1009 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic71 _ _ _ Shared01.fact575 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1010 : TopologyByExample.BSpace (sp10) :=
  propLogic72 _ _ _ Shared03.fact1016 Shared01.fact543 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1011 : TopologyByExample.CSpace (sp10) :=
  propLogic72 _ _ _ Shared03.fact1042 Shared01.fact549 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1012 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic72 _ _ _ Shared03.fact1022 Shared01.fact558 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1013 : ¬(CompactSpace (sp10)) :=
  propLogic70 _ _ _ Shared03.fact1008 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1014 : LocallyCompactSpace (sp10) :=
  propLogic72 _ _ _ Shared03.fact998 Shared01.fact573 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1015 : PrespectralSpace (sp10) :=
  propLogic72 _ _ _ Shared03.fact1017 Shared01.fact555 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1016 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic71 _ _ _ Shared01.fact550 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1017 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic70 _ _ _ Shared03.fact1038 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1018 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic71 _ _ _ Shared01.fact594 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1019 : ¬(Finite (sp10)) :=
  propLogic70 _ _ _ Shared03.fact1007 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1020 : ¬(Countable (sp10)) :=
  propLogic70 _ _ _ Shared03.fact1025 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1021 : FirstCountableTopology (sp10) :=
  propLogic72 _ _ _ Shared03.fact1031 Shared01.fact568 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1022 : ¬(SecondCountableTopology (sp10)) :=
  propLogic70 _ _ _ Shared03.fact1050 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1023 : BaireSpace (sp10) :=
  propLogic72 _ _ _ Shared02.fact195 Shared01.fact547 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1024 : T0Space (sp10) :=
  propLogic72 _ _ _ Shared03.fact1054 Shared01.fact582 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1025 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1026 : ¬(T1Space (sp6)) :=
  propLogic23 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1027 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1028 : ¬(T2Space (sp6)) :=
  propLogic23 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1029 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic18 _ _ _ Shared03.fact1028 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1030 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic18 _ _ _ Shared03.fact1060 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1031 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic18 _ _ _ Shared03.fact1053 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1032 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic23 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1033 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic24 _ _ _ Shared02.fact925 Shared03.fact1048 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1034 : TopologyByExample.BSpace (sp20) :=
  propLogic24 _ _ _ Shared01.fact404 Shared00.fact773 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1035 : TopologyByExample.BSpace (sp6) :=
  propLogic24 _ _ _ Shared03.fact128 fact1034 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1036 : TopologyByExample.CSpace (sp20) :=
  propLogic24 _ _ _ Shared01.fact406 Shared03.fact1043 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1037 : TopologyByExample.CSpace (sp6) :=
  propLogic24 _ _ _ Shared03.fact129 fact1036 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1038 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic24 _ _ _ Shared03.fact131 Shared03.fact1024 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1039 : ¬(CompactSpace (sp6)) :=
  propLogic18 _ _ _ Shared03.fact1010 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1040 : LocallyCompactSpace (sp6) :=
  propLogic24 _ _ _ Shared03.fact130 Shared03.fact1037 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1041 : PrespectralSpace (sp6) :=
  propLogic24 _ _ _ Shared03.fact510 Shared03.fact1019 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1042 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic18 _ _ _ Shared03.fact1006 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1043 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic18 _ _ _ Shared03.fact1040 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1044 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1045 : ¬(Finite (sp6)) :=
  propLogic23 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1046 : ¬(Countable (sp6)) :=
  propLogic18 _ _ _ Shared03.fact1027 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1047 : FirstCountableTopology (sp6) :=
  propLogic24 _ _ _ Shared03.fact516 Shared03.fact1033 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1048 : ¬(SecondCountableTopology (sp6)) :=
  propLogic18 _ _ _ Shared03.fact1052 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1049 : BaireSpace (sp6) :=
  propLogic24 _ _ _ Shared00.fact288 Shared03.fact1004 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1050 : T0Space (sp6) :=
  propLogic24 _ _ _ Shared03.fact98 Shared03.fact1056 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp20)))
private theorem fact1051 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic23 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1052 : ¬(T1Space (sp24)) :=
  propLogic23 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1053 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic23 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1054 : ¬(T2Space (sp24)) :=
  propLogic23 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1055 : TopologyByExample.DSpace (sp24) :=
  propLogic24 _ _ _ Shared03.fact500 Shared03.fact1046 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1056 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic24 _ _ _ Shared03.fact502 Shared00.fact821 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1057 : TopologyByExample.SoberSpace (sp24) :=
  propLogic24 _ _ _ Shared03.fact501 Shared00.fact815 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1058 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic23 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1059 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic24 _ _ _ Shared02.fact925 Shared03.fact1047 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1060 : TopologyByExample.BSpace (sp24) :=
  propLogic24 _ _ _ Shared03.fact128 Shared00.fact773 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1061 : TopologyByExample.CSpace (sp24) :=
  propLogic24 _ _ _ Shared03.fact129 Shared03.fact1043 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1062 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic24 _ _ _ Shared03.fact131 Shared03.fact1023 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1063 : ¬(CompactSpace (sp24)) :=
  propLogic18 _ _ _ Shared03.fact1009 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1064 : LocallyCompactSpace (sp24) :=
  propLogic24 _ _ _ Shared03.fact130 Shared03.fact1036 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1065 : PrespectralSpace (sp24) :=
  propLogic24 _ _ _ Shared03.fact510 Shared03.fact1018 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1066 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic18 _ _ _ Shared03.fact1005 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1067 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic18 _ _ _ Shared03.fact1039 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1068 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic23 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1069 : ¬(Finite (sp24)) :=
  propLogic23 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1070 : ¬(Countable (sp24)) :=
  propLogic18 _ _ _ Shared03.fact1026 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1071 : FirstCountableTopology (sp24) :=
  propLogic24 _ _ _ Shared03.fact516 Shared03.fact1032 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1072 : ¬(SecondCountableTopology (sp24)) :=
  propLogic18 _ _ _ Shared03.fact1051 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1073 : BaireSpace (sp24) :=
  propLogic24 _ _ _ Shared00.fact288 Shared03.fact1003 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1074 : T0Space (sp24) :=
  propLogic24 _ _ _ Shared03.fact98 Shared03.fact1055 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1075 : TopologyByExample.TDSpace (sp20) :=
  propLogic24 _ _ _ Shared03.fact714 fact337 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1076 : AlexandrovDiscrete (sp20) :=
  propLogic24 _ _ _ Shared03.fact703 fact342 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1077 : TopologyByExample.TDSpace (sp18) :=
  propLogic10 _ _ _ Shared01.fact267 Shared03.fact393 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp47)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1078 : ¬(T1Space (sp18)) :=
  have _h2244 : Nonempty (sp47) := condition812
  have _h2245 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic23 _ _ _ Shared01.fact269 («conditional_rule.product-t1» (X := (sp47)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1079 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2248 : Nonempty (sp47) := condition812
  have _h2249 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic44 _ _ _ Shared03.fact616 («conditional_rule.product-kc-space-factors» (X := (sp47)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1080 : ¬(T2Space (sp18)) :=
  have _h2252 : Nonempty (sp47) := condition812
  have _h2253 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact620 («conditional_rule.product-t2» (X := (sp47)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1081 : TopologyByExample.SoberSpace (sp18) :=
  propLogic10 _ _ _ Shared01.fact261 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp47)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1082 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic4 _ _ fact1081 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp18)))
private theorem fact1083 : ¬(AlexandrovDiscrete (sp18)) :=
  have _h2260 : Nonempty (sp47) := condition812
  have _h2261 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact341 («conditional_rule.product-alexandrov» (X := (sp47)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1084 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  have _h2264 : Nonempty (sp47) := condition812
  have _h2265 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic46 _ _ _ _ _ Shared03.fact383 («conditional_rule.product-scott-transfers» (X := (sp47)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1085 : ¬(TopologyByExample.BSpace (sp18)) :=
  have _h2268 : Nonempty (sp47) := condition812
  have _h2269 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact347 («conditional_rule.product-b-space» (X := (sp47)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1086 : ¬(TopologyByExample.CSpace (sp18)) :=
  have _h2272 : Nonempty (sp47) := condition812
  have _h2273 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact346 («conditional_rule.product-c-space» (X := (sp47)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1087 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2276 : Nonempty (sp47) := condition812
  have _h2277 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact339 («conditional_rule.product-zero-dimensional» (X := (sp47)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1088 : ¬(Finite (sp18)) :=
  have _h2280 : Nonempty (sp47) := condition812
  have _h2281 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact369 («conditional_rule.product-finite» (X := (sp47)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1089 : BaireSpace (sp18) :=
  have _h2284 : Nonempty (sp47) := condition812
  have _h2285 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic59 _ _ _ _ _ _ _ Shared01.fact218 Shared03.fact496 Shared03.fact498 («conditional_rule.product-baire-transfers» (X := (sp47)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1090 : TopologyByExample.TDSpace (sp39) :=
  propLogic24 _ _ _ fact397 Shared03.fact393 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1091 : T1Space (sp39) :=
  propLogic24 _ _ _ fact396 Shared03.fact338 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1092 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic18 _ _ _ Shared03.fact616 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1093 : ¬(T2Space (sp39)) :=
  propLogic18 _ _ _ Shared03.fact620 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1094 : TopologyByExample.DSpace (sp39) :=
  propLogic24 _ _ _ fact402 Shared03.fact366 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1095 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1096 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic24 _ _ _ fact1095 Shared03.fact498 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1097 : TopologyByExample.SoberSpace (sp39) :=
  propLogic24 _ _ _ fact432 Shared03.fact497 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1098 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic18 _ _ _ Shared03.fact341 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1099 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic18 _ _ _ Shared03.fact383 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1100 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic18 _ _ _ Shared03.fact347 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1101 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic18 _ _ _ Shared03.fact346 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1102 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic24 _ _ _ fact423 Shared03.fact512 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1103 : CompactSpace (sp39) :=
  propLogic24 _ _ _ fact419 Shared03.fact506 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1104 : LocallyCompactSpace (sp39) :=
  propLogic24 _ _ _ fact422 Shared03.fact496 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1105 : PrespectralSpace (sp39) :=
  propLogic24 _ _ _ fact429 Shared03.fact495 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1106 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic18 _ _ _ Shared03.fact359 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1107 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic18 _ _ _ Shared03.fact380 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1108 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic18 _ _ _ Shared03.fact339 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1109 : ¬(Finite (sp39)) :=
  propLogic18 _ _ _ Shared03.fact369 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1110 : ¬(Countable (sp39)) :=
  propLogic18 _ _ _ Shared03.fact362 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1111 : FirstCountableTopology (sp39) :=
  propLogic24 _ _ _ fact433 Shared03.fact375 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1112 : ¬(SecondCountableTopology (sp39)) :=
  propLogic23 _ _ _ fact407 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1113 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact419 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1114 : BaireSpace TopologyByExample.DoubleArrow :=
  propLogic9 _ _ _ fact1113 fact421 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1115 : BaireSpace (sp39) :=
  propLogic24 _ _ _ fact1114 Shared03.fact499 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1116 : T0Space (sp39) :=
  propLogic24 _ _ _ fact444 Shared03.fact397 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1117 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic71 _ _ _ Shared03.fact602 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1118 : ¬(T1Space (sp15)) :=
  propLogic71 _ _ _ Shared03.fact604 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1119 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic71 _ _ _ Shared03.fact597 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1120 : ¬(T2Space (sp15)) :=
  propLogic71 _ _ _ Shared03.fact605 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1121 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic71 _ _ _ Shared03.fact594 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1122 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic71 _ _ _ Shared03.fact606 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1123 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic71 _ _ _ Shared03.fact601 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1124 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic71 _ _ _ Shared03.fact584 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1125 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic71 _ _ _ Shared03.fact599 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1126 : TopologyByExample.BSpace (sp15) :=
  propLogic72 _ _ _ Shared03.fact1016 Shared03.fact585 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1127 : TopologyByExample.CSpace (sp15) :=
  propLogic72 _ _ _ Shared03.fact1042 Shared03.fact587 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1128 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic72 _ _ _ Shared03.fact1022 Shared03.fact592 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1129 : ¬(CompactSpace (sp15)) :=
  propLogic70 _ _ _ Shared03.fact1008 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1130 : LocallyCompactSpace (sp15) :=
  propLogic72 _ _ _ Shared03.fact998 Shared03.fact598 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1131 : PrespectralSpace (sp15) :=
  propLogic72 _ _ _ Shared03.fact1017 Shared03.fact591 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1132 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic72 _ _ _ Shared02.fact200 Shared03.fact589 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1133 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic70 _ _ _ Shared03.fact1038 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1134 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic71 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1135 : ¬(Finite (sp15)) :=
  propLogic70 _ _ _ Shared03.fact1007 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1136 : ¬(Countable (sp15)) :=
  propLogic70 _ _ _ Shared03.fact1025 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1137 : FirstCountableTopology (sp15) :=
  propLogic72 _ _ _ Shared03.fact1031 Shared03.fact596 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1138 : ¬(SecondCountableTopology (sp15)) :=
  propLogic70 _ _ _ Shared03.fact1050 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1139 : BaireSpace (sp15) :=
  propLogic72 _ _ _ Shared02.fact195 Shared03.fact586 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1140 : T0Space (sp15) :=
  propLogic72 _ _ _ Shared03.fact1054 Shared03.fact603 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1141 : TopologyByExample.TDSpace (sp37) :=
  propLogic24 _ _ _ Shared02.fact218 Shared03.fact236 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1142 : ¬(T1Space (sp37)) :=
  propLogic18 _ _ _ Shared03.fact237 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1143 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic18 _ _ _ Shared03.fact234 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1144 : ¬(T2Space (sp37)) :=
  propLogic18 _ _ _ Shared03.fact238 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1145 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic18 _ _ _ Shared03.fact228 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1146 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic18 _ _ _ Shared03.fact233 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1147 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic18 _ _ _ Shared03.fact235 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1148 : AlexandrovDiscrete (sp37) :=
  propLogic24 _ _ _ Shared03.fact1015 Shared03.fact210 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1149 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic18 _ _ _ Shared03.fact229 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1150 : TopologyByExample.BSpace (sp37) :=
  propLogic24 _ _ _ Shared03.fact1016 Shared03.fact211 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1151 : TopologyByExample.CSpace (sp37) :=
  propLogic24 _ _ _ Shared03.fact1042 Shared03.fact213 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1152 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic24 _ _ _ Shared03.fact1022 Shared03.fact226 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1153 : ¬(CompactSpace (sp37)) :=
  propLogic23 _ _ _ Shared03.fact1008 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1154 : LocallyCompactSpace (sp37) :=
  propLogic24 _ _ _ Shared03.fact998 Shared03.fact225 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1155 : PrespectralSpace (sp37) :=
  propLogic24 _ _ _ Shared03.fact1017 Shared03.fact217 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1156 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic24 _ _ _ Shared02.fact200 Shared03.fact215 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1157 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic23 _ _ _ Shared03.fact1038 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1158 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic18 _ _ _ Shared03.fact239 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1159 : ¬(Finite (sp37)) :=
  propLogic18 _ _ _ Shared03.fact230 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1160 : ¬(Countable (sp37)) :=
  propLogic18 _ _ _ Shared03.fact227 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1161 : FirstCountableTopology (sp37) :=
  propLogic24 _ _ _ Shared03.fact1031 Shared03.fact231 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1162 : ¬(SecondCountableTopology (sp37)) :=
  propLogic18 _ _ _ Shared03.fact222 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1163 : BaireSpace (sp37) :=
  propLogic24 _ _ _ Shared02.fact195 Shared03.fact212 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1164 : T0Space (sp37) :=
  propLogic24 _ _ _ Shared03.fact1054 Shared03.fact232 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1165 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic23 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1166 : ¬(T1Space (sp19)) :=
  propLogic23 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1167 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic23 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1168 : ¬(T2Space (sp19)) :=
  propLogic23 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1169 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic18 _ _ _ Shared00.fact964 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1170 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic18 _ _ _ Shared00.fact985 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1171 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic18 _ _ _ Shared00.fact979 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1172 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic23 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1173 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic24 _ _ _ Shared02.fact925 Shared00.fact974 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1174 : TopologyByExample.BSpace (sp43) :=
  propLogic24 _ _ _ Shared03.fact1016 Shared01.fact404 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1175 : TopologyByExample.BSpace (sp19) :=
  propLogic24 _ _ _ Shared03.fact128 fact1174 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1176 : TopologyByExample.CSpace (sp43) :=
  propLogic24 _ _ _ Shared03.fact1042 Shared01.fact406 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1177 : TopologyByExample.CSpace (sp19) :=
  propLogic24 _ _ _ Shared03.fact129 fact1176 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1178 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic24 _ _ _ Shared03.fact131 Shared00.fact961 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1179 : ¬(CompactSpace (sp19)) :=
  propLogic18 _ _ _ Shared00.fact957 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1180 : LocallyCompactSpace (sp19) :=
  propLogic24 _ _ _ Shared03.fact130 Shared00.fact970 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1181 : PrespectralSpace (sp43) :=
  propLogic24 _ _ _ Shared03.fact1017 Shared03.fact1012 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1182 : PrespectralSpace (sp19) :=
  propLogic24 _ _ _ Shared03.fact510 fact1181 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1183 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic24 _ _ _ Shared02.fact200 Shared01.fact408 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1184 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic24 _ _ _ Shared02.fact61 fact1183 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1185 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic18 _ _ _ Shared00.fact971 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1186 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic23 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1187 : ¬(Finite (sp19)) :=
  propLogic23 _ _ _ Shared03.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1188 : ¬(Countable (sp19)) :=
  propLogic18 _ _ _ Shared00.fact962 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1189 : FirstCountableTopology (sp43) :=
  propLogic24 _ _ _ Shared03.fact1031 Shared03.fact704 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1190 : FirstCountableTopology (sp19) :=
  propLogic24 _ _ _ Shared03.fact516 fact1189 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1191 : ¬(SecondCountableTopology (sp19)) :=
  propLogic18 _ _ _ Shared00.fact975 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1192 : BaireSpace (sp19) :=
  propLogic24 _ _ _ Shared00.fact288 Shared00.fact956 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1193 : T0Space (sp19) :=
  propLogic24 _ _ _ Shared03.fact98 Shared00.fact980 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact1194 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic17 _ _ _ Shared03.fact99 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1195 : ¬(T1Space (sp46)) :=
  propLogic17 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1196 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic17 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1197 : ¬(T2Space (sp46)) :=
  propLogic17 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1198 : TopologyByExample.DSpace (sp46) :=
  propLogic62 _ _ _ Shared03.fact500 Shared03.fact1045 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1199 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic62 _ _ _ Shared03.fact502 Shared03.fact1001 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1200 : TopologyByExample.SoberSpace (sp46) :=
  propLogic62 _ _ _ Shared03.fact501 Shared02.fact216 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1201 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic17 _ _ _ Shared03.fact100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1202 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic62 _ _ _ Shared02.fact925 Shared02.fact214 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1203 : TopologyByExample.BSpace (sp46) :=
  propLogic62 _ _ _ Shared03.fact128 Shared03.fact1016 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1204 : TopologyByExample.CSpace (sp46) :=
  propLogic62 _ _ _ Shared03.fact129 Shared03.fact1042 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1205 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic62 _ _ _ Shared03.fact131 Shared03.fact1022 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1206 : ¬(CompactSpace (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1008 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1207 : LocallyCompactSpace (sp46) :=
  propLogic62 _ _ _ Shared03.fact130 Shared03.fact998 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1208 : PrespectralSpace (sp46) :=
  propLogic62 _ _ _ Shared03.fact510 Shared03.fact1017 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1209 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic62 _ _ _ Shared02.fact61 Shared02.fact200 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1210 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1038 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1211 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic17 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1212 : ¬(Finite (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1007 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1213 : ¬(Countable (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1025 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1214 : FirstCountableTopology (sp46) :=
  propLogic62 _ _ _ Shared03.fact516 Shared03.fact1031 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1215 : ¬(SecondCountableTopology (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1050 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1216 : BaireSpace (sp46) :=
  propLogic62 _ _ _ Shared00.fact288 Shared02.fact195 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1217 : T0Space (sp46) :=
  propLogic62 _ _ _ Shared03.fact98 Shared03.fact1054 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1218 : TopologyByExample.TDSpace (sp43) :=
  propLogic24 _ _ _ Shared02.fact218 Shared03.fact714 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1219 : AlexandrovDiscrete (sp43) :=
  propLogic24 _ _ _ Shared03.fact1015 Shared03.fact703 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1220 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2548 : Nonempty ℕ := condition584
  have _h2549 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic44 _ _ _ Shared03.fact616 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1221 : ¬(T2Space (sp58)) :=
  have _h2552 : Nonempty ℕ := condition584
  have _h2553 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact620 («conditional_rule.product-t2» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1222 : TopologyByExample.SoberSpace (sp58) :=
  propLogic10 _ _ _ Shared01.fact201 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1223 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic4 _ _ fact1222 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp58)))
private theorem fact1224 : ¬(AlexandrovDiscrete (sp58)) :=
  have _h2560 : Nonempty ℕ := condition584
  have _h2561 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact341 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1225 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have _h2564 : Nonempty ℕ := condition584
  have _h2565 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic46 _ _ _ _ _ Shared03.fact383 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1226 : ¬(TopologyByExample.BSpace (sp58)) :=
  have _h2568 : Nonempty ℕ := condition584
  have _h2569 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact347 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1227 : ¬(TopologyByExample.CSpace (sp58)) :=
  have _h2572 : Nonempty ℕ := condition584
  have _h2573 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact346 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1228 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2576 : Nonempty ℕ := condition584
  have _h2577 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact339 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1229 : ¬(Finite (sp58)) :=
  have _h2580 : Nonempty ℕ := condition584
  have _h2581 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic18 _ _ _ Shared03.fact369 («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1230 : BaireSpace (sp58) :=
  have _h2584 : Nonempty ℕ := condition584
  have _h2585 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition585
  propLogic59 _ _ _ _ _ _ _ Shared01.fact181 Shared03.fact496 Shared03.fact498 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1231 : TopologyByExample.TDSpace (sp21) :=
  propLogic6 _ _ fact608 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1232 : Nonempty (sp42) := by
  have h2591 : Nonempty (CofiniteTopology ℕ) := condition74
  let : Nonempty (CofiniteTopology ℕ) := h2591
  have h2590 : Nonempty (sp42) := inferInstance
  exact h2590
private theorem fact1233 : ¬(T1Space (sp21)) :=
  have _h2592 : Nonempty (sp42) := condition1232
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1234 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2595 : Nonempty (sp42) := condition1232
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1235 : ¬(T2Space (sp21)) :=
  have _h2598 : Nonempty (sp42) := condition1232
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1236 : TopologyByExample.DSpace (sp21) :=
  propLogic6 _ _ fact614 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1237 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic20 _ _ fact615 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1238 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic20 _ _ fact616 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1239 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic19 _ _ fact617 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1240 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic29 _ _ _ fact618 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1241 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic20 _ _ fact619 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1242 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic20 _ _ fact620 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1243 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic6 _ _ fact622 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1244 : ¬(CompactSpace (sp21)) :=
  propLogic20 _ _ fact624 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1245 : LocallyCompactSpace (sp21) :=
  propLogic6 _ _ fact626 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1246 : PrespectralSpace (sp21) :=
  propLogic6 _ _ fact628 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1247 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic20 _ _ fact630 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1248 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic20 _ _ fact632 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1249 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2627 : Nonempty (sp42) := condition1232
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1250 : ¬(Finite (sp21)) :=
  propLogic20 _ _ fact634 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1251 : Countable (sp21) :=
  propLogic6 _ _ fact636 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1252 : FirstCountableTopology (sp21) :=
  propLogic6 _ _ fact638 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1253 : SecondCountableTopology (sp21) :=
  propLogic6 _ _ fact640 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1254 : BaireSpace (sp21) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1255 : T0Space (sp21) :=
  propLogic6 _ _ fact643 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1256 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact802 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1257 : ¬(T2Space (sp61)) :=
  propLogic18 _ _ _ Shared03.fact814 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1258 : TopologyByExample.WellFilteredSpace ℕ :=
  propLogic4 _ _ Shared01.fact184 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ)))
private theorem fact1259 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic24 _ _ _ fact1258 Shared02.fact1197 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1260 : TopologyByExample.SoberSpace (sp61) :=
  propLogic24 _ _ _ Shared01.fact201 Shared03.fact804 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1261 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic18 _ _ _ Shared03.fact951 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1262 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact981 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1263 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact955 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1264 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact954 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1265 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic18 _ _ _ Shared03.fact818 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1266 : ¬(Finite (sp61)) :=
  propLogic23 _ _ _ Shared02.fact1066 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1267 : BaireSpace (sp61) :=
  propLogic24 _ _ _ Shared01.fact181 Shared02.fact803 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1268 : TopologyByExample.TDSpace (sp57) :=
  propLogic24 _ _ _ Shared03.fact261 fact172 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1269 : ¬(T1Space (sp57)) :=
  propLogic23 _ _ _ Shared03.fact263 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1270 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic23 _ _ _ Shared03.fact253 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1271 : ¬(T2Space (sp57)) :=
  propLogic23 _ _ _ Shared03.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1272 : TopologyByExample.DSpace (sp57) :=
  propLogic24 _ _ _ Shared03.fact247 fact177 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1273 : TopologyByExample.WellFilteredSpace (OnePoint (ℕ)) :=
  propLogic83 _ _ _ _ _ _ _ _ _ _ Shared02.fact1058 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1274 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic24 _ _ _ Shared03.fact265 fact1273 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1275 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic81 _ _ _ _ _ _ _ _ _ _ Shared02.fact1058 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1276 : TopologyByExample.SoberSpace (sp57) :=
  propLogic24 _ _ _ Shared03.fact259 fact1275 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1277 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic19 _ _ Shared02.fact1067 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1278 : ¬(AlexandrovDiscrete (OnePoint (ℕ))) :=
  propLogic12 _ _ _ fact171 fact1277 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1279 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic18 _ _ _ fact1278 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1280 : ¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ))) :=
  propLogic7 _ _ _ fact172 fact1278 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1281 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic18 _ _ _ fact1280 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1282 : ¬(TopologyByExample.CSpace (OnePoint (ℕ))) :=
  propLogic7 _ _ _ fact172 fact1278 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1283 : ¬(TopologyByExample.BSpace (OnePoint (ℕ))) :=
  propLogic3 _ _ fact1282 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint (ℕ))))
private theorem fact1284 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic18 _ _ _ fact1283 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1285 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic18 _ _ _ fact1282 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1286 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic24 _ _ _ Shared03.fact134 fact189 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1287 : ¬(CompactSpace (sp57)) :=
  propLogic23 _ _ _ Shared03.fact123 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1288 : LocallyCompactSpace (sp57) :=
  propLogic24 _ _ _ Shared03.fact133 fact188 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1289 : PrespectralSpace (sp57) :=
  propLogic24 _ _ _ Shared03.fact245 fact194 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1290 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic24 _ _ _ Shared03.fact244 fact196 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1291 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic23 _ _ _ Shared03.fact175 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1292 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic23 _ _ _ Shared03.fact252 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1293 : ¬(Finite (sp57)) :=
  propLogic23 _ _ _ Shared03.fact248 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1294 : Countable (sp57) :=
  propLogic24 _ _ _ Shared03.fact147 fact202 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1295 : FirstCountableTopology (sp57) :=
  propLogic24 _ _ _ Shared03.fact249 fact690 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1296 : SecondCountableTopology (sp57) :=
  propLogic24 _ _ _ Shared03.fact258 fact693 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1297 : BaireSpace (OnePoint (ℕ)) :=
  propLogic78 _ _ Shared01.fact181 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1298 : BaireSpace (sp57) :=
  propLogic24 _ _ _ Shared03.fact241 fact1297 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1299 : T0Space (sp57) :=
  propLogic24 _ _ _ Shared03.fact195 fact207 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (OnePoint (ℕ))))
private theorem fact1300 : TopologyByExample.TDSpace (sp59) :=
  propLogic6 _ _ fact172 («conditional_rule.open-extension-t-d» (X := (OnePoint (ℕ))))
private theorem fact1301 : PreconnectedSpace (sp59) :=
  propLogic21 _ («conditional_rule.open-extension-connected» (X := (OnePoint (ℕ))))
private theorem fact1302 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic42 _ _ Shared02.fact1125 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact1303 : TopologyByExample.ScatteredSpace (sp59) :=
  propLogic6 _ _ fact1302 («conditional_rule.open-extension-scattered» (X := (OnePoint (ℕ))))
private theorem fact1304 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic33 _ _ _ fact1302 fact171 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact1305 : TopologyByExample.HasDispersionPoint (sp59) :=
  propLogic105 _ _ fact1304 («conditional_rule.open-extension-dispersion-point» (X := (OnePoint (ℕ))))
private theorem fact1306 : TopologyByExample.HasIsolatedPoint (sp59) :=
  propLogic106 _ _ _ fact1303 fact1305 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (sp59)) (h2 := h2))
private theorem fact1307 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic41 _ _ Shared02.fact1066 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact1308 : ¬(Finite (sp59)) :=
  propLogic20 _ _ fact1307 («conditional_rule.open-extension-finite» (X := (OnePoint (ℕ))))
private theorem fact1309 : ¬(Subsingleton (sp59)) :=
  propLogic1 _ _ fact1308 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp59)))
private theorem fact1310 : ¬(T1Space (sp59)) :=
  propLogic43 _ _ _ _ fact1301 fact1306 fact1309 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp59)))
private theorem fact1311 : PrespectralSpace (sp59) :=
  propLogic6 _ _ fact194 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint (ℕ))))
private theorem fact1312 : T2Space (OnePoint (ℕ)) :=
  propLogic107 _ _ _ Shared02.fact1058 Shared01.fact204 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact1313 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (ℕ))) :=
  propLogic76 _ _ _ fact1302 fact1277 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1314 : ¬(LocallyPathConnectedSpace (OnePoint (ℕ))) :=
  propLogic7 _ _ _ fact1312 fact1313 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (OnePoint (ℕ))))
private theorem fact1315 : ¬(LocallyPathConnectedSpace (sp59)) :=
  propLogic20 _ _ fact1314 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint (ℕ))))
private theorem fact1316 : ¬(IndiscreteTopology (sp59)) :=
  propLogic3 _ _ fact1315 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp59)))
private theorem fact1317 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic32 _ _ _ fact1301 fact1316 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp59)))
private theorem fact1318 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic61 _ _ _ fact1311 fact1317 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp59)))
private theorem fact1319 : CompactSpace (sp59) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := (OnePoint (ℕ))))
private theorem fact1320 : Countable (sp59) :=
  propLogic6 _ _ fact202 («conditional_rule.open-extension-countable» (X := (OnePoint (ℕ))))
private theorem fact1321 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic76 _ _ _ fact1304 fact1277 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact1322 : ¬(LocallyConnectedSpace (sp59)) :=
  propLogic20 _ _ fact1321 («conditional_rule.open-extension-locally-connected» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1323 : ¬(∃ o : LinearOrder (sp59), @OrderTopology (sp59) _ o.toPreorder) := by
  have h2777 : (∃ o : LinearOrder (sp59), @OrderTopology (sp59) _ o.toPreorder) → (PreconnectedSpace (sp59)) → (LocallyConnectedSpace (sp59)) := by
    clear * -
    let X : Type _ := sp59
    intro h1 h2
    let : PreconnectedSpace (sp59) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp59))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp59))
  have h2772 : ¬(∃ o : LinearOrder (sp59), @OrderTopology (sp59) _ o.toPreorder) := propLogic61 (PreconnectedSpace (sp59)) (∃ o : LinearOrder (sp59), @OrderTopology (sp59) _ o.toPreorder) (LocallyConnectedSpace (sp59)) fact1301 fact1322 h2777
  exact h2772
private theorem fact1324 : ¬(T2Space (sp59)) :=
  propLogic43 _ _ _ _ fact1319 fact1320 fact1323 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (sp59)))
private theorem fact1325 : TopologyByExample.DSpace (sp59) :=
  propLogic6 _ _ fact177 («conditional_rule.open-extension-d-space» (X := (OnePoint (ℕ))))
private theorem fact1326 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic6 _ _ fact1273 («conditional_rule.open-extension-well-filtered» (X := (OnePoint (ℕ))))
private theorem fact1327 : TopologyByExample.SoberSpace (sp59) :=
  propLogic6 _ _ fact1275 («conditional_rule.open-extension-sober» (X := (OnePoint (ℕ))))
private theorem fact1328 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic20 _ _ fact1278 («conditional_rule.open-extension-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact1329 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic20 _ _ fact1280 («conditional_rule.open-extension-scott» (X := (OnePoint (ℕ))))
private theorem fact1330 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic20 _ _ fact1283 («conditional_rule.open-extension-b-space» (X := (OnePoint (ℕ))))
private theorem fact1331 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic20 _ _ fact1282 («conditional_rule.open-extension-c-space» (X := (OnePoint (ℕ))))
private theorem fact1332 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic6 _ _ fact189 («conditional_rule.open-extension-core-compact» (X := (OnePoint (ℕ))))
private theorem fact1333 : LocallyCompactSpace (sp59) :=
  propLogic6 _ _ fact188 («conditional_rule.open-extension-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact1334 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic6 _ _ fact196 («conditional_rule.open-extension-coherent» (X := (OnePoint (ℕ))))
private theorem fact1335 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic20 _ _ fact198 («conditional_rule.open-extension-noetherian» (X := (OnePoint (ℕ))))
private theorem fact1336 : FirstCountableTopology (sp59) :=
  propLogic6 _ _ fact690 («conditional_rule.open-extension-first-countable» (X := (OnePoint (ℕ))))
private theorem fact1337 : SecondCountableTopology (sp59) :=
  propLogic6 _ _ fact693 («conditional_rule.open-extension-second-countable» (X := (OnePoint (ℕ))))
private theorem fact1338 : BaireSpace (sp59) :=
  propLogic6 _ _ fact1297 («conditional_rule.open-extension-baire» (X := (OnePoint (ℕ))))
private theorem fact1339 : T0Space (sp59) :=
  propLogic6 _ _ fact207 («conditional_rule.open-extension-t0» (X := (OnePoint (ℕ))))
private theorem fact1340 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic20 _ _ fact697 («conditional_rule.closed-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1341 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2813 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2813
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1342 : Nonempty (sp29) := by
  have h2814 : Nonempty TopologyByExample.NatTopScottSpace := condition1341
  let : Nonempty TopologyByExample.NatTopScottSpace := h2814
  have h2812 : Nonempty (sp29) := inferInstance
  exact h2812
private theorem fact1343 : ¬(T1Space (sp8)) :=
  have _h2815 : Nonempty (sp29) := condition1342
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1344 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2818 : Nonempty (sp29) := condition1342
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1345 : ¬(T2Space (sp8)) :=
  have _h2821 : Nonempty (sp29) := condition1342
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1346 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic20 _ _ fact701 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1347 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic20 _ _ fact702 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1348 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic20 _ _ fact703 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1349 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic19 _ _ fact704 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1350 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic29 _ _ _ fact705 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1351 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic20 _ _ fact706 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1352 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic20 _ _ fact707 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1353 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic6 _ _ fact708 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1354 : CompactSpace (sp8) :=
  propLogic6 _ _ fact709 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1355 : LocallyCompactSpace (sp8) :=
  propLogic6 _ _ fact710 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1356 : PrespectralSpace (sp8) :=
  propLogic6 _ _ fact711 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1357 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic6 _ _ fact712 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1358 : TopologicalSpace.NoetherianSpace (sp8) :=
  propLogic6 _ _ fact713 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1359 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2850 : Nonempty (sp29) := condition1342
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1360 : ¬(Finite (sp8)) :=
  propLogic20 _ _ fact715 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1361 : Countable (sp8) :=
  propLogic6 _ _ fact716 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1362 : FirstCountableTopology (sp8) :=
  propLogic6 _ _ fact717 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1363 : SecondCountableTopology (sp8) :=
  propLogic6 _ _ fact718 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1364 : BaireSpace (sp8) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1365 : T0Space (sp8) :=
  propLogic6 _ _ fact720 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1366 : TopologyByExample.TDSpace (sp32) :=
  propLogic6 _ _ Shared01.fact611 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1367 : Nonempty (sp51) := by
  have h2868 : Nonempty (CofiniteTopology ℕ) := condition74
  let : Nonempty (CofiniteTopology ℕ) := h2868
  have h2869 : Nonempty TopologyByExample.NatUpperSpace := condition721
  let : Nonempty TopologyByExample.NatUpperSpace := h2869
  have h2867 : Nonempty (sp51) := inferInstance
  exact h2867
private theorem fact1368 : ¬(T1Space (sp32)) :=
  have _h2870 : Nonempty (sp51) := condition1367
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1369 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2873 : Nonempty (sp51) := condition1367
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1370 : ¬(T2Space (sp32)) :=
  have _h2876 : Nonempty (sp51) := condition1367
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1371 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic20 _ _ Shared01.fact605 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1372 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic20 _ _ Shared01.fact613 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1373 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic20 _ _ Shared01.fact610 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1374 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic19 _ _ Shared01.fact595 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1375 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic29 _ _ _ Shared01.fact608 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1376 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic20 _ _ Shared01.fact596 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1377 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic20 _ _ Shared01.fact598 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1378 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic6 _ _ Shared01.fact603 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1379 : CompactSpace (sp32) :=
  propLogic6 _ _ Shared01.fact601 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1380 : LocallyCompactSpace (sp32) :=
  propLogic6 _ _ Shared01.fact607 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1381 : PrespectralSpace (sp32) :=
  propLogic6 _ _ Shared01.fact602 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1382 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic6 _ _ Shared01.fact600 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1383 : TopologicalSpace.NoetherianSpace (sp32) :=
  propLogic6 _ _ Shared01.fact599 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1384 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2905 : Nonempty (sp51) := condition1367
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1385 : ¬(Finite (sp32)) :=
  propLogic20 _ _ fact726 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1386 : Countable (sp32) :=
  propLogic6 _ _ Shared01.fact604 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1387 : FirstCountableTopology (sp32) :=
  propLogic6 _ _ Shared01.fact606 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1388 : SecondCountableTopology (sp32) :=
  propLogic6 _ _ Shared01.fact609 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1389 : BaireSpace (sp32) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1390 : T0Space (sp32) :=
  propLogic6 _ _ Shared01.fact612 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1391 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic20 _ _ Shared02.fact1123 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1392 : Nonempty (sp50) := by
  have h2923 : Nonempty (CofiniteTopology ℕ) := condition74
  let : Nonempty (CofiniteTopology ℕ) := h2923
  have h2924 : Nonempty TopologyByExample.NatTopScottSpace := condition1341
  let : Nonempty TopologyByExample.NatTopScottSpace := h2924
  have h2922 : Nonempty (sp50) := inferInstance
  exact h2922
private theorem fact1393 : ¬(T1Space (sp30)) :=
  have _h2925 : Nonempty (sp50) := condition1392
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1394 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h2928 : Nonempty (sp50) := condition1392
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1395 : ¬(T2Space (sp30)) :=
  have _h2931 : Nonempty (sp50) := condition1392
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1396 : TopologyByExample.DSpace (sp30) :=
  propLogic6 _ _ Shared02.fact1098 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1397 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic20 _ _ Shared02.fact1130 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1398 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic20 _ _ Shared02.fact1121 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1399 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic19 _ _ Shared02.fact1050 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1400 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic29 _ _ _ Shared02.fact1116 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1401 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic20 _ _ Shared02.fact1052 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1402 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic20 _ _ Shared02.fact1054 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1403 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic6 _ _ Shared02.fact1088 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1404 : CompactSpace (sp30) :=
  propLogic6 _ _ Shared00.fact591 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1405 : LocallyCompactSpace (sp30) :=
  propLogic6 _ _ Shared02.fact1109 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1406 : PrespectralSpace (sp30) :=
  propLogic6 _ _ Shared02.fact1083 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1407 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic6 _ _ Shared02.fact1064 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1408 : TopologicalSpace.NoetherianSpace (sp30) :=
  propLogic6 _ _ Shared02.fact1063 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1409 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h2960 : Nonempty (sp50) := condition1392
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1410 : ¬(Finite (sp30)) :=
  propLogic20 _ _ Shared02.fact1100 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1411 : Countable (sp30) :=
  propLogic6 _ _ Shared00.fact597 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1412 : FirstCountableTopology (sp30) :=
  propLogic6 _ _ Shared02.fact1106 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1413 : SecondCountableTopology (sp30) :=
  propLogic6 _ _ Shared02.fact1119 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1414 : BaireSpace (sp30) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1415 : T0Space (sp30) :=
  propLogic6 _ _ Shared02.fact1128 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1416 : TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared01.fact203 fact172 («conditional_rule.sum-t-d» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1417 : T1Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared02.fact1093 fact171 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1418 : TopologyByExample.KCSpace (OnePoint (ℕ)) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared02.fact1058 Shared02.fact1103 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1419 : TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared01.fact184 fact1418 («conditional_rule.sum-kc-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1420 : T2Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared02.fact1058 fact1312 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1421 : TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared02.fact1094 fact177 («conditional_rule.sum-d-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1422 : TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ fact1258 fact1273 («conditional_rule.sum-well-filtered» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1423 : TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared01.fact201 fact1275 («conditional_rule.sum-sober» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1424 : ¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic18 _ _ _ fact1278 («conditional_rule.sum-alexandrov» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1425 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic18 _ _ _ fact1280 («conditional_rule.sum-scott» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1426 : ¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic18 _ _ _ fact1283 («conditional_rule.sum-b-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1427 : ¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic18 _ _ _ fact1282 («conditional_rule.sum-c-space» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1428 : TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared02.fact1085 fact189 («conditional_rule.sum-core-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1429 : ¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic23 _ _ _ Shared02.fact1067 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1430 : LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared02.fact1075 fact188 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1431 : PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared02.fact1076 fact194 («conditional_rule.sum-compact-open-basis» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1432 : TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared01.fact185 fact196 («conditional_rule.sum-coherent» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1433 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic23 _ _ _ Shared01.fact199 («conditional_rule.sum-noetherian» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1434 : ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared02.fact1072 fact193 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1435 : ¬(Finite ((ℕ) ⊕ (OnePoint (ℕ)))) :=
  propLogic23 _ _ _ Shared02.fact1066 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1436 : Countable ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared01.fact192 fact202 («conditional_rule.sum-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1437 : FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared02.fact1103 fact690 («conditional_rule.sum-first-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1438 : SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared02.fact1102 fact693 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1439 : BaireSpace ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared01.fact181 fact1297 («conditional_rule.sum-baire» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1440 : T0Space ((ℕ) ⊕ (OnePoint (ℕ))) :=
  propLogic24 _ _ _ Shared02.fact1126 fact207 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (OnePoint (ℕ))))
private theorem fact1441 : TopologyByExample.BSpace ℕ :=
  propLogic4 _ _ Shared01.fact179 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (ℕ)))
private theorem fact1442 : TopologyByExample.CSpace ℕ :=
  propLogic4 _ _ fact1441 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ)))
private theorem fact1443 : TopologyByExample.ScottTopologySpace ℕ :=
  propLogic33 _ _ _ fact1442 Shared02.fact1094 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (ℕ)))
private theorem fact1444 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact884 («conditional_rule.sum-t-d» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1445 : ¬(T1Space (sp23)) :=
  propLogic25 _ _ _ Shared03.fact885 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1446 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact887 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1447 : ¬(T2Space (sp23)) :=
  propLogic25 _ _ _ Shared03.fact889 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1448 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
private theorem fact1449 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1448 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1450 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1449 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1451 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact1450 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1452 : TopologyByExample.DSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact1451 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1453 : TopologyByExample.DSpace (sp23) :=
  propLogic62 _ _ _ fact1452 Shared03.fact880 («conditional_rule.sum-d-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1454 : TopologyByExample.KCSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact1450 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1455 : TopologyByExample.WellFilteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1454 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1456 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic62 _ _ _ fact1455 Shared03.fact879 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1457 : TopologyByExample.SoberSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact1450 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1458 : TopologyByExample.SoberSpace (sp23) :=
  propLogic62 _ _ _ fact1457 Shared03.fact878 («conditional_rule.sum-sober» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1459 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic25 _ _ _ Shared03.fact869 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1460 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1448 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1461 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1448 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1462 : AlexandrovDiscrete TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic9 _ _ _ fact1460 fact1461 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1463 : TopologyByExample.BSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1462 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1464 : TopologyByExample.CSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1463 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1465 : TopologyByExample.ScottTopologySpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic33 _ _ _ fact1464 fact1452 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1466 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic62 _ _ _ fact1465 Shared03.fact883 («conditional_rule.sum-scott» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1467 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact873 («conditional_rule.sum-b-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1468 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact872 («conditional_rule.sum-c-space» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1469 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact870 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1470 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h3084 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h3084
  have h3085 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h3084
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h3085
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h3084
    let h_infinite := h3085
    exact (Infinite.not_finite))
private theorem fact1471 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ _ fact1448 fact1470 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1472 : ¬(CompactSpace (sp23)) :=
  propLogic17 _ _ _ fact1471 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1473 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact871 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1474 : ¬(PrespectralSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact877 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1475 : TopologyByExample.CoherentSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact1454 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1476 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic62 _ _ _ fact1475 Shared03.fact875 («conditional_rule.sum-coherent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1477 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic1 _ _ fact1471 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1478 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic17 _ _ _ fact1477 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1479 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact891 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1480 : ¬(Finite (sp23)) :=
  propLogic17 _ _ _ fact1470 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1481 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h3106 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h3106
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h3106
    exact (not_countable))
private theorem fact1482 : ¬(Countable (sp23)) :=
  propLogic17 _ _ _ fact1481 («conditional_rule.sum-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1483 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic5 _ _ fact1449 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1484 : FirstCountableTopology (sp23) :=
  propLogic62 _ _ _ fact1483 Shared03.fact882 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1485 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1448 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1486 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic34 _ _ _ fact1485 fact1481 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1487 : ¬(SecondCountableTopology (sp23)) :=
  propLogic17 _ _ _ fact1486 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1488 : ¬(BaireSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact874 («conditional_rule.sum-baire» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1489 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact1485 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact1490 : T0Space (sp23) :=
  propLogic62 _ _ _ fact1489 Shared03.fact866 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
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
-- 10001000000111110000000: sum(either-or, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (63505 : Nat).testBit i.val) :=
  Core.mk_realises 63505 (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_true fact60) (dec_true fact61) (dec_true fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63505 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact71, realises117⟩
-- 10000000000111111000000: product(cofinite-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact687, Shared03.fact690, Shared03.fact681, Shared03.fact692, Shared03.fact677, Shared03.fact693, Shared03.fact685, Shared03.fact662, Shared03.fact683, Shared03.fact663, Shared03.fact666, Shared03.fact675, Shared03.fact672, Shared03.fact682, Shared03.fact674, Shared03.fact669, Shared03.fact668, Shared03.fact696, Shared03.fact678, Shared03.fact676, Shared03.fact679, Shared03.fact684, Shared03.fact665⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (129025 : Nat).testBit i.val) :=
  Core.mk_realises 129025 (dec_true Shared03.fact687) (dec_false Shared03.fact690) (dec_false Shared03.fact681) (dec_false Shared03.fact692) (dec_false Shared03.fact677) (dec_false Shared03.fact693) (dec_false Shared03.fact685) (dec_false Shared03.fact662) (dec_false Shared03.fact683) (dec_false Shared03.fact663) (dec_false Shared03.fact666) (dec_true Shared03.fact675) (dec_true Shared03.fact672) (dec_true Shared03.fact682) (dec_true Shared03.fact674) (dec_true Shared03.fact669) (dec_true Shared03.fact668) (dec_false Shared03.fact696) (dec_false Shared03.fact678) (dec_false Shared03.fact676) (dec_false Shared03.fact679) (dec_false Shared03.fact684) (dec_false Shared03.fact665)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129025 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact688, realises123⟩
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
theorem witness204 : (TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))))) := ⟨fact173, fact174, fact175, fact176, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact190, fact191, fact192, fact195, fact197, fact199, fact200, fact201, fact203, fact204, fact205, fact206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (OnePoint (ℕ))) = (fun i ↦ (587795 : Nat).testBit i.val) :=
  Core.mk_realises 587795 (dec_true fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_true fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact190) (dec_true fact191) (dec_true fact192) (dec_true fact195) (dec_true fact197) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206)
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
-- 11001000000111100000100: sum(double-arrow, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness257 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact398, fact399, fact400, fact401, fact403, fact404, fact405, fact411, fact413, fact416, fact417, fact424, fact425, fact426, fact430, fact431, fact436, fact437, fact439, fact440, fact441, fact442, fact443⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  Core.mk_realises 1079315 (dec_true fact398) (dec_true fact399) (dec_false fact400) (dec_false fact401) (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_false fact411) (dec_false fact413) (dec_false fact416) (dec_false fact417) (dec_true fact424) (dec_true fact425) (dec_true fact426) (dec_true fact430) (dec_false fact431) (dec_false fact436) (dec_false fact437) (dec_false fact439) (dec_false fact440) (dec_true fact441) (dec_false fact442) (dec_false fact443)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact445, realises257⟩
-- 00000000011101110000100: sum(nat-top-scott, sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness301 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact446, fact447, fact448, fact449, fact451, fact453, fact455, fact456, fact458, fact460, fact462, fact464, fact466, fact468, fact470, fact472, fact474, fact475, fact476, fact478, fact480, fact482, fact484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises301 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  Core.mk_realises 1109504 (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact451) (dec_false fact453) (dec_false fact455) (dec_false fact456) (dec_false fact458) (dec_true fact460) (dec_true fact462) (dec_true fact464) (dec_false fact466) (dec_true fact468) (dec_true fact470) (dec_true fact472) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact478) (dec_true fact480) (dec_false fact482) (dec_false fact484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow301 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact486, realises301⟩
-- 10000001011101110000100: sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness302 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact487, fact488, fact489, fact490, fact450, fact452, fact454, fact491, fact457, fact459, fact461, fact463, fact465, fact467, fact469, fact471, fact473, fact492, fact493, fact477, fact479, fact481, fact483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises302 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  Core.mk_realises 1109633 (dec_true fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact450) (dec_false fact452) (dec_false fact454) (dec_true fact491) (dec_false fact457) (dec_true fact459) (dec_true fact461) (dec_true fact463) (dec_false fact465) (dec_true fact467) (dec_true fact469) (dec_true fact471) (dec_false fact473) (dec_false fact492) (dec_false fact493) (dec_false fact477) (dec_true fact479) (dec_false fact481) (dec_false fact483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow302 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact485, realises302⟩
-- 00000000111101110000100: sum(nat-top-scott, sum(discrete-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness303 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact494, fact495, fact496, fact497, fact499, fact501, fact503, fact504, fact506, fact508, fact510, fact512, fact514, fact516, fact518, fact520, fact522, fact523, fact524, fact526, fact528, fact530, fact532⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises303 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  Core.mk_realises 1109760 (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact499) (dec_false fact501) (dec_false fact503) (dec_false fact504) (dec_true fact506) (dec_true fact508) (dec_true fact510) (dec_true fact512) (dec_false fact514) (dec_true fact516) (dec_true fact518) (dec_true fact520) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact526) (dec_true fact528) (dec_false fact530) (dec_false fact532)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow303 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact534, realises303⟩
-- 10000001111101110000100: sum(discrete-reals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness304 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact535, fact536, fact537, fact538, fact498, fact500, fact502, fact539, fact505, fact507, fact509, fact511, fact513, fact515, fact517, fact519, fact521, fact540, fact541, fact525, fact527, fact529, fact531⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises304 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  Core.mk_realises 1109889 (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact498) (dec_false fact500) (dec_false fact502) (dec_true fact539) (dec_true fact505) (dec_true fact507) (dec_true fact509) (dec_true fact511) (dec_false fact513) (dec_true fact515) (dec_true fact517) (dec_true fact519) (dec_false fact521) (dec_false fact540) (dec_false fact541) (dec_false fact525) (dec_true fact527) (dec_false fact529) (dec_false fact531)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow304 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109889 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact533, realises304⟩
-- 11001000000111110000100: sum(double-arrow, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness309 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) := ⟨fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises309 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  Core.mk_realises 1112083 (dec_true fact542) (dec_true fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_true fact554) (dec_true fact555) (dec_true fact556) (dec_true fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_true fact564) (dec_false fact565) (dec_false fact566)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)), inferInstance, fact567, realises309⟩
-- 11001000000101100000110: sum(cofinite-naturals, product(discrete-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness359 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact569, fact571, fact572, fact573, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact583, fact587, fact589, fact591, fact593, fact595, fact596, fact597, fact599, fact601, fact603, fact604⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises359 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  Core.mk_realises 3172371 (dec_true fact569) (dec_true fact571) (dec_false fact572) (dec_false fact573) (dec_true fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_true fact583) (dec_false fact587) (dec_true fact589) (dec_true fact591) (dec_false fact593) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact599) (dec_true fact601) (dec_true fact603) (dec_false fact604)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow359 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172371 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact606, realises359⟩
-- 11001000000101100001110: sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness438 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact608, fact610, fact611, fact612, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact622, fact624, fact626, fact628, fact630, fact632, fact633, fact634, fact636, fact638, fact640, fact641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises438 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  Core.mk_realises 3696659 (dec_true fact608) (dec_true fact610) (dec_false fact611) (dec_false fact612) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_true fact622) (dec_false fact624) (dec_true fact626) (dec_true fact628) (dec_false fact630) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_true fact636) (dec_true fact638) (dec_true fact640) (dec_false fact641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow438 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696659 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact643, realises438⟩
-- 11001000000101110001110: sum(cofinite-naturals, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness472 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) := ⟨fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises472 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (ℕ)) = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  Core.mk_realises 3729427 (dec_true fact644) (dec_true fact645) (dec_false fact646) (dec_false fact647) (dec_true fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_true fact655) (dec_false fact656) (dec_true fact657) (dec_true fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_true fact663) (dec_true fact664) (dec_true fact665) (dec_false fact666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow472 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729427 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (ℕ)), inferInstance, fact667, realises472⟩
-- 11001000000111110001110: sum(cofinite-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness482 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))))) := ⟨fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact691, fact694, fact695⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises482 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  Core.mk_realises 3733523 (dec_true fact668) (dec_true fact669) (dec_false fact670) (dec_false fact671) (dec_true fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_true fact679) (dec_true fact680) (dec_true fact681) (dec_true fact682) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_true fact687) (dec_true fact691) (dec_true fact694) (dec_false fact695)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow482 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733523 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact696, realises482⟩
-- 00000000000111111001110: sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness488 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises488 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  Core.mk_realises 3799040 (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_true fact708) (dec_true fact709) (dec_true fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716) (dec_true fact717) (dec_true fact718) (dec_false fact719)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow488 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact720, realises488⟩
-- 10000000000111111001110: product(cofinite-naturals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness489 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact611, fact722, fact723, fact724, Shared01.fact605, Shared01.fact613, Shared01.fact610, Shared01.fact595, Shared01.fact608, Shared01.fact596, Shared01.fact598, Shared01.fact603, Shared01.fact601, Shared01.fact607, Shared01.fact602, Shared01.fact600, Shared01.fact599, fact725, fact726, Shared01.fact604, Shared01.fact606, Shared01.fact609, Shared01.fact597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises489 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  Core.mk_realises 3799041 (dec_true Shared01.fact611) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false Shared01.fact605) (dec_false Shared01.fact613) (dec_false Shared01.fact610) (dec_false Shared01.fact595) (dec_false Shared01.fact608) (dec_false Shared01.fact596) (dec_false Shared01.fact598) (dec_true Shared01.fact603) (dec_true Shared01.fact601) (dec_true Shared01.fact607) (dec_true Shared01.fact602) (dec_true Shared01.fact600) (dec_true Shared01.fact599) (dec_false fact725) (dec_false fact726) (dec_true Shared01.fact604) (dec_true Shared01.fact606) (dec_true Shared01.fact609) (dec_false Shared01.fact597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow489 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact612, realises489⟩
-- 00001000000111111001110: product(cofinite-naturals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness490 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared02.fact1123, Shared00.fact617, Shared00.fact607, Shared00.fact619, Shared02.fact1098, Shared02.fact1130, Shared02.fact1121, Shared02.fact1050, Shared02.fact1116, Shared02.fact1052, Shared02.fact1054, Shared02.fact1088, Shared00.fact591, Shared02.fact1109, Shared02.fact1083, Shared02.fact1064, Shared02.fact1063, Shared00.fact623, Shared02.fact1100, Shared00.fact597, Shared02.fact1106, Shared02.fact1119, Shared00.fact585⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises490 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  Core.mk_realises 3799056 (dec_false Shared02.fact1123) (dec_false Shared00.fact617) (dec_false Shared00.fact607) (dec_false Shared00.fact619) (dec_true Shared02.fact1098) (dec_false Shared02.fact1130) (dec_false Shared02.fact1121) (dec_false Shared02.fact1050) (dec_false Shared02.fact1116) (dec_false Shared02.fact1052) (dec_false Shared02.fact1054) (dec_true Shared02.fact1088) (dec_true Shared00.fact591) (dec_true Shared02.fact1109) (dec_true Shared02.fact1083) (dec_true Shared02.fact1064) (dec_true Shared02.fact1063) (dec_false Shared00.fact623) (dec_false Shared02.fact1100) (dec_true Shared00.fact597) (dec_true Shared02.fact1106) (dec_true Shared02.fact1119) (dec_false Shared00.fact585)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow490 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared02.fact1128, realises490⟩
-- 10001000000111111001110: open-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness491 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := ⟨Shared02.fact511, Shared02.fact514, Shared02.fact504, Shared02.fact515, Shared02.fact496, Shared02.fact516, Shared02.fact510, Shared02.fact472, Shared02.fact508, Shared02.fact479, Shared02.fact486, Shared02.fact494, fact727, Shared02.fact505, Shared02.fact491, Shared02.fact489, fact728, Shared02.fact517, Shared02.fact500, Shared02.fact495, Shared02.fact503, Shared02.fact509, Shared02.fact485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises491 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  Core.mk_realises 3799057 (dec_true Shared02.fact511) (dec_false Shared02.fact514) (dec_false Shared02.fact504) (dec_false Shared02.fact515) (dec_true Shared02.fact496) (dec_false Shared02.fact516) (dec_false Shared02.fact510) (dec_false Shared02.fact472) (dec_false Shared02.fact508) (dec_false Shared02.fact479) (dec_false Shared02.fact486) (dec_true Shared02.fact494) (dec_true fact727) (dec_true Shared02.fact505) (dec_true Shared02.fact491) (dec_true Shared02.fact489) (dec_true fact728) (dec_false Shared02.fact517) (dec_false Shared02.fact500) (dec_true Shared02.fact495) (dec_true Shared02.fact503) (dec_true Shared02.fact509) (dec_false Shared02.fact485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow491 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℕ)), inferInstance, Shared02.fact513, realises491⟩
-- 10000000000111000000001: closed-extension(sum(telophase, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness540 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact729, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises540 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  Core.mk_realises 4208641 (dec_true fact729) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_true fact741) (dec_true fact742) (dec_true fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_true fact752)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow540 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact753, realises540⟩
-- 00001000000111000000001: sum(telophase, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness541 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises541 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  Core.mk_realises 4208656 (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_true fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_true fact765) (dec_true fact766) (dec_true fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_true fact776)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow541 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact777, realises541⟩
-- 00001000000111100000001: sum(spec-reals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness567 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises567 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  Core.mk_realises 4225040 (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_true fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_true fact789) (dec_true fact790) (dec_true fact791) (dec_true fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_true fact800)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow567 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact801, realises567⟩
-- 10001000000111100000001: product(cofinite-reals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness568 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared01.fact665, Shared01.fact667, Shared01.fact662, Shared01.fact668, Shared01.fact660, Shared01.fact669, Shared01.fact664, fact803, fact804, fact805, fact806, Shared01.fact658, Shared01.fact656, Shared01.fact663, Shared01.fact657, Shared01.fact655, fact807, Shared01.fact670, fact808, Shared01.fact659, Shared01.fact661, fact809, Shared01.fact654⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises568 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  Core.mk_realises 4225041 (dec_true Shared01.fact665) (dec_false Shared01.fact667) (dec_false Shared01.fact662) (dec_false Shared01.fact668) (dec_true Shared01.fact660) (dec_false Shared01.fact669) (dec_false Shared01.fact664) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_true Shared01.fact658) (dec_true Shared01.fact656) (dec_true Shared01.fact663) (dec_true Shared01.fact657) (dec_false Shared01.fact655) (dec_false fact807) (dec_false Shared01.fact670) (dec_false fact808) (dec_false Shared01.fact659) (dec_false Shared01.fact661) (dec_false fact809) (dec_true Shared01.fact654)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow568 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared01.fact666, realises568⟩
-- 11001000000111100000001: product(cofinite-reals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness569 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared02.fact684, Shared02.fact687, Shared02.fact674, Shared02.fact688, Shared02.fact670, Shared02.fact689, Shared02.fact682, Shared02.fact652, Shared02.fact677, Shared02.fact653, Shared02.fact656, Shared02.fact665, Shared02.fact659, Shared02.fact675, Shared02.fact662, Shared02.fact657, Shared02.fact676, Shared02.fact690, Shared02.fact671, Shared02.fact666, Shared02.fact673, Shared02.fact679, Shared02.fact655⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises569 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  Core.mk_realises 4225043 (dec_true Shared02.fact684) (dec_true Shared02.fact687) (dec_false Shared02.fact674) (dec_false Shared02.fact688) (dec_true Shared02.fact670) (dec_false Shared02.fact689) (dec_false Shared02.fact682) (dec_false Shared02.fact652) (dec_false Shared02.fact677) (dec_false Shared02.fact653) (dec_false Shared02.fact656) (dec_true Shared02.fact665) (dec_true Shared02.fact659) (dec_true Shared02.fact675) (dec_true Shared02.fact662) (dec_false Shared02.fact657) (dec_false Shared02.fact676) (dec_false Shared02.fact690) (dec_false Shared02.fact671) (dec_false Shared02.fact666) (dec_false Shared02.fact673) (dec_false Shared02.fact679) (dec_true Shared02.fact655)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow569 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225043 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact686, realises569⟩
-- 10000000000111110000001: closed-extension(sum(either-or, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness648 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact810, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises648 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  Core.mk_realises 4257793 (dec_true fact810) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_true fact824) (dec_true fact825) (dec_true fact826) (dec_true fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow648 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257793 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact836, realises648⟩
-- 00001000000111110000001: sum(either-or, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness649 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises649 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  Core.mk_realises 4257808 (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_true fact848) (dec_true fact849) (dec_true fact850) (dec_true fact851) (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow649 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact860, realises649⟩
-- 10001000000111110000001: sum(either-or, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness650 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises650 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  Core.mk_realises 4257809 (dec_true fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_true fact872) (dec_true fact873) (dec_true fact874) (dec_true fact875) (dec_true fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow650 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, fact884, realises650⟩
-- 10000000000111111000001: closed-extension(product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness660 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact885, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises660 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  Core.mk_realises 4323329 (dec_true fact885) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_true fact897) (dec_true fact898) (dec_true fact899) (dec_true fact900) (dec_true fact901) (dec_true fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow660 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323329 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact909, realises660⟩
-- 00001000000111111000001: product(cofinite-reals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness661 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) := ⟨Shared00.fact676, Shared00.fact680, Shared00.fact668, Shared00.fact682, Shared00.fact662, Shared00.fact683, Shared00.fact674, Shared00.fact628, Shared00.fact672, Shared00.fact635, Shared00.fact643, Shared00.fact655, Shared00.fact649, Shared00.fact669, Shared00.fact651, Shared00.fact646, Shared00.fact645, Shared00.fact686, Shared00.fact665, Shared00.fact659, Shared00.fact666, Shared00.fact673, Shared00.fact642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises661 : Core.studyRow ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  Core.mk_realises 4323344 (dec_false Shared00.fact676) (dec_false Shared00.fact680) (dec_false Shared00.fact668) (dec_false Shared00.fact682) (dec_true Shared00.fact662) (dec_false Shared00.fact683) (dec_false Shared00.fact674) (dec_false Shared00.fact628) (dec_false Shared00.fact672) (dec_false Shared00.fact635) (dec_false Shared00.fact643) (dec_true Shared00.fact655) (dec_true Shared00.fact649) (dec_true Shared00.fact669) (dec_true Shared00.fact651) (dec_true Shared00.fact646) (dec_true Shared00.fact645) (dec_false Shared00.fact686) (dec_false Shared00.fact665) (dec_false Shared00.fact659) (dec_false Shared00.fact666) (dec_false Shared00.fact673) (dec_true Shared00.fact642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow661 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323344 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact678, realises661⟩
-- 10001000000111111000001: open-extension(cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness662 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) := ⟨Shared03.fact331, Shared03.fact334, Shared03.fact324, Shared03.fact335, Shared03.fact318, Shared03.fact336, Shared03.fact330, Shared03.fact295, Shared03.fact328, Shared03.fact302, Shared03.fact305, Shared03.fact313, fact910, Shared03.fact325, Shared03.fact310, Shared03.fact308, fact911, Shared03.fact337, Shared03.fact321, Shared03.fact317, Shared03.fact322, Shared03.fact329, Shared03.fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises662 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  Core.mk_realises 4323345 (dec_true Shared03.fact331) (dec_false Shared03.fact334) (dec_false Shared03.fact324) (dec_false Shared03.fact335) (dec_true Shared03.fact318) (dec_false Shared03.fact336) (dec_false Shared03.fact330) (dec_false Shared03.fact295) (dec_false Shared03.fact328) (dec_false Shared03.fact302) (dec_false Shared03.fact305) (dec_true Shared03.fact313) (dec_true fact910) (dec_true Shared03.fact325) (dec_true Shared03.fact310) (dec_true Shared03.fact308) (dec_true fact911) (dec_false Shared03.fact337) (dec_false Shared03.fact321) (dec_false Shared03.fact317) (dec_false Shared03.fact322) (dec_false Shared03.fact329) (dec_true Shared03.fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow662 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℝ)), inferInstance, Shared03.fact333, realises662⟩
-- 11001000000111111000001: cofinite-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness663 : (TopologyByExample.TDSpace (CofiniteTopology ℝ)) ∧ (T1Space (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℝ))) ∧ (¬(T2Space (CofiniteTopology ℝ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ)) ∧ (CompactSpace (CofiniteTopology ℝ)) ∧ (LocallyCompactSpace (CofiniteTopology ℝ)) ∧ (PrespectralSpace (CofiniteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℝ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℝ))) ∧ (¬(Finite (CofiniteTopology ℝ))) ∧ (¬(Countable (CofiniteTopology ℝ))) ∧ (¬(FirstCountableTopology (CofiniteTopology ℝ))) ∧ (¬(SecondCountableTopology (CofiniteTopology ℝ))) ∧ (BaireSpace (CofiniteTopology ℝ)) := ⟨Shared03.fact326, Shared03.fact296, Shared03.fact680, Shared03.fact691, Shared03.fact297, Shared03.fact298, Shared03.fact299, Shared03.fact294, Shared03.fact327, Shared03.fact301, Shared03.fact300, Shared03.fact312, Shared03.fact670, Shared03.fact311, Shared03.fact309, Shared03.fact307, Shared03.fact306, Shared03.fact695, Shared03.fact320, Shared03.fact316, Shared03.fact293, Shared03.fact319, Shared03.fact303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises663 : Core.studyRow (CofiniteTopology ℝ) = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  Core.mk_realises 4323347 (dec_true Shared03.fact326) (dec_true Shared03.fact296) (dec_false Shared03.fact680) (dec_false Shared03.fact691) (dec_true Shared03.fact297) (dec_false Shared03.fact298) (dec_false Shared03.fact299) (dec_false Shared03.fact294) (dec_false Shared03.fact327) (dec_false Shared03.fact301) (dec_false Shared03.fact300) (dec_true Shared03.fact312) (dec_true Shared03.fact670) (dec_true Shared03.fact311) (dec_true Shared03.fact309) (dec_true Shared03.fact307) (dec_true Shared03.fact306) (dec_false Shared03.fact695) (dec_false Shared03.fact320) (dec_false Shared03.fact316) (dec_false Shared03.fact293) (dec_false Shared03.fact319) (dec_true Shared03.fact303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow663 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℝ), inferInstance, Shared03.fact332, realises663⟩
-- 11111110000000010100001: cohen-modified-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness670 : (TopologyByExample.TDSpace TopologyByExample.CohenModifiedPlank) ∧ (T1Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.CohenModifiedPlank) ∧ (T2Space TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.DSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CohenModifiedPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(CompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(LocallyCompactSpace TopologyByExample.CohenModifiedPlank)) ∧ (¬(PrespectralSpace TopologyByExample.CohenModifiedPlank)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CohenModifiedPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank) ∧ (¬(Finite TopologyByExample.CohenModifiedPlank)) ∧ (¬(Countable TopologyByExample.CohenModifiedPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.CohenModifiedPlank)) ∧ (BaireSpace TopologyByExample.CohenModifiedPlank) := ⟨fact914, fact913, fact915, fact912, fact916, fact917, fact918, fact920, fact921, fact925, fact924, fact926, fact927, fact923, fact928, fact929, fact930, fact931, fact933, fact932, fact919, fact934, fact936⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises670 : Core.studyRow (TopologyByExample.CohenModifiedPlank) = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  Core.mk_realises 4358271 (dec_true fact914) (dec_true fact913) (dec_true fact915) (dec_true fact912) (dec_true fact916) (dec_true fact917) (dec_true fact918) (dec_false fact920) (dec_false fact921) (dec_false fact925) (dec_false fact924) (dec_false fact926) (dec_false fact927) (dec_false fact923) (dec_false fact928) (dec_true fact929) (dec_false fact930) (dec_true fact931) (dec_false fact933) (dec_false fact932) (dec_false fact919) (dec_false fact934) (dec_true fact936)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow670 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4358271 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CohenModifiedPlank), inferInstance, fact937, realises670⟩
-- 00001000000101000000101: closed-extension(sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness758 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact938, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises758 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  Core.mk_realises 5253136 (dec_false fact938) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_true fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_true fact951) (dec_false fact952) (dec_true fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_true fact960) (dec_false fact961) (dec_true fact962)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow758 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact963, realises758⟩
-- 11001110000101000000101: product(telophase, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness762 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) := ⟨fact964, fact965, fact966, fact967, fact213, fact969, fact968, fact970, fact971, fact972, fact973, fact221, fact225, fact227, fact229, fact231, fact233, fact974, fact975, fact237, fact239, fact241, fact976⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises762 : Core.studyRow ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  Core.mk_realises 5253235 (dec_true fact964) (dec_true fact965) (dec_false fact966) (dec_false fact967) (dec_true fact213) (dec_true fact969) (dec_true fact968) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true fact221) (dec_false fact225) (dec_true fact227) (dec_false fact229) (dec_false fact231) (dec_false fact233) (dec_false fact974) (dec_false fact975) (dec_false fact237) (dec_true fact239) (dec_false fact241) (dec_true fact976)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow762 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)), inferInstance, fact244, realises762⟩
-- 00000000011101100000101: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness789 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises789 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  Core.mk_realises 5271040 (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_true fact986) (dec_true fact987) (dec_true fact988) (dec_false fact989) (dec_true fact990) (dec_true fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_true fact999)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow789 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1000, realises789⟩
-- 10000001011101100000101: sum(discrete-reals, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness790 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises790 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  Core.mk_realises 5271169 (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_false fact1009) (dec_true fact1010) (dec_true fact1011) (dec_true fact1012) (dec_false fact1013) (dec_true fact1014) (dec_true fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_true fact1021) (dec_false fact1022) (dec_true fact1023)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow790 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1024, realises790⟩
-- 00000000111101100000101: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness791 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1035, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises791 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  Core.mk_realises 5271296 (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_true fact1035) (dec_true fact1037) (dec_true fact1038) (dec_false fact1039) (dec_true fact1040) (dec_true fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_true fact1047) (dec_false fact1048) (dec_true fact1049)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow791 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1050, realises791⟩
-- 00001110111101100000101: sum(nat-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness792 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises792 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  Core.mk_realises 5271408 (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_true fact1056) (dec_true fact1057) (dec_false fact1058) (dec_true fact1059) (dec_true fact1060) (dec_true fact1061) (dec_true fact1062) (dec_false fact1063) (dec_true fact1064) (dec_true fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_true fact1071) (dec_false fact1072) (dec_true fact1073)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow792 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1074, realises792⟩
-- 10000001111101100000101: sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness793 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1075, Shared03.fact1057, Shared03.fact1035, Shared03.fact1059, Shared03.fact1028, Shared03.fact1060, Shared03.fact1053, fact1076, Shared03.fact1048, fact1034, fact1036, Shared03.fact1024, Shared03.fact1010, Shared03.fact1037, Shared03.fact1019, Shared03.fact1006, Shared03.fact1040, Shared03.fact1063, Shared03.fact1030, Shared03.fact1027, Shared03.fact1033, Shared03.fact1052, Shared03.fact1004⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises793 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  Core.mk_realises 5271425 (dec_true fact1075) (dec_false Shared03.fact1057) (dec_false Shared03.fact1035) (dec_false Shared03.fact1059) (dec_false Shared03.fact1028) (dec_false Shared03.fact1060) (dec_false Shared03.fact1053) (dec_true fact1076) (dec_true Shared03.fact1048) (dec_true fact1034) (dec_true fact1036) (dec_true Shared03.fact1024) (dec_false Shared03.fact1010) (dec_true Shared03.fact1037) (dec_true Shared03.fact1019) (dec_false Shared03.fact1006) (dec_false Shared03.fact1040) (dec_false Shared03.fact1063) (dec_false Shared03.fact1030) (dec_false Shared03.fact1027) (dec_true Shared03.fact1033) (dec_false Shared03.fact1052) (dec_true Shared03.fact1004)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow793 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, Shared03.fact1056, realises793⟩
-- 10001111111101100000101: product(poset-two-zeros, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness794 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) := ⟨fact337, Shared00.fact818, Shared00.fact805, Shared00.fact820, Shared03.fact1046, Shared00.fact821, Shared00.fact815, fact342, Shared03.fact1047, Shared00.fact773, Shared03.fact1043, Shared03.fact1023, Shared03.fact1009, Shared03.fact1036, Shared03.fact1018, Shared03.fact1005, Shared03.fact1039, Shared00.fact825, Shared00.fact800, Shared03.fact1026, Shared03.fact1032, Shared03.fact1051, Shared03.fact1003⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises794 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  Core.mk_realises 5271537 (dec_true fact337) (dec_false Shared00.fact818) (dec_false Shared00.fact805) (dec_false Shared00.fact820) (dec_true Shared03.fact1046) (dec_true Shared00.fact821) (dec_true Shared00.fact815) (dec_true fact342) (dec_true Shared03.fact1047) (dec_true Shared00.fact773) (dec_true Shared03.fact1043) (dec_true Shared03.fact1023) (dec_false Shared03.fact1009) (dec_true Shared03.fact1036) (dec_true Shared03.fact1018) (dec_false Shared03.fact1005) (dec_false Shared03.fact1039) (dec_false Shared00.fact825) (dec_false Shared00.fact800) (dec_false Shared03.fact1026) (dec_true Shared03.fact1032) (dec_false Shared03.fact1051) (dec_true Shared03.fact1003)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow794 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)), inferInstance, Shared03.fact1055, realises794⟩
-- 10001110000111100000101: product(either-or, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness800 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1077, fact1078, fact1079, fact1080, Shared01.fact678, fact1082, fact1081, fact1083, fact1084, fact1085, fact1086, Shared01.fact676, Shared01.fact674, Shared01.fact680, Shared01.fact675, Shared01.fact673, Shared01.fact681, fact1087, fact1088, Shared01.fact677, Shared01.fact679, Shared01.fact682, fact1089⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises800 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  Core.mk_realises 5273713 (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_true Shared01.fact678) (dec_true fact1082) (dec_true fact1081) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true Shared01.fact676) (dec_true Shared01.fact674) (dec_true Shared01.fact680) (dec_true Shared01.fact675) (dec_false Shared01.fact673) (dec_false Shared01.fact681) (dec_false fact1087) (dec_false fact1088) (dec_false Shared01.fact677) (dec_true Shared01.fact679) (dec_false Shared01.fact682) (dec_true fact1089)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow800 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact683, realises800⟩
-- 11001110000111100000101: sum(double-arrow, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness801 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1090, fact1091, fact1092, fact1093, fact1094, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises801 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  Core.mk_realises 5273715 (dec_true fact1090) (dec_true fact1091) (dec_false fact1092) (dec_false fact1093) (dec_true fact1094) (dec_true fact1096) (dec_true fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102) (dec_true fact1103) (dec_true fact1104) (dec_true fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_true fact1115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow801 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1116, realises801⟩
-- 00000000011101110000101: sum(discrete-reals, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness857 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises857 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  Core.mk_realises 5303808 (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_true fact1126) (dec_true fact1127) (dec_true fact1128) (dec_false fact1129) (dec_true fact1130) (dec_true fact1131) (dec_true fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_false fact1138) (dec_true fact1139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow857 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1140, realises857⟩
-- 10000001011101110000101: sum(discrete-reals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness858 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises858 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  Core.mk_realises 5303937 (dec_true fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_false fact1149) (dec_true fact1150) (dec_true fact1151) (dec_true fact1152) (dec_false fact1153) (dec_true fact1154) (dec_true fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_true fact1161) (dec_false fact1162) (dec_true fact1163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow858 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1164, realises858⟩
-- 00000000111101110000101: sum(nat-top-scott, sum(discrete-reals, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness859 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1175, fact1177, fact1178, fact1179, fact1180, fact1182, fact1184, fact1185, fact1186, fact1187, fact1188, fact1190, fact1191, fact1192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises859 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  Core.mk_realises 5304064 (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true fact1173) (dec_true fact1175) (dec_true fact1177) (dec_true fact1178) (dec_false fact1179) (dec_true fact1180) (dec_true fact1182) (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact1190) (dec_false fact1191) (dec_true fact1192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow859 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304064 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1193, realises859⟩
-- 00001110111101110000101: sum(nat-top-scott, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness860 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises860 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  Core.mk_realises 5304176 (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198) (dec_true fact1199) (dec_true fact1200) (dec_false fact1201) (dec_true fact1202) (dec_true fact1203) (dec_true fact1204) (dec_true fact1205) (dec_false fact1206) (dec_true fact1207) (dec_true fact1208) (dec_true fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_false fact1215) (dec_true fact1216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow860 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1217, realises860⟩
-- 10000001111101110000101: sum(discrete-reals, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness861 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1218, Shared00.fact982, Shared00.fact969, Shared00.fact984, Shared00.fact964, Shared00.fact985, Shared00.fact979, fact1219, Shared00.fact974, fact1174, fact1176, Shared00.fact961, Shared00.fact957, Shared00.fact970, fact1181, fact1183, Shared00.fact971, Shared00.fact988, Shared00.fact965, Shared00.fact962, fact1189, Shared00.fact975, Shared00.fact956⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises861 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  Core.mk_realises 5304193 (dec_true fact1218) (dec_false Shared00.fact982) (dec_false Shared00.fact969) (dec_false Shared00.fact984) (dec_false Shared00.fact964) (dec_false Shared00.fact985) (dec_false Shared00.fact979) (dec_true fact1219) (dec_true Shared00.fact974) (dec_true fact1174) (dec_true fact1176) (dec_true Shared00.fact961) (dec_false Shared00.fact957) (dec_true Shared00.fact970) (dec_true fact1181) (dec_true fact1183) (dec_false Shared00.fact971) (dec_false Shared00.fact988) (dec_false Shared00.fact965) (dec_false Shared00.fact962) (dec_true fact1189) (dec_false Shared00.fact975) (dec_true Shared00.fact956)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow861 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304193 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared00.fact980, realises861⟩
-- 10001111111111110000101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness876 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared01.fact267, Shared01.fact269, Shared01.fact249, Shared01.fact271, Shared01.fact237, Shared01.fact275, Shared01.fact261, Shared01.fact208, Shared01.fact254, Shared01.fact211, Shared01.fact221, Shared01.fact234, Shared01.fact225, Shared01.fact250, Shared01.fact229, Shared01.fact222, Shared01.fact238, Shared01.fact282, Shared01.fact239, Shared01.fact236, Shared01.fact244, Shared01.fact256, Shared01.fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises876 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  Core.mk_realises 5308401 (dec_true Shared01.fact267) (dec_false Shared01.fact269) (dec_false Shared01.fact249) (dec_false Shared01.fact271) (dec_true Shared01.fact237) (dec_true Shared01.fact275) (dec_true Shared01.fact261) (dec_true Shared01.fact208) (dec_true Shared01.fact254) (dec_true Shared01.fact211) (dec_true Shared01.fact221) (dec_true Shared01.fact234) (dec_true Shared01.fact225) (dec_true Shared01.fact250) (dec_true Shared01.fact229) (dec_true Shared01.fact222) (dec_false Shared01.fact238) (dec_false Shared01.fact282) (dec_false Shared01.fact239) (dec_false Shared01.fact236) (dec_true Shared01.fact244) (dec_false Shared01.fact256) (dec_true Shared01.fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow876 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, Shared01.fact268, realises876⟩
-- 11111111111101110100101: discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness886 : (TopologyByExample.TDSpace (WithDiscreteTopology ℝ)) ∧ (T1Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (WithDiscreteTopology ℝ)) ∧ (T2Space (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (WithDiscreteTopology ℝ)) ∧ (AlexandrovDiscrete (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.BSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ)) ∧ (¬(CompactSpace (WithDiscreteTopology ℝ))) ∧ (LocallyCompactSpace (WithDiscreteTopology ℝ)) ∧ (PrespectralSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (WithDiscreteTopology ℝ)) ∧ (¬(Finite (WithDiscreteTopology ℝ))) ∧ (¬(Countable (WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (WithDiscreteTopology ℝ))) ∧ (BaireSpace (WithDiscreteTopology ℝ)) := ⟨Shared02.fact218, Shared03.fact1044, Shared03.fact1000, Shared03.fact999, Shared03.fact1045, Shared03.fact1001, Shared02.fact216, Shared03.fact1015, Shared02.fact214, Shared03.fact1016, Shared03.fact1042, Shared03.fact1022, Shared03.fact1008, Shared03.fact998, Shared03.fact1017, Shared02.fact200, Shared03.fact1038, Shared03.fact1014, Shared03.fact1007, Shared03.fact1025, Shared03.fact1031, Shared03.fact1050, Shared02.fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises886 : Core.studyRow (WithDiscreteTopology ℝ) = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  Core.mk_realises 5435391 (dec_true Shared02.fact218) (dec_true Shared03.fact1044) (dec_true Shared03.fact1000) (dec_true Shared03.fact999) (dec_true Shared03.fact1045) (dec_true Shared03.fact1001) (dec_true Shared02.fact216) (dec_true Shared03.fact1015) (dec_true Shared02.fact214) (dec_true Shared03.fact1016) (dec_true Shared03.fact1042) (dec_true Shared03.fact1022) (dec_false Shared03.fact1008) (dec_true Shared03.fact998) (dec_true Shared03.fact1017) (dec_true Shared02.fact200) (dec_false Shared03.fact1038) (dec_true Shared03.fact1014) (dec_false Shared03.fact1007) (dec_false Shared03.fact1025) (dec_true Shared03.fact1031) (dec_false Shared03.fact1050) (dec_true Shared02.fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow886 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5435391 : Nat).testBit i.val) :=
  ⟨(WithDiscreteTopology ℝ), inferInstance, Shared03.fact1054, realises886⟩
-- 11111110000111110100101: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness887 : (TopologyByExample.TDSpace TopologyByExample.DoubleArrow) ∧ (T1Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleArrow) ∧ (T2Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.SoberSpace TopologyByExample.DoubleArrow) ∧ (¬(AlexandrovDiscrete TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace TopologyByExample.DoubleArrow) ∧ (LocallyCompactSpace TopologyByExample.DoubleArrow) ∧ (PrespectralSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (¬(SecondCountableTopology TopologyByExample.DoubleArrow)) ∧ (BaireSpace TopologyByExample.DoubleArrow) := ⟨fact397, fact396, fact557, fact395, fact402, fact1095, fact432, fact410, fact412, fact415, fact414, fact423, fact419, fact422, fact429, fact558, fact435, fact428, fact438, fact434, fact433, fact407, fact1114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises887 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  Core.mk_realises 5437567 (dec_true fact397) (dec_true fact396) (dec_true fact557) (dec_true fact395) (dec_true fact402) (dec_true fact1095) (dec_true fact432) (dec_false fact410) (dec_false fact412) (dec_false fact415) (dec_false fact414) (dec_true fact423) (dec_true fact419) (dec_true fact422) (dec_true fact429) (dec_true fact558) (dec_false fact435) (dec_true fact428) (dec_false fact438) (dec_false fact434) (dec_true fact433) (dec_false fact407) (dec_true fact1114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow887 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, fact444, realises887⟩
-- 11001110000101100000111: product(discrete-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness933 : (TopologyByExample.TDSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact568, fact570, fact1220, fact1221, fact574, fact1223, fact1222, fact1224, fact1225, fact1226, fact1227, fact582, fact586, fact588, fact590, fact592, fact594, fact1228, fact1229, fact598, fact600, fact602, fact1230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises933 : Core.studyRow ((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  Core.mk_realises 7366771 (dec_true fact568) (dec_true fact570) (dec_false fact1220) (dec_false fact1221) (dec_true fact574) (dec_true fact1223) (dec_true fact1222) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact582) (dec_false fact586) (dec_true fact588) (dec_true fact590) (dec_false fact592) (dec_false fact594) (dec_false fact1228) (dec_false fact1229) (dec_false fact598) (dec_true fact600) (dec_true fact602) (dec_true fact1230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow933 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366771 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact605, realises933⟩
-- 10001000000101100001111: closed-extension(sum(cofinite-naturals, sum(discrete-naturals, two-limit-sequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1031 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) := ⟨fact1231, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1031 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  Core.mk_realises 7890961 (dec_true fact1231) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_true fact1243) (dec_false fact1244) (dec_true fact1245) (dec_true fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251) (dec_true fact1252) (dec_true fact1253) (dec_true fact1254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1031 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))), inferInstance, fact1255, realises1031⟩
-- 11001110000101100001111: sum(discrete-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1034 : (TopologyByExample.TDSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact607, fact609, fact1256, fact1257, fact613, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact621, fact623, fact625, fact627, fact629, fact631, fact1265, fact1266, fact635, fact637, fact639, fact1267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1034 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  Core.mk_realises 7891059 (dec_true fact607) (dec_true fact609) (dec_false fact1256) (dec_false fact1257) (dec_true fact613) (dec_true fact1259) (dec_true fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact621) (dec_false fact623) (dec_true fact625) (dec_true fact627) (dec_false fact629) (dec_false fact631) (dec_false fact1265) (dec_false fact1266) (dec_true fact635) (dec_true fact637) (dec_true fact639) (dec_true fact1267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1034 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891059 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact642, realises1034⟩
-- 10001110000101110001111: sum(khalimsky-line, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1076 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ)))) := ⟨fact1268, fact1269, fact1270, fact1271, fact1272, fact1274, fact1276, fact1279, fact1281, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1076 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))) = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  Core.mk_realises 7923825 (dec_true fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272) (dec_true fact1274) (dec_true fact1276) (dec_false fact1279) (dec_false fact1281) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_false fact1287) (dec_true fact1288) (dec_true fact1289) (dec_true fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_true fact1295) (dec_true fact1296) (dec_true fact1298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1076 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923825 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (OnePoint (ℕ))), inferInstance, fact1299, realises1076⟩
-- 10001110000111110001111: open-extension(one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1090 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint (ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint (ℕ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint (ℕ)))) := ⟨fact1300, fact1310, fact1318, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1319, fact1333, fact1311, fact1334, fact1335, fact1317, fact1308, fact1320, fact1336, fact1337, fact1338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1090 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint (ℕ))) = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  Core.mk_realises 7927921 (dec_true fact1300) (dec_false fact1310) (dec_false fact1318) (dec_false fact1324) (dec_true fact1325) (dec_true fact1326) (dec_true fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_true fact1319) (dec_true fact1333) (dec_true fact1311) (dec_true fact1334) (dec_false fact1335) (dec_false fact1317) (dec_false fact1308) (dec_true fact1320) (dec_true fact1336) (dec_true fact1337) (dec_true fact1338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1090 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927921 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint (ℕ))), inferInstance, fact1339, realises1090⟩
-- 00000000000111111001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1099 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1340, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1099 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  Core.mk_realises 7993344 (dec_false fact1340) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_true fact1353) (dec_true fact1354) (dec_true fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_true fact1362) (dec_true fact1363) (dec_true fact1364)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1099 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1365, realises1099⟩
-- 10000000000111111001111: closed-extension(product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1100 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1366, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1100 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  Core.mk_realises 7993345 (dec_true fact1366) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_true fact1379) (dec_true fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388) (dec_true fact1389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1390, realises1100⟩
-- 00001000000111111001111: closed-extension(product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1101 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1391, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1101 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  Core.mk_realises 7993360 (dec_false fact1391) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_true fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_true fact1403) (dec_true fact1404) (dec_true fact1405) (dec_true fact1406) (dec_true fact1407) (dec_true fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_true fact1412) (dec_true fact1413) (dec_true fact1414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1415, realises1101⟩
-- 11111110000101110101111: sum(discrete-naturals, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1112 : (TopologyByExample.TDSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T1Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.KCSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (T2Space ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.SoberSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (PrespectralSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (¬(Finite ((ℕ) ⊕ (OnePoint (ℕ))))) ∧ (Countable ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (FirstCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (SecondCountableTopology ((ℕ) ⊕ (OnePoint (ℕ)))) ∧ (BaireSpace ((ℕ) ⊕ (OnePoint (ℕ)))) := ⟨fact1416, fact1417, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1112 : Core.studyRow ((ℕ) ⊕ (OnePoint (ℕ))) = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  Core.mk_realises 8054911 (dec_true fact1416) (dec_true fact1417) (dec_true fact1419) (dec_true fact1420) (dec_true fact1421) (dec_true fact1422) (dec_true fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428) (dec_false fact1429) (dec_true fact1430) (dec_true fact1431) (dec_true fact1432) (dec_false fact1433) (dec_true fact1434) (dec_false fact1435) (dec_true fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8054911 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (OnePoint (ℕ))), inferInstance, fact1440, realises1112⟩
-- 11111111111101110101111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1113 : (TopologyByExample.TDSpace ℕ) ∧ (T1Space ℕ) ∧ (TopologyByExample.KCSpace ℕ) ∧ (T2Space ℕ) ∧ (TopologyByExample.DSpace ℕ) ∧ (TopologyByExample.WellFilteredSpace ℕ) ∧ (TopologyByExample.SoberSpace ℕ) ∧ (AlexandrovDiscrete ℕ) ∧ (TopologyByExample.ScottTopologySpace ℕ) ∧ (TopologyByExample.BSpace ℕ) ∧ (TopologyByExample.CSpace ℕ) ∧ (TopologyByExample.CoreCompactSpace ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (PrespectralSpace ℕ) ∧ (TopologyByExample.CoherentSpace ℕ) ∧ (¬(TopologicalSpace.NoetherianSpace ℕ)) ∧ (ZeroDimensionalSpace ℕ) ∧ (¬(Finite ℕ)) ∧ (Countable ℕ) ∧ (FirstCountableTopology ℕ) ∧ (SecondCountableTopology ℕ) ∧ (BaireSpace ℕ) := ⟨Shared01.fact203, Shared02.fact1093, Shared01.fact184, Shared02.fact1058, Shared02.fact1094, fact1258, Shared01.fact201, Shared01.fact179, fact1443, fact1441, fact1442, Shared02.fact1085, Shared02.fact1067, Shared02.fact1075, Shared02.fact1076, Shared01.fact185, Shared01.fact199, Shared02.fact1072, Shared02.fact1066, Shared01.fact192, Shared02.fact1103, Shared02.fact1102, Shared01.fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1113 : Core.studyRow (ℕ) = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  Core.mk_realises 8056831 (dec_true Shared01.fact203) (dec_true Shared02.fact1093) (dec_true Shared01.fact184) (dec_true Shared02.fact1058) (dec_true Shared02.fact1094) (dec_true fact1258) (dec_true Shared01.fact201) (dec_true Shared01.fact179) (dec_true fact1443) (dec_true fact1441) (dec_true fact1442) (dec_true Shared02.fact1085) (dec_false Shared02.fact1067) (dec_true Shared02.fact1075) (dec_true Shared02.fact1076) (dec_true Shared01.fact185) (dec_false Shared01.fact199) (dec_true Shared02.fact1072) (dec_false Shared02.fact1066) (dec_true Shared01.fact192) (dec_true Shared02.fact1103) (dec_true Shared02.fact1102) (dec_true Shared01.fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8056831 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared02.fact1126, realises1113⟩
-- 11111110000111110101111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1114 : (TopologyByExample.TDSpace (OnePoint (ℕ))) ∧ (T1Space (OnePoint (ℕ))) ∧ (TopologyByExample.KCSpace (OnePoint (ℕ))) ∧ (T2Space (OnePoint (ℕ))) ∧ (TopologyByExample.DSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (ℕ))) ∧ (TopologyByExample.SoberSpace (OnePoint (ℕ))) ∧ (¬(AlexandrovDiscrete (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint (ℕ))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (PrespectralSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CoherentSpace (OnePoint (ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (SecondCountableTopology (OnePoint (ℕ))) ∧ (BaireSpace (OnePoint (ℕ))) := ⟨fact172, fact171, fact1418, fact1312, fact177, fact1273, fact1275, fact1278, fact1280, fact1283, fact1282, fact189, fact186, fact188, fact194, fact196, fact198, fact193, fact1307, fact202, fact690, fact693, fact1297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1114 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  Core.mk_realises 8059007 (dec_true fact172) (dec_true fact171) (dec_true fact1418) (dec_true fact1312) (dec_true fact177) (dec_true fact1273) (dec_true fact1275) (dec_false fact1278) (dec_false fact1280) (dec_false fact1283) (dec_false fact1282) (dec_true fact189) (dec_true fact186) (dec_true fact188) (dec_true fact194) (dec_true fact196) (dec_false fact198) (dec_true fact193) (dec_false fact1307) (dec_true fact202) (dec_true fact690) (dec_true fact693) (dec_true fact1297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8059007 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, fact207, realises1114⟩
-- 00001110100000010000100: sum(discrete-ordinal-limit-successors, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1140 : (¬(TopologyByExample.TDSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1444, fact1445, fact1446, fact1447, fact1453, fact1456, fact1458, fact1459, fact1466, fact1467, fact1468, fact1469, fact1472, fact1473, fact1474, fact1476, fact1478, fact1479, fact1480, fact1482, fact1484, fact1487, fact1488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1140 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (1081712 : Nat).testBit i.val) :=
  Core.mk_realises 1081712 (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1453) (dec_true fact1456) (dec_true fact1458) (dec_false fact1459) (dec_true fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_true fact1476) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1482) (dec_true fact1484) (dec_false fact1487) (dec_false fact1488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1490, realises1140⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
