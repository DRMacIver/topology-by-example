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
import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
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
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PrimeIdealTopology
public import TopologyByExample.Spaces.Pseudocircle
import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SimpleProducts
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CardinalitySpaceCoverage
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
import TopologyByExample.Theorems.SpecializationPairs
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
private noncomputable abbrev sp0 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp1 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp3 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp4 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp5 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp6 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp7 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp12 := TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))
private noncomputable abbrev sp15 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp17 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp18 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp19 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp21 := (ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp26 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp29 := (ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp30 := ((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp33 := (TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp34 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp35 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp36 := (Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))
private noncomputable abbrev sp38 := (ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp40 := (ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp42 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp43 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp44 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp45 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))
private noncomputable abbrev sp48 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp49 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp50 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp52 := (PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := (ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp55 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp56 := (TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp57 := (ℚ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp58 := (ℚ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp59 := (TopologyByExample.PosetTwoZeros) × (ℚ)
private noncomputable abbrev sp60 := (ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp61 := (TopologyByExample.Pseudocircle) × (ℚ)
private noncomputable abbrev sp62 := TopologyByExample.ClosedExtension (ℚ)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension ℚ
private noncomputable abbrev sp64 := (ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp65 := ℚ × WithDiscreteTopology ℝ
private theorem fact0 : TopologyByExample.TDSpace (sp63) :=
  propLogic29 _ _ Shared03.fact897 («conditional_rule.open-extension-t-d» (X := (ℚ)))
private theorem fact1 : TopologyByExample.TDSpace (sp36) :=
  propLogic59 _ _ _ Shared03.fact549 fact0 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact2 : ¬(T1Space (sp36)) :=
  propLogic44 _ _ _ Shared03.fact552 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact3 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic44 _ _ _ Shared03.fact539 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact4 : ¬(T2Space (sp36)) :=
  propLogic44 _ _ _ Shared03.fact554 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact5 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic44 _ _ _ Shared03.fact530 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact6 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic44 _ _ _ Shared03.fact538 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact7 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic44 _ _ _ Shared03.fact547 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact8 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic30 _ _ Shared01.fact816 («conditional_rule.open-extension-alexandrov» (X := (ℚ)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic39 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic44 _ _ _ Shared03.fact532 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic30 _ _ Shared01.fact818 («conditional_rule.open-extension-b-space» (X := (ℚ)))
private theorem fact12 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic39 _ _ _ fact11 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact13 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic30 _ _ Shared01.fact817 («conditional_rule.open-extension-c-space» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic39 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact15 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic30 _ _ Shared01.fact837 («conditional_rule.open-extension-core-compact» (X := (ℚ)))
private theorem fact16 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic39 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact17 : CompactSpace (sp63) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact18 : CompactSpace (sp36) :=
  propLogic59 _ _ _ Shared03.fact517 fact17 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact19 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic30 _ _ Shared03.fact882 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
private theorem fact20 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic39 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact21 : ¬(PrespectralSpace (sp63)) :=
  propLogic30 _ _ Shared01.fact829 («conditional_rule.open-extension-compact-open-basis» (X := (ℚ)))
private theorem fact22 : ¬(PrespectralSpace (sp36)) :=
  propLogic39 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact23 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic29 _ _ Shared01.fact827 («conditional_rule.open-extension-coherent» (X := (ℚ)))
private theorem fact24 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic59 _ _ _ Shared02.fact61 fact23 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact25 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic30 _ _ Shared01.fact842 («conditional_rule.open-extension-noetherian» (X := (ℚ)))
private theorem fact26 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic39 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact27 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic44 _ _ _ Shared03.fact562 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact28 : ¬(Finite (sp36)) :=
  propLogic44 _ _ _ Shared03.fact533 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact29 : ¬(Countable (sp36)) :=
  propLogic44 _ _ _ Shared03.fact528 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact30 : FirstCountableTopology (sp63) :=
  propLogic29 _ _ Shared02.fact738 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
private theorem fact31 : FirstCountableTopology (sp36) :=
  propLogic59 _ _ _ Shared03.fact535 fact30 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact32 : ¬(SecondCountableTopology (sp36)) :=
  propLogic44 _ _ _ Shared03.fact545 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact33 : ¬(BaireSpace (sp63)) :=
  propLogic30 _ _ Shared03.fact883 («conditional_rule.open-extension-baire» (X := (ℚ)))
private theorem fact34 : ¬(BaireSpace (sp36)) :=
  propLogic39 _ _ _ fact33 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact35 : T0Space (sp63) :=
  propLogic29 _ _ Shared03.fact899 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact36 : T0Space (sp36) :=
  propLogic59 _ _ _ Shared03.fact537 fact35 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact37 : TopologyByExample.TDSpace (sp65) :=
  propLogic47 _ _ _ Shared03.fact897 Shared03.fact88 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact38 : T1Space (sp65) :=
  propLogic47 _ _ _ Shared03.fact889 Shared03.fact79 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact39 : T2Space (sp65) :=
  propLogic47 _ _ _ Shared03.fact880 Shared03.fact68 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact40 : TopologyByExample.KCSpace (sp65) :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp65)))
private theorem fact41 : TopologyByExample.DSpace (sp65) :=
  propLogic47 _ _ _ Shared03.fact890 Shared03.fact80 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact42 : TopologyByExample.SoberSpace (sp65) :=
  propLogic47 _ _ _ Shared03.fact895 Shared03.fact86 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact43 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition44 : Nonempty ℚ := by
  have h90 : Nonempty ℚ := inferInstance
  exact h90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nonempty (WithDiscreteTopology ℝ) := by
  have h93 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h93
  have h94 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h93
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h94
  have h92 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h93
    let h_infinite := h94
    exact (inferInstance))
  exact h92
private theorem fact46 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h91 : Nonempty ℚ := condition44
  have _h95 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic93 _ _ _ Shared01.fact816 («conditional_rule.product-alexandrov» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact47 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h98 : Nonempty ℚ := condition44
  have _h99 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic127 _ _ _ _ _ Shared01.fact844 («conditional_rule.product-scott-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact48 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h102 : Nonempty ℚ := condition44
  have _h103 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic93 _ _ _ Shared01.fact818 («conditional_rule.product-b-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact49 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h106 : Nonempty ℚ := condition44
  have _h107 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic93 _ _ _ Shared01.fact817 («conditional_rule.product-c-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact50 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h110 : Nonempty ℚ := condition44
  have _h111 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic93 _ _ _ Shared01.fact837 («conditional_rule.product-core-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact51 : ¬(CompactSpace (sp65)) :=
  have _h114 : Nonempty ℚ := condition44
  have _h115 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic128 _ _ _ Shared03.fact72 («conditional_rule.product-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact52 : ¬(LocallyCompactSpace (sp65)) :=
  have _h118 : Nonempty ℚ := condition44
  have _h119 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic129 _ _ _ Shared03.fact882 («conditional_rule.product-locally-compact-factors» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact53 : ¬(PrespectralSpace (sp65)) :=
  have _h122 : Nonempty ℚ := condition44
  have _h123 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic93 _ _ _ Shared01.fact829 («conditional_rule.product-compact-open-basis» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact54 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp65)))
private theorem fact55 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h128 : Nonempty ℚ := condition44
  have _h129 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic128 _ _ _ Shared03.fact82 («conditional_rule.product-noetherian» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact56 : ZeroDimensionalSpace (sp65) :=
  propLogic47 _ _ _ Shared01.fact848 Shared03.fact61 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact57 : ¬(Finite (sp65)) :=
  have _h134 : Nonempty ℚ := condition44
  have _h135 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic128 _ _ _ Shared03.fact71 («conditional_rule.product-finite» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact58 : ¬(Countable (sp65)) :=
  have _h138 : Nonempty ℚ := condition44
  have _h139 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic128 _ _ _ Shared03.fact78 («conditional_rule.product-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact59 : FirstCountableTopology (sp65) :=
  propLogic47 _ _ _ Shared02.fact738 Shared03.fact81 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact60 : ¬(SecondCountableTopology (sp65)) :=
  have _h144 : Nonempty ℚ := condition44
  propLogic82 _ _ Shared03.fact85 («conditional_rule.product-second-countable-second-factor» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact61 : ¬(BaireSpace (sp65)) :=
  have _h147 : Nonempty ℚ := condition44
  have _h148 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic130 _ _ _ _ _ _ _ Shared03.fact883 («conditional_rule.product-baire-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact62 : T0Space (sp65) :=
  propLogic47 _ _ _ Shared03.fact899 Shared03.fact87 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact63 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic60 _ _ _ Shared02.fact641 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp42)))
private theorem fact64 : ¬(T1Space (sp38)) :=
  propLogic60 _ _ _ Shared02.fact644 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp42)))
private theorem fact65 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic60 _ _ _ Shared02.fact634 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact66 : ¬(T2Space (sp38)) :=
  propLogic60 _ _ _ Shared02.fact645 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp42)))
private theorem fact67 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic60 _ _ _ Shared02.fact630 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact68 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic60 _ _ _ Shared02.fact646 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp42)))
private theorem fact69 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic60 _ _ _ Shared02.fact639 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition70 : Nonempty TopologyByExample.RealScottSpace := by
  have h168 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition71 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h170 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h170
private theorem fact72 : ¬(AlexandrovDiscrete (sp42)) :=
  have _h169 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h171 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic51 _ _ _ Shared03.fact395 («conditional_rule.product-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact73 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic60 _ _ _ fact72 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp42)))
private theorem fact74 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  have _h176 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h177 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic88 _ _ _ _ _ Shared03.fact435 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact75 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic60 _ _ _ fact74 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp42)))
private theorem fact76 : ¬(TopologyByExample.BSpace (sp42)) :=
  have _h182 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h183 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic51 _ _ _ Shared03.fact400 («conditional_rule.product-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact77 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic60 _ _ _ fact76 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact78 : ¬(TopologyByExample.CSpace (sp42)) :=
  have _h188 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h189 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic51 _ _ _ Shared03.fact399 («conditional_rule.product-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact79 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic60 _ _ _ fact78 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact80 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic61 _ _ _ Shared01.fact837 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact81 : ¬(CompactSpace (sp42)) :=
  have _h196 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h197 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic56 _ _ _ Shared01.fact858 («conditional_rule.product-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact82 : ¬(CompactSpace (sp38)) :=
  propLogic60 _ _ _ fact81 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact83 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact882 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact84 : ¬(PrespectralSpace (sp42)) :=
  have _h204 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h205 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic56 _ _ _ Shared02.fact992 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact85 : ¬(PrespectralSpace (sp38)) :=
  propLogic60 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp42)))
private theorem fact86 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic60 _ _ _ Shared02.fact624 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp42)))
private theorem fact87 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h212 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h213 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic51 _ _ _ Shared03.fact433 («conditional_rule.product-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact88 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic60 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp42)))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h218 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h219 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic51 _ _ _ Shared03.fact393 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact90 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic60 _ _ _ fact89 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp42)))
private theorem fact91 : ¬(Finite (sp42)) :=
  have _h224 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h225 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic51 _ _ _ Shared03.fact424 («conditional_rule.product-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact92 : ¬(Finite (sp38)) :=
  propLogic60 _ _ _ fact91 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp42)))
private theorem fact93 : ¬(Countable (sp42)) :=
  have _h230 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h231 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic51 _ _ _ Shared03.fact420 («conditional_rule.product-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact94 : ¬(Countable (sp38)) :=
  propLogic60 _ _ _ fact93 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact95 : FirstCountableTopology (sp38) :=
  propLogic62 _ _ _ Shared02.fact738 Shared02.fact633 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact96 : SecondCountableTopology (sp42) :=
  propLogic52 _ _ _ Shared02.fact631 Shared03.fact426 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact97 : SecondCountableTopology (sp38) :=
  propLogic62 _ _ _ Shared02.fact739 fact96 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact98 : ¬(BaireSpace (sp38)) :=
  propLogic60 _ _ _ Shared02.fact623 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp42)))
private theorem fact99 : T0Space (sp38) :=
  propLogic62 _ _ _ Shared03.fact899 Shared02.fact642 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp42)))
private theorem fact100 : TopologyByExample.TDSpace (sp29) :=
  propLogic58 _ _ _ Shared03.fact897 Shared00.fact355 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact101 : ¬(T1Space (sp29)) :=
  propLogic51 _ _ _ Shared00.fact359 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact102 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic51 _ _ _ Shared00.fact342 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact103 : ¬(T2Space (sp29)) :=
  propLogic51 _ _ _ Shared00.fact360 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact104 : TopologyByExample.DSpace (sp29) :=
  propLogic58 _ _ _ Shared03.fact890 Shared00.fact333 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact105 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic51 _ _ _ Shared00.fact362 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact106 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic51 _ _ _ Shared00.fact352 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact107 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic51 _ _ _ Shared00.fact316 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact108 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic51 _ _ _ Shared00.fact348 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact109 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic51 _ _ _ Shared00.fact320 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact110 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic51 _ _ _ Shared00.fact324 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact111 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic56 _ _ _ Shared01.fact837 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact112 : ¬(CompactSpace (sp29)) :=
  propLogic56 _ _ _ Shared01.fact828 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact113 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic56 _ _ _ Shared03.fact882 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact114 : ¬(PrespectralSpace (sp29)) :=
  propLogic56 _ _ _ Shared01.fact829 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact115 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic51 _ _ _ Shared00.fact327 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact116 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic51 _ _ _ Shared00.fact345 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact117 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic51 _ _ _ Shared00.fact363 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact118 : ¬(Finite (sp29)) :=
  propLogic51 _ _ _ Shared00.fact336 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact119 : ¬(Countable (sp29)) :=
  propLogic51 _ _ _ Shared00.fact330 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact120 : FirstCountableTopology (sp29) :=
  propLogic58 _ _ _ Shared02.fact738 Shared00.fact340 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact121 : SecondCountableTopology (sp29) :=
  propLogic58 _ _ _ Shared02.fact739 Shared00.fact350 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact122 : ¬(BaireSpace (sp29)) :=
  propLogic51 _ _ _ Shared00.fact322 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact123 : T0Space (sp29) :=
  propLogic58 _ _ _ Shared03.fact899 Shared00.fact358 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact124 : TopologyByExample.TDSpace (sp48) :=
  propLogic62 _ _ _ Shared03.fact897 Shared00.fact354 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact125 : T1Space (sp48) :=
  propLogic62 _ _ _ Shared03.fact889 Shared00.fact445 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact126 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic60 _ _ _ Shared00.fact443 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact127 : ¬(T2Space (sp48)) :=
  propLogic60 _ _ _ Shared00.fact447 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact128 : TopologyByExample.DSpace (sp48) :=
  propLogic62 _ _ _ Shared03.fact890 Shared00.fact332 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact129 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic60 _ _ _ Shared00.fact361 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact130 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic60 _ _ _ Shared00.fact351 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact131 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic60 _ _ _ Shared00.fact315 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact132 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic60 _ _ _ Shared00.fact347 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact133 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic60 _ _ _ Shared00.fact319 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact134 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic60 _ _ _ Shared00.fact323 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact135 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic61 _ _ _ Shared01.fact837 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact136 : ¬(CompactSpace (sp48)) :=
  propLogic61 _ _ _ Shared01.fact828 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact137 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic61 _ _ _ Shared03.fact882 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact138 : ¬(PrespectralSpace (sp48)) :=
  propLogic61 _ _ _ Shared01.fact829 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact139 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic60 _ _ _ Shared00.fact326 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact140 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic60 _ _ _ Shared00.fact344 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic60 _ _ _ Shared00.fact448 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact142 : ¬(Finite (sp48)) :=
  propLogic60 _ _ _ Shared00.fact335 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact143 : ¬(Countable (sp48)) :=
  propLogic60 _ _ _ Shared00.fact329 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact144 : FirstCountableTopology (sp48) :=
  propLogic62 _ _ _ Shared02.fact738 Shared00.fact339 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact145 : SecondCountableTopology (sp48) :=
  propLogic62 _ _ _ Shared02.fact739 Shared00.fact349 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact146 : ¬(BaireSpace (sp48)) :=
  propLogic60 _ _ _ Shared00.fact321 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact147 : T0Space (sp48) :=
  propLogic62 _ _ _ Shared03.fact899 Shared00.fact357 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact148 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic35 _ _ fact63 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition149 : Nonempty (sp38) := by
  have h344 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h344
  have h343 : Nonempty (sp38) := inferInstance
  exact h343
private theorem fact150 : ¬(T1Space (sp20)) :=
  have _h345 : Nonempty (sp38) := condition149
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact151 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h348 : Nonempty (sp38) := condition149
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact152 : ¬(T2Space (sp20)) :=
  have _h351 : Nonempty (sp38) := condition149
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact153 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic35 _ _ fact67 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact154 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic35 _ _ fact68 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact155 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic35 _ _ fact69 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact156 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic35 _ _ fact73 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact157 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic35 _ _ fact75 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact158 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic35 _ _ fact77 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact159 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic35 _ _ fact79 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact160 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic35 _ _ fact80 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact161 : CompactSpace (sp20) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact162 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic35 _ _ fact83 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact163 : ¬(PrespectralSpace (sp20)) :=
  propLogic35 _ _ fact85 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact164 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic35 _ _ fact86 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact165 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic35 _ _ fact88 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact166 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h380 : Nonempty (sp38) := condition149
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact167 : ¬(Finite (sp20)) :=
  propLogic35 _ _ fact92 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact168 : ¬(Countable (sp20)) :=
  propLogic35 _ _ fact94 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact169 : FirstCountableTopology (sp20) :=
  propLogic37 _ _ fact95 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact170 : SecondCountableTopology (sp20) :=
  propLogic37 _ _ fact97 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact171 : ¬(BaireSpace (sp20)) :=
  propLogic35 _ _ fact98 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact172 : T0Space (sp20) :=
  propLogic37 _ _ fact99 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact173 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic35 _ _ Shared02.fact641 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition174 : Nonempty (sp42) := by
  have h398 : Nonempty TopologyByExample.RealScottSpace := condition70
  let : Nonempty TopologyByExample.RealScottSpace := h398
  have h399 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h399
  have h397 : Nonempty (sp42) := inferInstance
  exact h397
private theorem fact175 : ¬(T1Space (sp25)) :=
  have _h400 : Nonempty (sp42) := condition174
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact176 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h403 : Nonempty (sp42) := condition174
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact177 : ¬(T2Space (sp25)) :=
  have _h406 : Nonempty (sp42) := condition174
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact178 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic35 _ _ Shared02.fact630 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact179 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic35 _ _ Shared02.fact646 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact180 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic35 _ _ Shared02.fact639 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact181 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic35 _ _ fact72 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact182 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic35 _ _ fact74 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact183 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic35 _ _ fact76 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact184 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic35 _ _ fact78 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact185 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic37 _ _ Shared02.fact628 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact186 : CompactSpace (sp25) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact187 : LocallyCompactSpace (sp25) :=
  propLogic37 _ _ Shared02.fact635 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact188 : ¬(PrespectralSpace (sp25)) :=
  propLogic35 _ _ fact84 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact189 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic35 _ _ Shared02.fact624 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact190 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic35 _ _ fact87 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact191 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h435 : Nonempty (sp42) := condition174
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact192 : ¬(Finite (sp25)) :=
  propLogic35 _ _ fact91 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact193 : ¬(Countable (sp25)) :=
  propLogic35 _ _ fact93 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact194 : FirstCountableTopology (sp25) :=
  propLogic37 _ _ Shared02.fact633 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact195 : SecondCountableTopology (sp25) :=
  propLogic37 _ _ fact96 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact196 : ¬(BaireSpace (sp25)) :=
  propLogic35 _ _ Shared02.fact623 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact197 : T0Space (sp25) :=
  propLogic37 _ _ Shared02.fact642 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact198 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic35 _ _ Shared02.fact1010 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition199 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) := by
  have h453 : Nonempty TopologyByExample.RealScottSpace := condition70
  let : Nonempty TopologyByExample.RealScottSpace := h453
  have h452 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) := inferInstance
  exact h452
private theorem fact200 : ¬(T1Space (sp31)) :=
  have _h454 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) := condition199
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact201 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h457 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) := condition199
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact202 : ¬(T2Space (sp31)) :=
  have _h460 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) := condition199
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact203 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic35 _ _ Shared02.fact1001 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact204 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic35 _ _ Shared02.fact1012 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact205 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic35 _ _ Shared02.fact1009 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact206 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic35 _ _ Shared02.fact991 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact207 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic37 _ _ Shared02.fact1007 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact208 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic35 _ _ Shared02.fact994 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact209 : TopologyByExample.CSpace (sp31) :=
  propLogic37 _ _ Shared02.fact996 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact210 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic37 _ _ Shared02.fact999 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact211 : CompactSpace (sp31) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact212 : LocallyCompactSpace (sp31) :=
  propLogic37 _ _ Shared02.fact1004 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact213 : ¬(PrespectralSpace (sp31)) :=
  propLogic35 _ _ Shared02.fact998 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact214 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic35 _ _ Shared02.fact997 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact215 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic35 _ _ Shared02.fact1005 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h489 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) := condition199
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact217 : ¬(Finite (sp31)) :=
  propLogic35 _ _ Shared02.fact1002 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact218 : ¬(Countable (sp31)) :=
  propLogic35 _ _ Shared02.fact1000 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact219 : FirstCountableTopology (sp31) :=
  propLogic37 _ _ Shared02.fact1003 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact220 : SecondCountableTopology (sp31) :=
  propLogic37 _ _ Shared02.fact1008 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact221 : ¬(BaireSpace (sp31)) :=
  propLogic35 _ _ Shared02.fact995 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact222 : T0Space (sp31) :=
  propLogic37 _ _ Shared02.fact1011 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact223 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic60 _ _ _ Shared03.fact779 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact224 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic39 _ _ _ fact223 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact225 : ¬(T1Space (sp1)) :=
  propLogic44 _ _ _ Shared03.fact1023 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact226 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic44 _ _ _ Shared03.fact1015 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact227 : ¬(T2Space (sp1)) :=
  propLogic44 _ _ _ Shared03.fact1024 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact228 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic44 _ _ _ Shared03.fact1012 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact229 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic44 _ _ _ Shared03.fact1025 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact230 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic44 _ _ _ Shared03.fact1021 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact231 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic60 _ _ _ Shared03.fact755 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact232 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic39 _ _ _ fact231 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact233 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic62 _ _ _ Shared03.fact1135 Shared03.fact775 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact234 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic59 _ _ _ Shared03.fact1019 fact233 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact235 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic61 _ _ _ Shared03.fact1115 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact236 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic39 _ _ _ fact235 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact237 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic61 _ _ _ Shared03.fact1114 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact238 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic39 _ _ _ fact237 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact239 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic62 _ _ _ Shared03.fact1128 Shared03.fact763 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact240 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic59 _ _ _ Shared03.fact1011 fact239 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact241 : ¬(CompactSpace (sp1)) :=
  propLogic44 _ _ _ Shared03.fact1009 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact242 : LocallyCompactSpace (sp19) :=
  propLogic62 _ _ _ Shared03.fact1127 Shared03.fact772 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact243 : LocallyCompactSpace (sp1) :=
  propLogic59 _ _ _ Shared03.fact1016 fact242 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact244 : PrespectralSpace (sp19) :=
  propLogic62 _ _ _ Shared03.fact1125 Shared03.fact762 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact245 : PrespectralSpace (sp1) :=
  propLogic59 _ _ _ Shared03.fact1010 fact244 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact246 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic60 _ _ _ Shared03.fact759 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact247 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic39 _ _ _ fact246 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact248 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic44 _ _ _ Shared03.fact1017 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact249 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic44 _ _ _ Shared03.fact1026 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact250 : ¬(Finite (sp1)) :=
  propLogic44 _ _ _ Shared03.fact1013 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact251 : ¬(Countable (sp19)) :=
  propLogic60 _ _ _ Shared03.fact764 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact252 : ¬(Countable (sp1)) :=
  propLogic39 _ _ _ fact251 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact253 : FirstCountableTopology (sp19) :=
  propLogic62 _ _ _ Shared03.fact1132 Shared03.fact769 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact254 : FirstCountableTopology (sp1) :=
  propLogic59 _ _ _ Shared03.fact1014 fact253 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact255 : SecondCountableTopology (sp19) :=
  propLogic62 _ _ _ Shared03.fact1131 Shared03.fact777 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact256 : SecondCountableTopology (sp1) :=
  propLogic59 _ _ _ Shared03.fact1020 fact255 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact257 : ¬(BaireSpace (sp1)) :=
  propLogic44 _ _ _ Shared03.fact1008 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact258 : T0Space (sp19) :=
  propLogic62 _ _ _ Shared03.fact1110 Shared03.fact780 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact259 : T0Space (sp1) :=
  propLogic59 _ _ _ Shared03.fact1022 fact258 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp19)))
private theorem fact260 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic51 _ _ _ fact223 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact261 : ¬(T1Space (sp7)) :=
  propLogic56 _ _ _ Shared03.fact449 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact262 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact263 : ¬(T2Space (sp7)) :=
  propLogic56 _ _ _ Shared03.fact828 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact264 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact422 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact265 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact441 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact266 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact442 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact267 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic51 _ _ _ fact231 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact268 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact1018 fact233 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact269 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic51 _ _ _ fact235 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact270 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic51 _ _ _ fact237 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact271 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact418 fact239 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact272 : CompactSpace (sp19) :=
  propLogic62 _ _ _ Shared03.fact1123 Shared03.fact761 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact273 : CompactSpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact409 fact272 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact274 : LocallyCompactSpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact417 fact242 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact275 : PrespectralSpace (sp7) :=
  propLogic58 _ _ _ Shared03.fact412 fact244 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact276 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic51 _ _ _ fact246 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact277 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic60 _ _ _ Shared03.fact774 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact278 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic51 _ _ _ fact277 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact279 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact872 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact280 : ¬(Finite (sp7)) :=
  propLogic56 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact281 : ¬(Countable (sp7)) :=
  propLogic51 _ _ _ fact251 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact282 : FirstCountableTopology (sp7) :=
  propLogic58 _ _ _ Shared03.fact428 fact253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact283 : SecondCountableTopology (sp7) :=
  propLogic58 _ _ _ Shared03.fact438 fact255 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact284 : ¬(BaireSpace (sp7)) :=
  propLogic56 _ _ _ Shared03.fact402 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact285 : T0Space (sp7) :=
  propLogic58 _ _ _ Shared03.fact440 fact258 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp19)))
private theorem fact286 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic51 _ _ _ Shared02.fact640 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact287 : ¬(T1Space (sp58)) :=
  propLogic51 _ _ _ Shared02.fact643 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact288 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact865 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact289 : ¬(T2Space (sp58)) :=
  propLogic51 _ _ _ Shared01.fact871 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact290 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic51 _ _ _ Shared02.fact629 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact291 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic51 _ _ _ Shared02.fact637 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact292 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic51 _ _ _ Shared02.fact638 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact293 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic56 _ _ _ Shared01.fact816 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact294 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic56 _ _ _ Shared01.fact844 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact295 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic56 _ _ _ Shared01.fact818 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact296 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic56 _ _ _ Shared01.fact817 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact297 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic56 _ _ _ Shared01.fact837 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact298 : ¬(CompactSpace (sp58)) :=
  propLogic56 _ _ _ Shared01.fact828 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact299 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic56 _ _ _ Shared03.fact882 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact300 : ¬(PrespectralSpace (sp58)) :=
  propLogic56 _ _ _ Shared01.fact829 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact301 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic58 _ _ _ Shared01.fact827 Shared01.fact857 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact302 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic56 _ _ _ Shared01.fact842 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact303 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact872 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact304 : ¬(Finite (sp58)) :=
  propLogic56 _ _ _ Shared01.fact840 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact305 : ¬(Countable (sp58)) :=
  propLogic51 _ _ _ Shared02.fact989 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact306 : FirstCountableTopology (sp58) :=
  propLogic58 _ _ _ Shared02.fact738 Shared02.fact632 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact307 : SecondCountableTopology (sp58) :=
  propLogic58 _ _ _ Shared02.fact739 Shared02.fact631 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact308 : ¬(BaireSpace (sp58)) :=
  propLogic56 _ _ _ Shared03.fact883 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact309 : T0Space (sp58) :=
  propLogic58 _ _ _ Shared03.fact899 Shared02.fact636 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact310 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic35 _ _ fact286 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition311 : Nonempty (sp58) := by
  have h681 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h681
  have h680 : Nonempty (sp58) := inferInstance
  exact h680
private theorem fact312 : ¬(T1Space (sp46)) :=
  have _h682 : Nonempty (sp58) := condition311
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact313 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h685 : Nonempty (sp58) := condition311
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact314 : ¬(T2Space (sp46)) :=
  have _h688 : Nonempty (sp58) := condition311
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact315 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic35 _ _ fact290 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact316 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic35 _ _ fact291 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact317 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic35 _ _ fact292 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact318 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic35 _ _ fact293 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact319 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic35 _ _ fact294 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact320 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic35 _ _ fact295 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact321 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic35 _ _ fact296 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact322 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic35 _ _ fact297 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact323 : CompactSpace (sp46) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact324 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic35 _ _ fact299 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact325 : ¬(PrespectralSpace (sp46)) :=
  propLogic35 _ _ fact300 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact326 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic37 _ _ fact301 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact327 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic35 _ _ fact302 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact328 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h717 : Nonempty (sp58) := condition311
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact329 : ¬(Finite (sp46)) :=
  propLogic35 _ _ fact304 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact330 : ¬(Countable (sp46)) :=
  propLogic35 _ _ fact305 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact331 : FirstCountableTopology (sp46) :=
  propLogic37 _ _ fact306 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact332 : SecondCountableTopology (sp46) :=
  propLogic37 _ _ fact307 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact333 : ¬(BaireSpace (sp46)) :=
  propLogic35 _ _ fact308 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact334 : T0Space (sp46) :=
  propLogic37 _ _ fact309 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact335 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic30 _ _ Shared02.fact640 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact336 : ¬(T1Space (sp51)) :=
  have _h734 : Nonempty TopologyByExample.RealScottSpace := condition70
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact337 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h737 : Nonempty TopologyByExample.RealScottSpace := condition70
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact338 : ¬(T2Space (sp51)) :=
  have _h740 : Nonempty TopologyByExample.RealScottSpace := condition70
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact339 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic30 _ _ Shared02.fact629 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact340 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic30 _ _ Shared02.fact637 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact341 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic30 _ _ Shared02.fact638 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact342 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic30 _ _ Shared02.fact990 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact343 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic29 _ _ Shared02.fact1006 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact344 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic30 _ _ Shared02.fact993 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact345 : TopologyByExample.CSpace (sp51) :=
  propLogic29 _ _ Shared02.fact625 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact346 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic29 _ _ Shared02.fact627 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact347 : CompactSpace (sp51) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact348 : LocallyCompactSpace (sp51) :=
  propLogic29 _ _ Shared02.fact626 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact349 : ¬(PrespectralSpace (sp51)) :=
  propLogic30 _ _ Shared02.fact992 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact350 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic29 _ _ Shared01.fact857 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact351 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic30 _ _ Shared01.fact866 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact352 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h769 : Nonempty TopologyByExample.RealScottSpace := condition70
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact353 : ¬(Finite (sp51)) :=
  propLogic30 _ _ Shared01.fact862 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact354 : ¬(Countable (sp51)) :=
  propLogic30 _ _ Shared02.fact989 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact355 : FirstCountableTopology (sp51) :=
  propLogic29 _ _ Shared02.fact632 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact356 : SecondCountableTopology (sp51) :=
  propLogic29 _ _ Shared02.fact631 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact357 : ¬(BaireSpace (sp51)) :=
  propLogic30 _ _ Shared02.fact621 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact358 : T0Space (sp51) :=
  propLogic29 _ _ Shared02.fact636 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact359 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic44 _ _ _ Shared02.fact857 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact360 : ¬(T1Space (sp5)) :=
  propLogic44 _ _ _ Shared02.fact859 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact361 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic44 _ _ _ Shared02.fact849 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact362 : ¬(T2Space (sp5)) :=
  propLogic44 _ _ _ Shared02.fact860 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact363 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic39 _ _ _ Shared03.fact1130 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact364 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic39 _ _ _ Shared03.fact1141 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact365 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic39 _ _ _ Shared03.fact1138 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact366 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic44 _ _ _ Shared02.fact826 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact367 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic59 _ _ _ Shared02.fact854 Shared03.fact1136 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact368 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic39 _ _ _ Shared03.fact1116 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact369 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic39 _ _ _ Shared03.fact1118 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact370 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic59 _ _ _ Shared02.fact844 Shared03.fact1129 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact371 : ¬(CompactSpace (sp5)) :=
  propLogic44 _ _ _ Shared02.fact840 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact372 : LocallyCompactSpace (sp5) :=
  propLogic59 _ _ _ Shared02.fact850 Shared03.fact1134 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact373 : PrespectralSpace (sp5) :=
  propLogic59 _ _ _ Shared02.fact842 Shared03.fact1126 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact374 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic59 _ _ _ Shared02.fact839 Shared03.fact1122 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact375 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic44 _ _ _ Shared02.fact851 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact376 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic44 _ _ _ Shared02.fact861 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact377 : ¬(Finite (sp5)) :=
  propLogic44 _ _ _ Shared02.fact846 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact378 : ¬(Countable (sp5)) :=
  propLogic44 _ _ _ Shared02.fact845 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact379 : FirstCountableTopology (sp5) :=
  propLogic59 _ _ _ Shared02.fact848 Shared03.fact1133 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact380 : SecondCountableTopology (sp5) :=
  propLogic59 _ _ _ Shared02.fact855 Shared03.fact1137 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact381 : ¬(BaireSpace (sp5)) :=
  propLogic39 _ _ _ Shared03.fact1117 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact382 : T0Space (sp5) :=
  propLogic59 _ _ _ Shared02.fact858 Shared03.fact1140 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact383 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic61 _ _ _ Shared03.fact383 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact384 : ¬(T1Space (sp18)) :=
  propLogic61 _ _ _ Shared03.fact384 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact385 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic61 _ _ _ Shared03.fact386 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact386 : ¬(T2Space (sp18)) :=
  propLogic61 _ _ _ Shared03.fact389 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact387 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic60 _ _ _ Shared03.fact1130 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact388 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic60 _ _ _ Shared03.fact1141 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact389 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic60 _ _ _ Shared03.fact1138 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact390 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic61 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact391 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic62 _ _ _ Shared03.fact388 Shared03.fact1136 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact392 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic60 _ _ _ Shared03.fact1116 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact393 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic60 _ _ _ Shared03.fact1118 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact394 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic62 _ _ _ Shared03.fact380 Shared03.fact1129 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact395 : CompactSpace (sp18) :=
  propLogic62 _ _ _ Shared03.fact378 Shared03.fact1124 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact396 : LocallyCompactSpace (sp18) :=
  propLogic62 _ _ _ Shared03.fact372 Shared03.fact1134 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact397 : PrespectralSpace (sp18) :=
  propLogic62 _ _ _ Shared03.fact379 Shared03.fact1126 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact398 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic62 _ _ _ Shared03.fact377 Shared03.fact1122 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact399 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic61 _ _ _ Shared03.fact387 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact400 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic61 _ _ _ Shared03.fact391 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact401 : ¬(Finite (sp18)) :=
  propLogic61 _ _ _ Shared03.fact381 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact402 : ¬(Countable (sp18)) :=
  propLogic61 _ _ _ Shared03.fact368 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact403 : FirstCountableTopology (sp18) :=
  propLogic62 _ _ _ Shared03.fact382 Shared03.fact1133 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact404 : SecondCountableTopology (sp18) :=
  propLogic62 _ _ _ Shared03.fact367 Shared03.fact1137 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact405 : ¬(BaireSpace (sp18)) :=
  propLogic60 _ _ _ Shared03.fact1117 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact406 : T0Space (sp18) :=
  propLogic62 _ _ _ Shared03.fact366 Shared03.fact1140 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact407 : T1Space (ℕ → ℚ) :=
  propLogic29 _ _ Shared03.fact889 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact408 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact407 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact409 : T2Space (ℕ → ℚ) :=
  propLogic29 _ _ Shared03.fact880 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact410 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact409 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact411 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact407 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact412 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic2 _ _ fact410 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℚ)))
private theorem fact413 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact409 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℚ)))
private theorem fact414 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact415 : ¬(Subsingleton ℚ) :=
  have _h898 : Nonempty ℚ := condition44
  propLogic3 _ _ fact414 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact416 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic6 _ _ _ Shared03.fact877 fact415 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact417 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic11 _ _ _ Shared03.fact880 fact416 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact418 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic32 _ _ _ fact417 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact419 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact420 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic11 _ _ _ fact408 fact419 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact421 : ¬(WeaklyLocallyCompactSpace (ℕ → ℚ)) :=
  propLogic101 _ _ Shared01.fact828 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℚ)))
private theorem fact422 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact421 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℚ)))
private theorem fact423 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact422 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact424 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact423 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℚ)))
private theorem fact425 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic10 _ _ _ fact413 fact422 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact426 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic30 _ _ Shared01.fact828 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact427 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact422 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact428 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact410 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic3 _ _ fact426 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact430 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic29 _ _ Shared01.fact848 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact431 : ¬(Finite (ℕ → ℚ)) :=
  propLogic3 _ _ fact426 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact432 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic101 _ _ Shared01.fact828 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact433 : ¬(Countable (ℕ → ℚ)) :=
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact434 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic29 _ _ Shared02.fact738 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact435 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic29 _ _ Shared02.fact739 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact436 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic36 _ _ _ _ Shared03.fact877 Shared03.fact889 fact414 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact437 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic31 _ _ fact436 («conditional_rule.countable-power-second-category» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition438 : Nonempty (ℕ → ℚ) := by
  have h941 : Nonempty (ℕ → ℚ) := inferInstance
  exact h941
private theorem fact439 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h942 : Nonempty (ℕ → ℚ) := condition438
  propLogic0 _ _ fact437 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact440 : T0Space (ℕ → ℚ) :=
  propLogic29 _ _ Shared03.fact899 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact441 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact1103 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact442 : ¬(T1Space (sp21)) :=
  propLogic60 _ _ _ Shared03.fact1106 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact443 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact1093 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact444 : ¬(T2Space (sp21)) :=
  propLogic60 _ _ _ Shared03.fact1107 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact445 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact1090 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact446 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact1108 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact447 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact1101 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact448 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic61 _ _ _ Shared01.fact816 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact449 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic61 _ _ _ Shared01.fact844 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact450 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic61 _ _ _ Shared01.fact818 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact451 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic61 _ _ _ Shared01.fact817 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact452 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic61 _ _ _ Shared01.fact837 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact453 : ¬(CompactSpace (sp21)) :=
  propLogic61 _ _ _ Shared01.fact828 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact454 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic61 _ _ _ Shared03.fact882 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact455 : ¬(PrespectralSpace (sp21)) :=
  propLogic61 _ _ _ Shared01.fact829 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact456 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact1081 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact457 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic61 _ _ _ Shared01.fact842 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact458 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact1109 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact459 : ¬(Finite (sp21)) :=
  propLogic61 _ _ _ Shared01.fact840 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact460 : Countable (sp21) :=
  propLogic62 _ _ _ Shared03.fact877 Shared03.fact1089 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact461 : FirstCountableTopology (sp21) :=
  propLogic62 _ _ _ Shared02.fact738 Shared03.fact1092 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact462 : SecondCountableTopology (sp21) :=
  propLogic62 _ _ _ Shared02.fact739 Shared03.fact1100 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact463 : ¬(BaireSpace (sp21)) :=
  propLogic61 _ _ _ Shared03.fact883 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact464 : T0Space (sp21) :=
  propLogic62 _ _ _ Shared03.fact899 Shared03.fact1105 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact465 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic51 _ _ _ Shared03.fact1001 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact466 : ¬(T1Space (sp30)) :=
  propLogic51 _ _ _ Shared01.fact614 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact467 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic51 _ _ _ Shared01.fact607 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact468 : ¬(T2Space (sp30)) :=
  propLogic51 _ _ _ Shared01.fact615 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact469 : TopologyByExample.DSpace (sp59) :=
  propLogic42 _ _ _ Shared03.fact323 Shared03.fact890 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact470 : TopologyByExample.DSpace (sp30) :=
  propLogic58 _ _ _ fact469 Shared03.fact977 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic51 _ _ _ Shared03.fact1006 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact472 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic51 _ _ _ Shared03.fact998 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic51 _ _ _ Shared01.fact594 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact474 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic51 _ _ _ Shared01.fact609 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact475 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic51 _ _ _ Shared01.fact595 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact476 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic51 _ _ _ Shared01.fact597 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition477 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1020 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1020
private theorem fact478 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h1021 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1022 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact837 («conditional_rule.product-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact479 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic56 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact480 : ¬(CompactSpace (sp59)) :=
  have _h1027 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1028 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact828 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact481 : ¬(CompactSpace (sp30)) :=
  propLogic56 _ _ _ fact480 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact482 : ¬(LocallyCompactSpace (sp59)) :=
  have _h1033 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1034 : Nonempty ℚ := condition44
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact483 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic56 _ _ _ fact482 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact484 : ¬(PrespectralSpace (sp59)) :=
  have _h1039 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1040 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact829 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact485 : ¬(PrespectralSpace (sp30)) :=
  propLogic56 _ _ _ fact484 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact486 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h1045 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1046 : Nonempty ℚ := condition44
  propLogic50 _ _ _ _ _ Shared03.fact306 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact487 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic56 _ _ _ fact486 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact488 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h1051 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1052 : Nonempty ℚ := condition44
  propLogic44 _ _ _ Shared03.fact773 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact489 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic56 _ _ _ fact488 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact490 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic51 _ _ _ Shared01.fact617 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact491 : ¬(Finite (sp30)) :=
  propLogic51 _ _ _ Shared01.fact605 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact492 : Countable (sp59) :=
  propLogic42 _ _ _ Shared03.fact319 Shared03.fact877 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact493 : Countable (sp30) :=
  propLogic58 _ _ _ fact492 Shared01.fact603 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact494 : FirstCountableTopology (sp59) :=
  propLogic42 _ _ _ Shared03.fact768 Shared02.fact738 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact495 : FirstCountableTopology (sp30) :=
  propLogic58 _ _ _ fact494 Shared03.fact985 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : SecondCountableTopology (sp59) :=
  propLogic42 _ _ _ Shared03.fact776 Shared02.fact739 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact497 : SecondCountableTopology (sp30) :=
  propLogic58 _ _ _ fact496 Shared03.fact995 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact498 : ¬(BaireSpace (sp30)) :=
  propLogic51 _ _ _ Shared01.fact596 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : T0Space (sp59) :=
  propLogic42 _ _ _ Shared03.fact352 Shared03.fact899 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact500 : T0Space (sp30) :=
  propLogic58 _ _ _ fact499 Shared03.fact1004 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact501 : TopologyByExample.TDSpace (sp43) :=
  propLogic62 _ _ _ Shared03.fact897 Shared03.fact610 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact502 : ¬(T1Space (sp43)) :=
  propLogic60 _ _ _ Shared03.fact614 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact503 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic60 _ _ _ Shared03.fact602 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact504 : ¬(T2Space (sp43)) :=
  propLogic60 _ _ _ Shared03.fact616 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact505 : TopologyByExample.DSpace (sp43) :=
  propLogic62 _ _ _ Shared03.fact890 Shared03.fact593 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact506 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic60 _ _ _ Shared03.fact617 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact507 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic60 _ _ _ Shared03.fact609 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact508 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic60 _ _ _ Shared03.fact569 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact509 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic60 _ _ _ Shared03.fact607 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact510 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic60 _ _ _ Shared03.fact576 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact511 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic60 _ _ _ Shared03.fact582 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact512 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact837 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact513 : ¬(CompactSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact828 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact514 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic61 _ _ _ Shared03.fact882 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact515 : ¬(PrespectralSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact829 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact516 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic60 _ _ _ Shared03.fact583 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact517 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic60 _ _ _ Shared03.fact604 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact518 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic60 _ _ _ Shared03.fact620 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact519 : ¬(Finite (sp43)) :=
  propLogic60 _ _ _ Shared03.fact597 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact520 : Countable (sp43) :=
  propLogic62 _ _ _ Shared03.fact877 Shared03.fact592 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact521 : FirstCountableTopology (sp43) :=
  propLogic62 _ _ _ Shared02.fact738 Shared03.fact600 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact522 : SecondCountableTopology (sp43) :=
  propLogic62 _ _ _ Shared02.fact739 Shared03.fact608 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact523 : ¬(BaireSpace (sp43)) :=
  propLogic60 _ _ _ Shared03.fact581 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact524 : T0Space (sp43) :=
  propLogic62 _ _ _ Shared03.fact899 Shared03.fact612 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact525 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic60 _ _ _ Shared03.fact1102 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact526 : ¬(T1Space (sp41)) :=
  propLogic60 _ _ _ Shared00.fact639 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact527 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic60 _ _ _ Shared00.fact628 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact528 : ¬(T2Space (sp41)) :=
  propLogic60 _ _ _ Shared00.fact641 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : TopologyByExample.DSpace (sp41) :=
  propLogic62 _ _ _ Shared03.fact890 Shared03.fact1096 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact530 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic62 _ _ _ Shared01.fact847 Shared00.fact642 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : TopologyByExample.SoberSpace (sp41) :=
  propLogic62 _ _ _ Shared03.fact895 Shared00.fact635 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact532 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic60 _ _ _ Shared03.fact1071 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact844 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact818 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact535 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact817 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact837 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : ¬(CompactSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact828 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic61 _ _ _ Shared03.fact882 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : ¬(PrespectralSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact829 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact540 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic60 _ _ _ Shared03.fact1080 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact541 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic60 _ _ _ Shared00.fact631 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact542 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic60 _ _ _ Shared00.fact645 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact543 : ¬(Finite (sp41)) :=
  propLogic60 _ _ _ Shared00.fact625 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact544 : Countable (sp41) :=
  propLogic62 _ _ _ Shared03.fact877 Shared03.fact1088 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact545 : FirstCountableTopology (sp41) :=
  propLogic62 _ _ _ Shared02.fact738 Shared03.fact1091 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact546 : SecondCountableTopology (sp41) :=
  propLogic62 _ _ _ Shared02.fact739 Shared03.fact1099 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact547 : ¬(BaireSpace (sp41)) :=
  propLogic61 _ _ _ Shared03.fact883 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact548 : T0Space (sp41) :=
  propLogic62 _ _ _ Shared03.fact899 Shared03.fact1104 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : TopologyByExample.TDSpace (sp59) :=
  propLogic42 _ _ _ Shared03.fact354 Shared03.fact897 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact550 : ¬(T1Space (sp59)) :=
  have _h1176 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1177 : Nonempty ℚ := condition44
  propLogic44 _ _ _ Shared03.fact742 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact551 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1180 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1181 : Nonempty ℚ := condition44
  propLogic48 _ _ _ Shared03.fact770 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact552 : ¬(T2Space (sp59)) :=
  have _h1184 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1185 : Nonempty ℚ := condition44
  propLogic44 _ _ _ Shared03.fact782 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact553 : TopologyByExample.SoberSpace (sp59) :=
  propLogic42 _ _ _ Shared03.fact362 Shared03.fact895 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact554 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic2 _ _ fact553 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp59)))
private theorem fact555 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h1192 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1193 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact816 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact556 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h1196 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1197 : Nonempty ℚ := condition44
  propLogic43 _ _ _ _ _ Shared01.fact844 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact557 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h1200 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1201 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact818 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact558 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h1204 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1205 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact817 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact559 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1208 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1209 : Nonempty ℚ := condition44
  propLogic44 _ _ _ Shared03.fact787 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact560 : ¬(Finite (sp59)) :=
  have _h1212 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1213 : Nonempty ℚ := condition44
  propLogic44 _ _ _ Shared03.fact766 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact561 : ¬(BaireSpace (sp59)) :=
  have _h1216 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  have _h1217 : Nonempty ℚ := condition44
  propLogic78 _ _ _ _ _ _ _ Shared03.fact883 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact562 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic35 _ _ fact441 («conditional_rule.open-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition563 : Nonempty (sp21) := by
  have h1223 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h1223
  have h1222 : Nonempty (sp21) := inferInstance
  exact h1222
private theorem fact564 : ¬(T1Space (sp9)) :=
  have _h1224 : Nonempty (sp21) := condition563
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp21)))
private theorem fact565 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1227 : Nonempty (sp21) := condition563
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp21)))
private theorem fact566 : ¬(T2Space (sp9)) :=
  have _h1230 : Nonempty (sp21) := condition563
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp21)))
private theorem fact567 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic35 _ _ fact445 («conditional_rule.open-extension-d-space» (X := (sp21)))
private theorem fact568 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic35 _ _ fact446 («conditional_rule.open-extension-well-filtered» (X := (sp21)))
private theorem fact569 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic35 _ _ fact447 («conditional_rule.open-extension-sober» (X := (sp21)))
private theorem fact570 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic35 _ _ fact448 («conditional_rule.open-extension-alexandrov» (X := (sp21)))
private theorem fact571 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic35 _ _ fact449 («conditional_rule.open-extension-scott» (X := (sp21)))
private theorem fact572 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic35 _ _ fact450 («conditional_rule.open-extension-b-space» (X := (sp21)))
private theorem fact573 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic35 _ _ fact451 («conditional_rule.open-extension-c-space» (X := (sp21)))
private theorem fact574 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic35 _ _ fact452 («conditional_rule.open-extension-core-compact» (X := (sp21)))
private theorem fact575 : CompactSpace (sp9) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp21)))
private theorem fact576 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic35 _ _ fact454 («conditional_rule.open-extension-locally-compact» (X := (sp21)))
private theorem fact577 : ¬(PrespectralSpace (sp9)) :=
  propLogic35 _ _ fact455 («conditional_rule.open-extension-compact-open-basis» (X := (sp21)))
private theorem fact578 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic35 _ _ fact456 («conditional_rule.open-extension-coherent» (X := (sp21)))
private theorem fact579 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic35 _ _ fact457 («conditional_rule.open-extension-noetherian» (X := (sp21)))
private theorem fact580 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1259 : Nonempty (sp21) := condition563
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact581 : ¬(Finite (sp9)) :=
  propLogic35 _ _ fact459 («conditional_rule.open-extension-finite» (X := (sp21)))
private theorem fact582 : Countable (sp9) :=
  propLogic37 _ _ fact460 («conditional_rule.open-extension-countable» (X := (sp21)))
private theorem fact583 : FirstCountableTopology (sp9) :=
  propLogic37 _ _ fact461 («conditional_rule.open-extension-first-countable» (X := (sp21)))
private theorem fact584 : SecondCountableTopology (sp9) :=
  propLogic37 _ _ fact462 («conditional_rule.open-extension-second-countable» (X := (sp21)))
private theorem fact585 : ¬(BaireSpace (sp9)) :=
  propLogic35 _ _ fact463 («conditional_rule.open-extension-baire» (X := (sp21)))
private theorem fact586 : T0Space (sp9) :=
  propLogic37 _ _ fact464 («conditional_rule.open-extension-t0» (X := (sp21)))
private theorem fact587 : TopologyByExample.TDSpace (sp47) :=
  propLogic37 _ _ fact549 («conditional_rule.open-extension-t-d» (X := (sp59)))
private theorem fact588 : TopologyByExample.TDSpace (sp26) :=
  propLogic59 _ _ _ Shared03.fact445 fact587 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact589 : ¬(T1Space (sp26)) :=
  propLogic44 _ _ _ Shared03.fact449 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact590 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic44 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact591 : ¬(T2Space (sp26)) :=
  propLogic44 _ _ _ Shared03.fact828 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact592 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic44 _ _ _ Shared03.fact422 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact593 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic44 _ _ _ Shared03.fact441 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact594 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic44 _ _ _ Shared03.fact442 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact595 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic35 _ _ fact555 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact596 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic39 _ _ _ fact595 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact597 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic35 _ _ fact556 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact598 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic39 _ _ _ fact597 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact599 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic35 _ _ fact557 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact600 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic39 _ _ _ fact599 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact601 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic35 _ _ fact558 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact602 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic39 _ _ _ fact601 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact603 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic35 _ _ fact478 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact604 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic39 _ _ _ fact603 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact605 : CompactSpace (sp47) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact606 : CompactSpace (sp26) :=
  propLogic59 _ _ _ Shared03.fact409 fact605 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact607 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic35 _ _ fact482 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact608 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic39 _ _ _ fact607 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact609 : ¬(PrespectralSpace (sp47)) :=
  propLogic35 _ _ fact484 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact610 : ¬(PrespectralSpace (sp26)) :=
  propLogic39 _ _ _ fact609 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact611 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic35 _ _ fact486 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact612 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic39 _ _ _ fact611 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact613 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic35 _ _ fact488 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact614 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic39 _ _ _ fact613 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact615 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic44 _ _ _ Shared03.fact872 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact616 : ¬(Finite (sp26)) :=
  propLogic44 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact617 : Countable (sp47) :=
  propLogic37 _ _ fact492 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact618 : Countable (sp26) :=
  propLogic59 _ _ _ Shared03.fact437 fact617 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact619 : FirstCountableTopology (sp47) :=
  propLogic37 _ _ fact494 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact620 : FirstCountableTopology (sp26) :=
  propLogic59 _ _ _ Shared03.fact428 fact619 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact621 : SecondCountableTopology (sp47) :=
  propLogic37 _ _ fact496 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact622 : SecondCountableTopology (sp26) :=
  propLogic59 _ _ _ Shared03.fact438 fact621 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact623 : ¬(BaireSpace (sp26)) :=
  propLogic44 _ _ _ Shared03.fact402 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact624 : T0Space (sp47) :=
  propLogic37 _ _ fact499 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact625 : T0Space (sp26) :=
  propLogic59 _ _ _ Shared03.fact440 fact624 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact626 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic35 _ _ fact465 («conditional_rule.open-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition627 : Nonempty (sp59) := by
  have h1356 : Nonempty TopologyByExample.PosetTwoZeros := condition477
  let : Nonempty TopologyByExample.PosetTwoZeros := h1356
  have h1357 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h1357
  have h1355 : Nonempty (sp59) := inferInstance
  exact h1355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition628 : Nonempty (sp30) := by
  have h1358 : Nonempty (sp59) := condition627
  let : Nonempty (sp59) := h1358
  have h1354 : Nonempty (sp30) := inferInstance
  exact h1354
private theorem fact629 : ¬(T1Space (sp12)) :=
  have _h1359 : Nonempty (sp30) := condition628
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact630 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h1362 : Nonempty (sp30) := condition628
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact631 : ¬(T2Space (sp12)) :=
  have _h1365 : Nonempty (sp30) := condition628
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact632 : TopologyByExample.DSpace (sp12) :=
  propLogic37 _ _ fact470 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact633 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic35 _ _ fact471 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact634 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic35 _ _ fact472 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact635 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic35 _ _ fact473 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact636 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic35 _ _ fact474 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact637 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic35 _ _ fact475 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact638 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic35 _ _ fact476 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact639 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic35 _ _ fact479 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact640 : CompactSpace (sp12) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact641 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic35 _ _ fact483 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact642 : ¬(PrespectralSpace (sp12)) :=
  propLogic35 _ _ fact485 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact643 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic35 _ _ fact487 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact644 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic35 _ _ fact489 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact645 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h1394 : Nonempty (sp30) := condition628
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact646 : ¬(Finite (sp12)) :=
  propLogic35 _ _ fact491 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact647 : Countable (sp12) :=
  propLogic37 _ _ fact493 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact648 : FirstCountableTopology (sp12) :=
  propLogic37 _ _ fact495 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact649 : SecondCountableTopology (sp12) :=
  propLogic37 _ _ fact497 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact650 : ¬(BaireSpace (sp12)) :=
  propLogic35 _ _ fact498 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact651 : T0Space (sp12) :=
  propLogic37 _ _ fact500 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact652 : TopologyByExample.TDSpace (sp34) :=
  propLogic59 _ _ _ Shared03.fact605 fact587 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact653 : ¬(T1Space (sp47)) :=
  have _h1412 : Nonempty (sp59) := condition627
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact654 : ¬(T1Space (sp34)) :=
  propLogic39 _ _ _ fact653 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact655 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact601 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact656 : ¬(T2Space (sp34)) :=
  propLogic44 _ _ _ Shared03.fact615 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact657 : TopologyByExample.DSpace (sp47) :=
  propLogic37 _ _ fact469 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact658 : TopologyByExample.DSpace (sp34) :=
  propLogic59 _ _ _ Shared03.fact571 fact657 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact659 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact572 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact660 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact573 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact661 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic44 _ _ _ Shared03.fact567 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact662 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact606 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact663 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact575 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact664 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact574 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact665 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic39 _ _ _ fact603 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact666 : CompactSpace (sp34) :=
  propLogic59 _ _ _ Shared03.fact584 fact605 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact667 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic39 _ _ _ fact607 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact668 : ¬(PrespectralSpace (sp34)) :=
  propLogic39 _ _ _ fact609 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact669 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic39 _ _ _ fact611 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact670 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic39 _ _ _ fact613 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact671 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact619 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact672 : ¬(Finite (sp34)) :=
  propLogic44 _ _ _ Shared03.fact596 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact673 : Countable (sp34) :=
  propLogic59 _ _ _ Shared03.fact577 fact617 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact674 : FirstCountableTopology (sp34) :=
  propLogic59 _ _ _ Shared03.fact599 fact619 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact675 : SecondCountableTopology (sp34) :=
  propLogic59 _ _ _ Shared03.fact598 fact621 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact676 : ¬(BaireSpace (sp34)) :=
  propLogic44 _ _ _ Shared03.fact580 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact677 : T0Space (sp34) :=
  propLogic59 _ _ _ Shared03.fact611 fact624 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact678 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic35 _ _ fact525 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition679 : Nonempty (sp41) := by
  have h1465 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h1465
  have h1464 : Nonempty (sp41) := inferInstance
  exact h1464
private theorem fact680 : ¬(T1Space (sp23)) :=
  have _h1466 : Nonempty (sp41) := condition679
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact681 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h1469 : Nonempty (sp41) := condition679
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact682 : ¬(T2Space (sp23)) :=
  have _h1472 : Nonempty (sp41) := condition679
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact683 : TopologyByExample.DSpace (sp23) :=
  propLogic37 _ _ fact529 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact684 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic37 _ _ fact530 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact685 : TopologyByExample.SoberSpace (sp23) :=
  propLogic37 _ _ fact531 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact686 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic35 _ _ fact532 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact687 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic35 _ _ fact533 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact688 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic35 _ _ fact534 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact689 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic35 _ _ fact535 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact690 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic35 _ _ fact536 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact691 : CompactSpace (sp23) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact692 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic35 _ _ fact538 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact693 : ¬(PrespectralSpace (sp23)) :=
  propLogic35 _ _ fact539 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact694 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic35 _ _ fact540 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact695 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic35 _ _ fact541 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact696 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h1501 : Nonempty (sp41) := condition679
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact697 : ¬(Finite (sp23)) :=
  propLogic35 _ _ fact543 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact698 : Countable (sp23) :=
  propLogic37 _ _ fact544 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact699 : FirstCountableTopology (sp23) :=
  propLogic37 _ _ fact545 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact700 : SecondCountableTopology (sp23) :=
  propLogic37 _ _ fact546 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact701 : ¬(BaireSpace (sp23)) :=
  propLogic35 _ _ fact547 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact702 : T0Space (sp23) :=
  propLogic37 _ _ fact548 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact703 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1516 : Nonempty (sp59) := condition627
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact704 : ¬(T2Space (sp47)) :=
  have _h1519 : Nonempty (sp59) := condition627
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact705 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic37 _ _ fact554 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact706 : TopologyByExample.SoberSpace (sp47) :=
  propLogic37 _ _ fact553 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact707 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1526 : Nonempty (sp59) := condition627
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact708 : ¬(Finite (sp47)) :=
  propLogic35 _ _ fact560 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact709 : ¬(BaireSpace (sp47)) :=
  propLogic35 _ _ fact561 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact710 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic60 _ _ _ Shared00.fact852 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact711 : ¬(T1Space (sp40)) :=
  propLogic60 _ _ _ Shared00.fact854 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact712 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic60 _ _ _ Shared00.fact843 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact713 : ¬(T2Space (sp40)) :=
  propLogic60 _ _ _ Shared00.fact855 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact714 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic60 _ _ _ Shared00.fact841 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact715 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic60 _ _ _ Shared00.fact856 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact716 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic60 _ _ _ Shared00.fact851 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact717 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic61 _ _ _ Shared01.fact816 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact718 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic61 _ _ _ Shared01.fact844 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact719 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic61 _ _ _ Shared01.fact818 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact720 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic61 _ _ _ Shared01.fact817 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact721 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic61 _ _ _ Shared01.fact837 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact722 : ¬(CompactSpace (sp40)) :=
  propLogic61 _ _ _ Shared01.fact828 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact723 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact882 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact724 : ¬(PrespectralSpace (sp40)) :=
  propLogic61 _ _ _ Shared01.fact829 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact725 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic62 _ _ _ Shared01.fact827 Shared00.fact836 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact726 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic61 _ _ _ Shared01.fact842 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact727 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic60 _ _ _ Shared00.fact857 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact728 : ¬(Finite (sp40)) :=
  propLogic61 _ _ _ Shared01.fact840 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact729 : Countable (sp40) :=
  propLogic62 _ _ _ Shared03.fact877 Shared00.fact840 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact730 : FirstCountableTopology (sp40) :=
  propLogic62 _ _ _ Shared02.fact738 Shared00.fact842 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact731 : SecondCountableTopology (sp40) :=
  propLogic62 _ _ _ Shared02.fact739 Shared00.fact848 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact732 : ¬(BaireSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact883 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact733 : T0Space (sp40) :=
  propLogic62 _ _ _ Shared03.fact899 Shared00.fact853 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact734 : TopologyByExample.TDSpace (sp60) :=
  propLogic58 _ _ _ Shared03.fact897 Shared03.fact445 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact735 : ¬(T1Space (sp60)) :=
  propLogic51 _ _ _ Shared03.fact449 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact736 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic51 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact737 : ¬(T2Space (sp60)) :=
  propLogic51 _ _ _ Shared03.fact828 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact738 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic51 _ _ _ Shared03.fact422 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact739 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic51 _ _ _ Shared03.fact441 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact740 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic51 _ _ _ Shared03.fact442 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact741 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic56 _ _ _ Shared01.fact816 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact742 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic56 _ _ _ Shared01.fact844 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact743 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic56 _ _ _ Shared01.fact818 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact744 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic56 _ _ _ Shared01.fact817 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact745 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic56 _ _ _ Shared01.fact837 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact746 : ¬(CompactSpace (sp60)) :=
  propLogic56 _ _ _ Shared01.fact828 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact747 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic56 _ _ _ Shared03.fact882 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact748 : ¬(PrespectralSpace (sp60)) :=
  propLogic56 _ _ _ Shared01.fact829 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact749 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic58 _ _ _ Shared01.fact827 Shared03.fact1119 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact750 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic56 _ _ _ Shared01.fact842 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact751 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic51 _ _ _ Shared03.fact872 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact752 : ¬(Finite (sp60)) :=
  propLogic51 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact753 : Countable (sp60) :=
  propLogic58 _ _ _ Shared03.fact877 Shared03.fact437 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact754 : FirstCountableTopology (sp60) :=
  propLogic58 _ _ _ Shared02.fact738 Shared03.fact428 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact755 : SecondCountableTopology (sp60) :=
  propLogic58 _ _ _ Shared02.fact739 Shared03.fact438 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact756 : ¬(BaireSpace (sp60)) :=
  propLogic51 _ _ _ Shared03.fact402 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact757 : T0Space (sp60) :=
  propLogic58 _ _ _ Shared03.fact899 Shared03.fact440 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact758 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic60 _ _ _ Shared03.fact1001 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact759 : ¬(T1Space (sp50)) :=
  propLogic60 _ _ _ Shared01.fact614 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact760 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic60 _ _ _ Shared01.fact607 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact761 : ¬(T2Space (sp50)) :=
  propLogic60 _ _ _ Shared01.fact615 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact762 : TopologyByExample.DSpace (sp50) :=
  propLogic62 _ _ _ Shared03.fact890 Shared03.fact977 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact763 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic60 _ _ _ Shared03.fact1006 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact764 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic60 _ _ _ Shared03.fact998 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact765 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic60 _ _ _ Shared01.fact594 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic60 _ _ _ Shared01.fact609 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact767 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic60 _ _ _ Shared01.fact595 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact768 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic60 _ _ _ Shared01.fact597 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic61 _ _ _ Shared01.fact837 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : ¬(CompactSpace (sp50)) :=
  propLogic61 _ _ _ Shared01.fact828 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic61 _ _ _ Shared03.fact882 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : ¬(PrespectralSpace (sp50)) :=
  propLogic61 _ _ _ Shared01.fact829 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic62 _ _ _ Shared01.fact827 Shared03.fact950 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic61 _ _ _ Shared01.fact842 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact775 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic60 _ _ _ Shared01.fact617 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact776 : ¬(Finite (sp50)) :=
  propLogic60 _ _ _ Shared01.fact605 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : Countable (sp50) :=
  propLogic62 _ _ _ Shared03.fact877 Shared01.fact603 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : FirstCountableTopology (sp50) :=
  propLogic62 _ _ _ Shared02.fact738 Shared03.fact985 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : SecondCountableTopology (sp50) :=
  propLogic62 _ _ _ Shared02.fact739 Shared03.fact995 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : ¬(BaireSpace (sp50)) :=
  propLogic60 _ _ _ Shared01.fact596 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : T0Space (sp50) :=
  propLogic62 _ _ _ Shared03.fact899 Shared03.fact1004 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : TopologyByExample.TDSpace (sp54) :=
  propLogic58 _ _ _ Shared03.fact897 Shared00.fact303 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact783 : ¬(T1Space (sp54)) :=
  propLogic51 _ _ _ Shared00.fact306 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact784 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic51 _ _ _ Shared00.fact296 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact785 : ¬(T2Space (sp54)) :=
  propLogic51 _ _ _ Shared00.fact307 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact786 : TopologyByExample.DSpace (sp54) :=
  propLogic58 _ _ _ Shared03.fact890 Shared00.fact288 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact787 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic51 _ _ _ Shared00.fact308 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact788 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic51 _ _ _ Shared00.fact302 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact789 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic51 _ _ _ Shared00.fact264 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact790 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic51 _ _ _ Shared00.fact300 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact791 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic51 _ _ _ Shared00.fact271 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact792 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic51 _ _ _ Shared00.fact278 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact793 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic56 _ _ _ Shared01.fact837 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact794 : ¬(CompactSpace (sp54)) :=
  propLogic56 _ _ _ Shared01.fact828 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact795 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic56 _ _ _ Shared03.fact882 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact796 : ¬(PrespectralSpace (sp54)) :=
  propLogic56 _ _ _ Shared01.fact829 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact797 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic58 _ _ _ Shared01.fact827 Shared00.fact281 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact798 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic56 _ _ _ Shared01.fact842 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact799 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic51 _ _ _ Shared00.fact309 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact800 : ¬(Finite (sp54)) :=
  propLogic51 _ _ _ Shared00.fact292 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact801 : Countable (sp54) :=
  propLogic58 _ _ _ Shared03.fact877 Shared00.fact287 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact802 : FirstCountableTopology (sp54) :=
  propLogic58 _ _ _ Shared02.fact738 Shared00.fact295 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact803 : SecondCountableTopology (sp54) :=
  propLogic58 _ _ _ Shared02.fact739 Shared00.fact301 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact804 : ¬(BaireSpace (sp54)) :=
  propLogic51 _ _ _ Shared00.fact277 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact805 : T0Space (sp54) :=
  propLogic58 _ _ _ Shared03.fact899 Shared00.fact305 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact806 : TopologyByExample.TDSpace (sp64) :=
  propLogic58 _ _ _ Shared03.fact897 Shared03.fact605 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact807 : T1Space (sp64) :=
  propLogic58 _ _ _ Shared03.fact889 Shared03.fact570 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact808 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic51 _ _ _ Shared03.fact601 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact809 : ¬(T2Space (sp64)) :=
  propLogic51 _ _ _ Shared03.fact615 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact810 : TopologyByExample.DSpace (sp64) :=
  propLogic58 _ _ _ Shared03.fact890 Shared03.fact571 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact811 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic51 _ _ _ Shared03.fact572 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact812 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic51 _ _ _ Shared03.fact573 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact813 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic51 _ _ _ Shared03.fact567 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact814 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic51 _ _ _ Shared03.fact606 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact815 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic51 _ _ _ Shared03.fact575 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact816 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic51 _ _ _ Shared03.fact574 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic56 _ _ _ Shared01.fact837 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : ¬(CompactSpace (sp64)) :=
  propLogic56 _ _ _ Shared01.fact828 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact819 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic56 _ _ _ Shared03.fact882 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact820 : ¬(PrespectralSpace (sp64)) :=
  propLogic56 _ _ _ Shared01.fact829 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact821 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic58 _ _ _ Shared01.fact827 Shared01.fact158 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact822 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic56 _ _ _ Shared01.fact842 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact823 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic51 _ _ _ Shared03.fact619 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact824 : ¬(Finite (sp64)) :=
  propLogic51 _ _ _ Shared03.fact596 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact825 : Countable (sp64) :=
  propLogic58 _ _ _ Shared03.fact877 Shared03.fact577 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact826 : FirstCountableTopology (sp64) :=
  propLogic58 _ _ _ Shared02.fact738 Shared03.fact599 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact827 : SecondCountableTopology (sp64) :=
  propLogic58 _ _ _ Shared02.fact739 Shared03.fact598 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact828 : ¬(BaireSpace (sp64)) :=
  propLogic51 _ _ _ Shared03.fact580 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact829 : T0Space (sp64) :=
  propLogic58 _ _ _ Shared03.fact899 Shared03.fact611 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1000 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact831 : ¬(T1Space (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1063 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact832 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1057 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact833 : ¬(T2Space (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1065 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact834 : TopologyByExample.DSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact890 Shared03.fact976 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact835 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic58 _ _ _ Shared01.fact847 Shared03.fact1049 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact836 : TopologyByExample.SoberSpace (sp57) :=
  propLogic58 _ _ _ Shared03.fact895 Shared03.fact1048 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact837 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1027 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact838 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic56 _ _ _ Shared01.fact844 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact839 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic56 _ _ _ Shared01.fact818 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact840 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic56 _ _ _ Shared01.fact817 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact841 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic56 _ _ _ Shared01.fact837 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact842 : ¬(CompactSpace (sp57)) :=
  propLogic56 _ _ _ Shared01.fact828 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact843 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic56 _ _ _ Shared03.fact882 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact844 : ¬(PrespectralSpace (sp57)) :=
  propLogic56 _ _ _ Shared01.fact829 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact845 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic58 _ _ _ Shared01.fact827 Shared03.fact1031 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact846 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic56 _ _ _ Shared01.fact842 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact847 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1069 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact848 : ¬(Finite (sp57)) :=
  propLogic51 _ _ _ Shared03.fact1056 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact849 : Countable (sp57) :=
  propLogic58 _ _ _ Shared03.fact877 Shared03.fact982 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact850 : FirstCountableTopology (sp57) :=
  propLogic58 _ _ _ Shared02.fact738 Shared03.fact984 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact851 : SecondCountableTopology (sp57) :=
  propLogic58 _ _ _ Shared02.fact739 Shared03.fact983 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact852 : ¬(BaireSpace (sp57)) :=
  propLogic56 _ _ _ Shared03.fact883 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact853 : T0Space (sp57) :=
  propLogic58 _ _ _ Shared03.fact899 Shared03.fact1003 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact854 : T0Space TopologyByExample.Pseudocircle := inferInstance
private theorem fact855 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance
private theorem fact856 : TopologyByExample.TDSpace TopologyByExample.Pseudocircle :=
  propLogic7 _ _ _ fact854 fact855 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.Pseudocircle)))
private theorem fact857 : TopologyByExample.TDSpace (sp61) :=
  propLogic42 _ _ _ fact856 Shared03.fact897 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact858 : Finite TopologyByExample.Pseudocircle := inferInstance
private theorem fact859 : TopologyByExample.ScatteredSpace TopologyByExample.Pseudocircle :=
  propLogic16 _ _ _ fact858 fact854 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact860 : PreconnectedSpace TopologyByExample.Pseudocircle := TopologyByExample.Pseudocircle.preconnectedSpace
private theorem fact861 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_biconnected
private theorem fact862 : ¬(Subsingleton TopologyByExample.Pseudocircle) :=
  propLogic3 _ _ fact861 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact863 : ¬(TotallyDisconnectedSpace TopologyByExample.Pseudocircle) :=
  propLogic15 _ _ _ fact860 fact862 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Pseudocircle)))
private theorem fact864 : ¬(T1Space TopologyByExample.Pseudocircle) :=
  propLogic34 _ _ _ fact859 fact863 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Pseudocircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition865 : Nonempty TopologyByExample.Pseudocircle := by
  have h1833 : Nonempty TopologyByExample.Pseudocircle := inferInstance
  exact h1833
private theorem fact866 : ¬(T1Space (sp61)) :=
  have _h1834 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1835 : Nonempty ℚ := condition44
  propLogic44 _ _ _ fact864 («conditional_rule.product-t1» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact867 : TopologyByExample.BSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact855 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact868 : PrespectralSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact867 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Pseudocircle)))
private theorem fact869 : ¬(PreirreducibleSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_preirreducibleSpace
private theorem fact870 : ¬(IndiscreteTopology TopologyByExample.Pseudocircle) :=
  propLogic3 _ _ fact869 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact871 : ¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle) :=
  propLogic15 _ _ _ fact860 fact870 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Pseudocircle)))
private theorem fact872 : ¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle) :=
  propLogic22 _ _ _ fact868 fact871 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Pseudocircle)))
private theorem fact873 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1848 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1849 : Nonempty ℚ := condition44
  propLogic48 _ _ _ fact872 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact874 : CompactSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact858 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact875 : ¬(NormalSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_normalSpace
private theorem fact876 : ¬(T2Space TopologyByExample.Pseudocircle) :=
  propLogic15 _ _ _ fact874 fact875 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Pseudocircle)))
private theorem fact877 : ¬(T2Space (sp61)) :=
  have _h1856 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1857 : Nonempty ℚ := condition44
  propLogic44 _ _ _ fact876 («conditional_rule.product-t2» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact878 : TopologyByExample.SoberSpace TopologyByExample.Pseudocircle :=
  propLogic16 _ _ _ fact858 fact854 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (TopologyByExample.Pseudocircle)))
private theorem fact879 : TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact878 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact880 : TopologyByExample.DSpace TopologyByExample.Pseudocircle :=
  propLogic42 _ _ _ fact854 fact879 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact881 : TopologyByExample.DSpace (sp61) :=
  propLogic42 _ _ _ fact880 Shared03.fact890 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact882 : TopologyByExample.WellFilteredSpace (sp61) :=
  have _h1868 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1869 : Nonempty ℚ := condition44
  propLogic131 _ _ _ _ _ fact858 Shared01.fact847 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact883 : TopologyByExample.SoberSpace (sp61) :=
  propLogic42 _ _ _ fact878 Shared03.fact895 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact884 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h1874 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1875 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact816 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact885 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h1878 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1879 : Nonempty ℚ := condition44
  propLogic43 _ _ _ _ _ Shared01.fact844 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact886 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1882 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1883 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact818 («conditional_rule.product-b-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact887 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1886 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1887 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact817 («conditional_rule.product-c-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact888 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h1890 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1891 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact837 («conditional_rule.product-core-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact889 : ¬(CompactSpace (sp61)) :=
  have _h1894 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1895 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact828 («conditional_rule.product-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact890 : ¬(LocallyCompactSpace (sp61)) :=
  have _h1898 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1899 : Nonempty ℚ := condition44
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact891 : ¬(PrespectralSpace (sp61)) :=
  have _h1902 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1903 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact829 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact892 : TopologyByExample.CoherentSpace (sp61) :=
  have _h1906 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1907 : Nonempty ℚ := condition44
  propLogic132 _ _ _ _ _ fact858 Shared01.fact827 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact893 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1910 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1911 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact842 («conditional_rule.product-noetherian» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact894 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1914 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1915 : Nonempty ℚ := condition44
  propLogic44 _ _ _ fact871 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact895 : ¬(Finite (sp61)) :=
  have _h1918 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1919 : Nonempty ℚ := condition44
  propLogic39 _ _ _ Shared01.fact840 («conditional_rule.product-finite» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact896 : Countable TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact858 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact897 : Countable (sp61) :=
  propLogic42 _ _ _ fact896 Shared03.fact877 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact898 : FirstCountableTopology TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact855 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact899 : FirstCountableTopology (sp61) :=
  propLogic42 _ _ _ fact898 Shared02.fact738 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact900 : SecondCountableTopology TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact858 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact901 : SecondCountableTopology (sp61) :=
  propLogic42 _ _ _ fact900 Shared02.fact739 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact902 : ¬(BaireSpace (sp61)) :=
  have _h1934 : Nonempty TopologyByExample.Pseudocircle := condition865
  have _h1935 : Nonempty ℚ := condition44
  propLogic78 _ _ _ _ _ _ _ Shared03.fact883 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact903 : T0Space (sp61) :=
  propLogic42 _ _ _ fact854 Shared03.fact899 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact904 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic56 _ _ _ Shared03.fact1000 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact905 : ¬(T1Space (sp24)) :=
  propLogic56 _ _ _ Shared03.fact1063 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact906 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic56 _ _ _ Shared03.fact1057 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact907 : ¬(T2Space (sp24)) :=
  propLogic56 _ _ _ Shared03.fact1065 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact908 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact422 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact909 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic51 _ _ _ fact908 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact910 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact441 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact911 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic51 _ _ _ fact910 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact912 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact442 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact913 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic51 _ _ _ fact912 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact914 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic56 _ _ _ Shared03.fact1027 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact915 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic30 _ _ Shared01.fact844 («conditional_rule.open-extension-scott» (X := (ℚ)))
private theorem fact916 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic39 _ _ _ fact915 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact917 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic51 _ _ _ fact916 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact918 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic39 _ _ _ fact11 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact919 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic51 _ _ _ fact918 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact920 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic39 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact921 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic51 _ _ _ fact920 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact922 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic39 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact923 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic51 _ _ _ fact922 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact924 : CompactSpace (sp49) :=
  propLogic59 _ _ _ Shared03.fact409 fact17 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact925 : CompactSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact953 fact924 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact926 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic39 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact927 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic51 _ _ _ fact926 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact928 : ¬(PrespectralSpace (sp49)) :=
  propLogic39 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact929 : ¬(PrespectralSpace (sp24)) :=
  propLogic51 _ _ _ fact928 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact930 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic59 _ _ _ Shared03.fact1119 fact23 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact931 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic58 _ _ _ Shared03.fact1031 fact930 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact932 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic39 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact933 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic51 _ _ _ fact932 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact934 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic56 _ _ _ Shared03.fact1069 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact935 : ¬(Finite (sp24)) :=
  propLogic56 _ _ _ Shared03.fact1056 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact936 : Countable (sp63) :=
  propLogic29 _ _ Shared03.fact877 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact937 : Countable (sp49) :=
  propLogic59 _ _ _ Shared03.fact437 fact936 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact938 : Countable (sp24) :=
  propLogic58 _ _ _ Shared03.fact982 fact937 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact939 : FirstCountableTopology (sp49) :=
  propLogic59 _ _ _ Shared03.fact428 fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact940 : FirstCountableTopology (sp24) :=
  propLogic58 _ _ _ Shared03.fact984 fact939 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact941 : SecondCountableTopology (sp63) :=
  propLogic29 _ _ Shared02.fact739 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact942 : SecondCountableTopology (sp49) :=
  propLogic59 _ _ _ Shared03.fact438 fact941 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact943 : SecondCountableTopology (sp24) :=
  propLogic58 _ _ _ Shared03.fact983 fact942 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact944 : ¬(BaireSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact402 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact945 : ¬(BaireSpace (sp24)) :=
  propLogic51 _ _ _ fact944 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact946 : T0Space (sp49) :=
  propLogic59 _ _ _ Shared03.fact440 fact35 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact947 : T0Space (sp24) :=
  propLogic58 _ _ _ Shared03.fact1003 fact946 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact948 : TopologyByExample.TDSpace (sp49) :=
  propLogic59 _ _ _ Shared03.fact445 fact0 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact949 : ¬(T1Space (sp49)) :=
  propLogic44 _ _ _ Shared03.fact449 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact950 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact951 : ¬(T2Space (sp49)) :=
  propLogic44 _ _ _ Shared03.fact828 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact952 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic39 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact953 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact872 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact954 : ¬(Finite (sp49)) :=
  propLogic44 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact955 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic60 _ _ _ Shared03.fact1001 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact956 : ¬(T1Space (sp33)) :=
  propLogic60 _ _ _ Shared01.fact614 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact957 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic60 _ _ _ Shared01.fact607 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact958 : ¬(T2Space (sp33)) :=
  propLogic60 _ _ _ Shared01.fact615 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact959 : TopologyByExample.DSpace (sp63) :=
  propLogic29 _ _ Shared03.fact890 («conditional_rule.open-extension-d-space» (X := (ℚ)))
private theorem fact960 : TopologyByExample.DSpace (sp33) :=
  propLogic62 _ _ _ fact959 Shared03.fact977 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact961 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic60 _ _ _ Shared03.fact1006 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact962 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic60 _ _ _ Shared03.fact998 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact963 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic60 _ _ _ Shared01.fact594 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact964 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic60 _ _ _ Shared01.fact609 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact965 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic60 _ _ _ Shared01.fact595 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact966 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic60 _ _ _ Shared01.fact597 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact967 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic61 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact968 : CompactSpace (sp33) :=
  propLogic62 _ _ _ fact17 Shared03.fact954 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact969 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic61 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact970 : ¬(PrespectralSpace (sp33)) :=
  propLogic61 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact971 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic62 _ _ _ fact23 Shared03.fact950 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact972 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic61 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact973 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic60 _ _ _ Shared01.fact617 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact974 : ¬(Finite (sp33)) :=
  propLogic60 _ _ _ Shared01.fact605 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact975 : Countable (sp33) :=
  propLogic62 _ _ _ fact936 Shared01.fact603 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact976 : FirstCountableTopology (sp33) :=
  propLogic62 _ _ _ fact30 Shared03.fact985 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact977 : SecondCountableTopology (sp33) :=
  propLogic62 _ _ _ fact941 Shared03.fact995 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact978 : ¬(BaireSpace (sp33)) :=
  propLogic60 _ _ _ Shared01.fact596 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact979 : T0Space (sp33) :=
  propLogic62 _ _ _ fact35 Shared03.fact1004 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact980 : TopologyByExample.TDSpace (sp55) :=
  propLogic59 _ _ _ Shared03.fact605 fact0 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact981 : ¬(T1Space (sp63)) :=
  have _h2095 : Nonempty ℚ := condition44
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact982 : ¬(T1Space (sp55)) :=
  propLogic39 _ _ _ fact981 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact983 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact601 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact984 : ¬(T2Space (sp55)) :=
  propLogic44 _ _ _ Shared03.fact615 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact985 : TopologyByExample.DSpace (sp55) :=
  propLogic59 _ _ _ Shared03.fact571 fact959 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact986 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact572 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact987 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact573 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact988 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic44 _ _ _ Shared03.fact567 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact989 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact606 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact990 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact575 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact991 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact574 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact992 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic39 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact993 : CompactSpace (sp55) :=
  propLogic59 _ _ _ Shared03.fact584 fact17 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact994 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic39 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact995 : ¬(PrespectralSpace (sp55)) :=
  propLogic39 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact996 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic59 _ _ _ Shared01.fact158 fact23 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact997 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic39 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact998 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact619 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact999 : ¬(Finite (sp55)) :=
  propLogic44 _ _ _ Shared03.fact596 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1000 : Countable (sp55) :=
  propLogic59 _ _ _ Shared03.fact577 fact936 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1001 : FirstCountableTopology (sp55) :=
  propLogic59 _ _ _ Shared03.fact599 fact30 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1002 : SecondCountableTopology (sp55) :=
  propLogic59 _ _ _ Shared03.fact598 fact941 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1003 : ¬(BaireSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact580 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1004 : T0Space (sp55) :=
  propLogic59 _ _ _ Shared03.fact611 fact35 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1005 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1000 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1006 : ¬(T1Space (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1063 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1007 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1057 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1008 : ¬(T2Space (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1065 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1009 : TopologyByExample.DSpace (sp45) :=
  propLogic59 _ _ _ Shared03.fact976 fact959 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1010 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic29 _ _ Shared01.fact847 («conditional_rule.open-extension-well-filtered» (X := (ℚ)))
private theorem fact1011 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic59 _ _ _ Shared03.fact1049 fact1010 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1012 : TopologyByExample.SoberSpace (sp63) :=
  propLogic29 _ _ Shared03.fact895 («conditional_rule.open-extension-sober» (X := (ℚ)))
private theorem fact1013 : TopologyByExample.SoberSpace (sp45) :=
  propLogic59 _ _ _ Shared03.fact1048 fact1012 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1014 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1027 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1015 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic39 _ _ _ fact915 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1016 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic39 _ _ _ fact11 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1017 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic39 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1018 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic39 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1019 : CompactSpace (sp45) :=
  propLogic59 _ _ _ Shared03.fact953 fact17 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1020 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic39 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1021 : ¬(PrespectralSpace (sp45)) :=
  propLogic39 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1022 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic59 _ _ _ Shared03.fact1031 fact23 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1023 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic39 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1024 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1069 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1025 : ¬(Finite (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1056 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1026 : Countable (sp45) :=
  propLogic59 _ _ _ Shared03.fact982 fact936 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1027 : FirstCountableTopology (sp45) :=
  propLogic59 _ _ _ Shared03.fact984 fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1028 : SecondCountableTopology (sp45) :=
  propLogic59 _ _ _ Shared03.fact983 fact941 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1029 : ¬(BaireSpace (sp45)) :=
  propLogic39 _ _ _ fact33 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1030 : T0Space (sp45) :=
  propLogic59 _ _ _ Shared03.fact1003 fact35 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1031 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2195 : Nonempty ℚ := condition44
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
private theorem fact1032 : ¬(T2Space (sp63)) :=
  have _h2198 : Nonempty ℚ := condition44
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact1033 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2201 : Nonempty ℚ := condition44
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1034 : ¬(Finite (sp63)) :=
  propLogic30 _ _ Shared01.fact840 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact1035 : ¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_tdSpace
private theorem fact1036 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic51 _ _ _ fact1035 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1037 : ¬(T1Space (sp39)) :=
  propLogic56 _ _ _ Shared03.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1038 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic56 _ _ _ Shared03.fact133 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1039 : ¬(T2Space (sp39)) :=
  propLogic56 _ _ _ Shared03.fact155 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1040 : T0Space (PrimeSpectrum ℤ) := inferInstance
private theorem fact1041 : TopologyByExample.SoberSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_soberSpace
private theorem fact1042 : TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ) :=
  propLogic2 _ _ fact1041 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (PrimeSpectrum ℤ)))
private theorem fact1043 : TopologyByExample.DSpace (PrimeSpectrum ℤ) :=
  propLogic42 _ _ _ fact1040 fact1042 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (PrimeSpectrum ℤ)))
private theorem fact1044 : TopologyByExample.DSpace (sp39) :=
  propLogic58 _ _ _ Shared03.fact121 fact1043 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1045 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic58 _ _ _ Shared03.fact159 fact1042 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1046 : TopologyByExample.SoberSpace (sp39) :=
  propLogic58 _ _ _ Shared03.fact145 fact1041 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1047 : ¬(AlexandrovDiscrete (PrimeSpectrum ℤ)) :=
  propLogic10 _ _ _ fact1040 fact1035 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (PrimeSpectrum ℤ)))
private theorem fact1048 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic51 _ _ _ fact1047 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1049 : ¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_scottTopologySpace
private theorem fact1050 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic51 _ _ _ fact1049 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1051 : ¬(TopologyByExample.CSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_cSpace
private theorem fact1052 : ¬(TopologyByExample.BSpace (PrimeSpectrum ℤ)) :=
  propLogic0 _ _ fact1051 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (PrimeSpectrum ℤ)))
private theorem fact1053 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic51 _ _ _ fact1052 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1054 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic51 _ _ _ fact1051 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1055 : TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_noetherianSpace
private theorem fact1056 : PrespectralSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1055 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (PrimeSpectrum ℤ)))
private theorem fact1057 : LocallyCompactSpace (PrimeSpectrum ℤ) :=
  propLogic2 _ _ fact1056 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1058 : TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1057 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1059 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic58 _ _ _ Shared03.fact118 fact1058 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1060 : CompactSpace (PrimeSpectrum ℤ) := inferInstance
private theorem fact1061 : CompactSpace (sp39) :=
  propLogic58 _ _ _ Shared03.fact109 fact1060 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1062 : LocallyCompactSpace (sp39) :=
  propLogic58 _ _ _ Shared03.fact134 fact1057 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1063 : PrespectralSpace (sp39) :=
  propLogic58 _ _ _ Shared03.fact113 fact1056 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1064 : TopologyByExample.CoherentSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1055 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (PrimeSpectrum ℤ)))
private theorem fact1065 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic58 _ _ _ Shared03.fact106 fact1064 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1066 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic56 _ _ _ Shared03.fact122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1067 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic56 _ _ _ Shared03.fact166 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1068 : ¬(Finite (sp39)) :=
  propLogic56 _ _ _ Shared03.fact123 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1069 : ¬(Countable (sp39)) :=
  propLogic56 _ _ _ Shared03.fact120 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1070 : SecondCountableTopology (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.secondCountableTopology
private theorem fact1071 : FirstCountableTopology (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1070 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (PrimeSpectrum ℤ)))
private theorem fact1072 : FirstCountableTopology (sp39) :=
  propLogic58 _ _ _ Shared03.fact128 fact1071 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1073 : ¬(SecondCountableTopology (sp39)) :=
  propLogic56 _ _ _ Shared03.fact140 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1074 : BaireSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.baireSpace
private theorem fact1075 : BaireSpace (sp39) :=
  propLogic58 _ _ _ Shared03.fact102 fact1074 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1076 : T0Space (sp39) :=
  propLogic58 _ _ _ Shared03.fact152 fact1040 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1077 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic35 _ _ fact63 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1078 : ¬(T1Space (sp16)) :=
  have _h2274 : Nonempty (sp38) := condition149
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1079 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h2277 : Nonempty (sp38) := condition149
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1080 : ¬(T2Space (sp16)) :=
  have _h2280 : Nonempty (sp38) := condition149
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1081 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic35 _ _ fact67 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1082 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic35 _ _ fact68 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1083 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic35 _ _ fact69 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1084 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic82 _ _ fact73 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1085 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic99 _ _ _ fact75 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1086 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic35 _ _ fact77 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1087 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic35 _ _ fact79 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1088 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic35 _ _ fact80 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1089 : ¬(CompactSpace (sp16)) :=
  propLogic35 _ _ fact82 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1090 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic35 _ _ fact83 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1091 : ¬(PrespectralSpace (sp16)) :=
  propLogic35 _ _ fact85 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1092 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic35 _ _ fact86 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1093 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic35 _ _ fact88 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1094 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h2309 : Nonempty (sp38) := condition149
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1095 : ¬(Finite (sp16)) :=
  propLogic35 _ _ fact92 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1096 : ¬(Countable (sp16)) :=
  propLogic35 _ _ fact94 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1097 : FirstCountableTopology (sp16) :=
  propLogic37 _ _ fact95 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1098 : SecondCountableTopology (sp16) :=
  propLogic37 _ _ fact97 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1099 : BaireSpace (sp16) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1100 : T0Space (sp16) :=
  propLogic37 _ _ fact99 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1101 : TopologyByExample.TDSpace (sp28) :=
  propLogic37 _ _ fact124 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1102 : Nonempty (sp48) := by
  have h2327 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h2327
  have h2326 : Nonempty (sp48) := inferInstance
  exact h2326
private theorem fact1103 : ¬(T1Space (sp28)) :=
  have _h2328 : Nonempty (sp48) := condition1102
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1104 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2331 : Nonempty (sp48) := condition1102
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1105 : ¬(T2Space (sp28)) :=
  have _h2334 : Nonempty (sp48) := condition1102
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1106 : TopologyByExample.DSpace (sp28) :=
  propLogic37 _ _ fact128 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1107 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic35 _ _ fact129 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1108 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic35 _ _ fact130 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1109 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic82 _ _ fact131 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1110 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic99 _ _ _ fact132 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1111 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic35 _ _ fact133 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1112 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic35 _ _ fact134 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1113 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic35 _ _ fact135 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1114 : ¬(CompactSpace (sp28)) :=
  propLogic35 _ _ fact136 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1115 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic35 _ _ fact137 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1116 : ¬(PrespectralSpace (sp28)) :=
  propLogic35 _ _ fact138 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1117 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic35 _ _ fact139 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1118 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic35 _ _ fact140 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1119 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2363 : Nonempty (sp48) := condition1102
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1120 : ¬(Finite (sp28)) :=
  propLogic35 _ _ fact142 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1121 : ¬(Countable (sp28)) :=
  propLogic35 _ _ fact143 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1122 : FirstCountableTopology (sp28) :=
  propLogic37 _ _ fact144 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1123 : SecondCountableTopology (sp28) :=
  propLogic37 _ _ fact145 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1124 : BaireSpace (sp28) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1125 : T0Space (sp28) :=
  propLogic37 _ _ fact147 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1126 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic30 _ _ fact148 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact1127 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic30 _ _ fact153 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1128 : ¬(T1Space (sp8)) :=
  propLogic3 _ _ fact1127 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp8)))
private theorem fact1129 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic30 _ _ fact164 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1130 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic3 _ _ fact1129 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp8)))
private theorem fact1131 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic25 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact1132 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have _h2392 : Nonempty (sp38) := condition149
  propLogic38 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1133 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic31 _ _ fact1132 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact1134 : ¬(T2Space (sp8)) :=
  propLogic19 _ _ _ fact1131 fact1133 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1135 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic30 _ _ fact154 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1136 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic30 _ _ fact155 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1137 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic31 _ _ fact156 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1138 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic100 _ _ _ fact157 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1139 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic30 _ _ fact158 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1140 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic30 _ _ fact159 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1141 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic30 _ _ fact160 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1142 : CompactSpace (sp8) :=
  propLogic29 _ _ fact161 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1143 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic30 _ _ fact162 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1144 : ¬(PrespectralSpace (sp8)) :=
  propLogic30 _ _ fact163 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1145 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic30 _ _ fact165 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1146 : PreconnectedSpace (sp8) :=
  propLogic1 _ _ fact1131 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp8)))
private theorem fact1147 : ¬(IndiscreteTopology (sp8)) :=
  propLogic0 _ _ fact1145 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp8)))
private theorem fact1148 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic15 _ _ _ fact1146 fact1147 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp8)))
private theorem fact1149 : ¬(Finite (sp8)) :=
  propLogic30 _ _ fact167 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1150 : ¬(Countable (sp8)) :=
  propLogic30 _ _ fact168 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1151 : FirstCountableTopology (sp8) :=
  propLogic29 _ _ fact169 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1152 : SecondCountableTopology (sp8) :=
  propLogic29 _ _ fact170 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1153 : BaireSpace (sp8) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1154 : T0Space (sp8) :=
  propLogic29 _ _ fact172 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1155 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic35 _ _ Shared02.fact641 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1156 : ¬(T1Space (sp22)) :=
  have _h2439 : Nonempty (sp42) := condition174
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1157 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2442 : Nonempty (sp42) := condition174
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1158 : ¬(T2Space (sp22)) :=
  have _h2445 : Nonempty (sp42) := condition174
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1159 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic35 _ _ Shared02.fact630 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1160 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic35 _ _ Shared02.fact646 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1161 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic35 _ _ Shared02.fact639 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1162 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic82 _ _ fact72 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1163 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic99 _ _ _ fact74 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1164 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic35 _ _ fact76 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1165 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic35 _ _ fact78 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1166 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic37 _ _ Shared02.fact628 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1167 : ¬(CompactSpace (sp22)) :=
  propLogic35 _ _ fact81 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1168 : LocallyCompactSpace (sp22) :=
  propLogic37 _ _ Shared02.fact635 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1169 : ¬(PrespectralSpace (sp22)) :=
  propLogic35 _ _ fact84 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1170 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic35 _ _ Shared02.fact624 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1171 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic35 _ _ fact87 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1172 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2474 : Nonempty (sp42) := condition174
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1173 : ¬(Finite (sp22)) :=
  propLogic35 _ _ fact91 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1174 : ¬(Countable (sp22)) :=
  propLogic35 _ _ fact93 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1175 : FirstCountableTopology (sp22) :=
  propLogic37 _ _ Shared02.fact633 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1176 : SecondCountableTopology (sp22) :=
  propLogic37 _ _ fact96 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1177 : BaireSpace (sp22) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1178 : T0Space (sp22) :=
  propLogic37 _ _ Shared02.fact642 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1179 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic30 _ _ fact173 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1180 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic30 _ _ fact178 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1181 : ¬(T1Space (sp10)) :=
  propLogic3 _ _ fact1180 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp10)))
private theorem fact1182 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic30 _ _ fact189 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1183 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic3 _ _ fact1182 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact1184 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic25 _ («conditional_rule.closed-extension-path-connected» (X := (sp25)))
private theorem fact1185 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp25)) :=
  have _h2503 : Nonempty (sp42) := condition174
  propLogic38 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp42)))
private theorem fact1186 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic31 _ _ fact1185 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp25)))
private theorem fact1187 : ¬(T2Space (sp10)) :=
  propLogic19 _ _ _ fact1184 fact1186 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact1188 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic30 _ _ fact179 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1189 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic30 _ _ fact180 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1190 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic31 _ _ fact181 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1191 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic100 _ _ _ fact182 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1192 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic30 _ _ fact183 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1193 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic30 _ _ fact184 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1194 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic29 _ _ fact185 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1195 : CompactSpace (sp10) :=
  propLogic29 _ _ fact186 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1196 : LocallyCompactSpace (sp10) :=
  propLogic29 _ _ fact187 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1197 : ¬(PrespectralSpace (sp10)) :=
  propLogic30 _ _ fact188 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1198 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic30 _ _ fact190 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1199 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic19 _ _ _ fact1196 fact1197 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp10)))
private theorem fact1200 : ¬(Finite (sp10)) :=
  propLogic30 _ _ fact192 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1201 : ¬(Countable (sp10)) :=
  propLogic30 _ _ fact193 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1202 : FirstCountableTopology (sp10) :=
  propLogic29 _ _ fact194 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1203 : SecondCountableTopology (sp10) :=
  propLogic29 _ _ fact195 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1204 : BaireSpace (sp10) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1205 : T0Space (sp10) :=
  propLogic29 _ _ fact197 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1206 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact813 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1207 : ¬(T1Space (sp0)) :=
  propLogic44 _ _ _ Shared00.fact820 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1208 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact801 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1209 : ¬(T2Space (sp0)) :=
  propLogic44 _ _ _ Shared00.fact825 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1210 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic39 _ _ _ Shared02.fact963 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1211 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic39 _ _ _ Shared02.fact987 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1212 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic39 _ _ _ Shared02.fact980 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1213 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic44 _ _ _ Shared00.fact766 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1214 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic59 _ _ _ Shared00.fact809 Shared02.fact975 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1215 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact769 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1216 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact774 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1217 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic59 _ _ _ Shared00.fact789 Shared02.fact960 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1218 : ¬(CompactSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact778 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1219 : LocallyCompactSpace (sp0) :=
  propLogic59 _ _ _ Shared00.fact802 Shared02.fact969 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1220 : PrespectralSpace (sp0) :=
  propLogic59 _ _ _ Shared00.fact784 Shared02.fact958 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1221 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic39 _ _ _ Shared02.fact952 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1222 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact804 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1223 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic44 _ _ _ Shared00.fact826 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1224 : ¬(Finite (sp0)) :=
  propLogic44 _ _ _ Shared00.fact791 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1225 : ¬(Countable (sp0)) :=
  propLogic39 _ _ _ Shared02.fact962 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1226 : FirstCountableTopology (sp0) :=
  propLogic59 _ _ _ Shared00.fact795 Shared02.fact966 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1227 : SecondCountableTopology (sp0) :=
  propLogic59 _ _ _ Shared00.fact812 Shared02.fact979 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1228 : BaireSpace (sp0) :=
  propLogic59 _ _ _ Shared00.fact773 Shared02.fact950 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1229 : T0Space (sp0) :=
  propLogic59 _ _ _ Shared00.fact815 Shared02.fact984 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1230 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic51 _ _ _ fact223 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1231 : ¬(T1Space (sp6)) :=
  propLogic56 _ _ _ Shared03.fact200 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1232 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic56 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1233 : ¬(T2Space (sp6)) :=
  propLogic56 _ _ _ Shared03.fact201 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1234 : TopologyByExample.DSpace (sp19) :=
  propLogic62 _ _ _ Shared00.fact911 Shared03.fact765 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1235 : TopologyByExample.DSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact182 fact1234 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1236 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic62 _ _ _ Shared02.fact459 Shared03.fact784 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1237 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact202 fact1236 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1238 : TopologyByExample.SoberSpace (sp19) :=
  propLogic62 _ _ _ Shared02.fact458 Shared03.fact778 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1239 : TopologyByExample.SoberSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact195 fact1238 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1240 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic51 _ _ _ fact231 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1241 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact193 fact233 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1242 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic51 _ _ _ fact235 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1243 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic51 _ _ _ fact237 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1244 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact180 fact239 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1245 : ¬(CompactSpace (sp6)) :=
  propLogic56 _ _ _ Shared03.fact176 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1246 : LocallyCompactSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact179 fact242 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1247 : PrespectralSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact177 fact244 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1248 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic51 _ _ _ fact246 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1249 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic56 _ _ _ Shared03.fact189 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1250 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic56 _ _ _ Shared03.fact187 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1251 : ¬(Finite (sp6)) :=
  propLogic56 _ _ _ Shared03.fact183 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1252 : ¬(Countable (sp6)) :=
  propLogic51 _ _ _ fact251 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1253 : FirstCountableTopology (sp6) :=
  propLogic58 _ _ _ Shared03.fact184 fact253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1254 : SecondCountableTopology (sp6) :=
  propLogic58 _ _ _ Shared03.fact194 fact255 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1255 : BaireSpace (sp19) :=
  propLogic62 _ _ _ Shared01.fact883 Shared03.fact757 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1256 : BaireSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact170 fact1255 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1257 : T0Space (sp6) :=
  propLogic58 _ _ _ Shared03.fact197 fact258 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp19)))
private theorem fact1258 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact982 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1259 : ¬(T1Space (sp4)) :=
  propLogic60 _ _ _ Shared02.fact985 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1260 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact967 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1261 : ¬(T2Space (sp4)) :=
  propLogic60 _ _ _ Shared02.fact986 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1262 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact963 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1263 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact987 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1264 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact980 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1265 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic60 _ _ _ Shared02.fact948 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1266 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic62 _ _ _ Shared03.fact1135 Shared02.fact975 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1267 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact1115 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1268 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic61 _ _ _ Shared03.fact1114 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1269 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic62 _ _ _ Shared03.fact1128 Shared02.fact960 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1270 : CompactSpace (sp4) :=
  propLogic62 _ _ _ Shared03.fact1123 Shared02.fact956 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1271 : LocallyCompactSpace (sp4) :=
  propLogic62 _ _ _ Shared03.fact1127 Shared02.fact969 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1272 : PrespectralSpace (sp4) :=
  propLogic62 _ _ _ Shared03.fact1125 Shared02.fact958 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1273 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact952 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1274 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact971 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1275 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact988 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1276 : ¬(Finite (sp4)) :=
  propLogic60 _ _ _ Shared02.fact964 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1277 : ¬(Countable (sp4)) :=
  propLogic60 _ _ _ Shared02.fact962 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1278 : FirstCountableTopology (sp4) :=
  propLogic62 _ _ _ Shared03.fact1132 Shared02.fact966 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1279 : SecondCountableTopology (sp4) :=
  propLogic62 _ _ _ Shared03.fact1131 Shared02.fact979 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1280 : BaireSpace (sp4) :=
  propLogic62 _ _ _ Shared01.fact883 Shared02.fact950 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1281 : T0Space (sp4) :=
  propLogic62 _ _ _ Shared03.fact1110 Shared02.fact984 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1282 : ¬(T1Space (sp19)) :=
  propLogic60 _ _ _ Shared03.fact781 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1283 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic60 _ _ _ Shared03.fact771 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1284 : ¬(T2Space (sp19)) :=
  propLogic60 _ _ _ Shared03.fact783 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1285 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic60 _ _ _ Shared03.fact788 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1286 : ¬(Finite (sp19)) :=
  propLogic60 _ _ _ Shared03.fact767 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1287 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic35 _ _ fact286 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact1288 : ¬(T1Space (sp44)) :=
  have _h2708 : Nonempty (sp58) := condition311
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1289 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h2711 : Nonempty (sp58) := condition311
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1290 : ¬(T2Space (sp44)) :=
  have _h2714 : Nonempty (sp58) := condition311
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1291 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic35 _ _ fact290 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1292 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic35 _ _ fact291 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1293 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic35 _ _ fact292 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1294 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic82 _ _ fact293 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1295 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic99 _ _ _ fact294 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1296 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic35 _ _ fact295 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1297 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic35 _ _ fact296 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1298 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic35 _ _ fact297 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1299 : ¬(CompactSpace (sp44)) :=
  propLogic35 _ _ fact298 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1300 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic35 _ _ fact299 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1301 : ¬(PrespectralSpace (sp44)) :=
  propLogic35 _ _ fact300 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1302 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic37 _ _ fact301 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1303 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic35 _ _ fact302 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1304 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h2743 : Nonempty (sp58) := condition311
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1305 : ¬(Finite (sp44)) :=
  propLogic35 _ _ fact304 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1306 : ¬(Countable (sp44)) :=
  propLogic35 _ _ fact305 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1307 : FirstCountableTopology (sp44) :=
  propLogic37 _ _ fact306 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1308 : SecondCountableTopology (sp44) :=
  propLogic37 _ _ fact307 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1309 : BaireSpace (sp44) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1310 : T0Space (sp44) :=
  propLogic37 _ _ fact309 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1311 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic30 _ _ fact310 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1312 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic30 _ _ fact315 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1313 : ¬(T1Space (sp27)) :=
  propLogic3 _ _ fact1312 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp27)))
private theorem fact1314 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic30 _ _ fact316 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1315 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic0 _ _ fact1314 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp27)))
private theorem fact1316 : TopologyByExample.PathPreconnectedSpace (sp27) :=
  propLogic25 _ («conditional_rule.closed-extension-path-connected» (X := (sp46)))
private theorem fact1317 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp46)) :=
  have _h2772 : Nonempty (sp58) := condition311
  propLogic38 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp58)))
private theorem fact1318 : ¬(TopologyByExample.ArcConnectedSpace (sp27)) :=
  propLogic31 _ _ fact1317 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp46)))
private theorem fact1319 : ¬(T2Space (sp27)) :=
  propLogic19 _ _ _ fact1316 fact1318 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp27)))
private theorem fact1320 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic30 _ _ fact317 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1321 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic31 _ _ fact318 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1322 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic100 _ _ _ fact319 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1323 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic30 _ _ fact320 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1324 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic30 _ _ fact321 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1325 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic30 _ _ fact322 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1326 : CompactSpace (sp27) :=
  propLogic29 _ _ fact323 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1327 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic30 _ _ fact324 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1328 : ¬(PrespectralSpace (sp27)) :=
  propLogic30 _ _ fact325 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1329 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic29 _ _ fact326 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1330 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic30 _ _ fact327 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1331 : PreconnectedSpace (sp27) :=
  propLogic1 _ _ fact1316 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp27)))
private theorem fact1332 : ¬(IndiscreteTopology (sp27)) :=
  propLogic0 _ _ fact1330 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp27)))
private theorem fact1333 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic15 _ _ _ fact1331 fact1332 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp27)))
private theorem fact1334 : ¬(Finite (sp27)) :=
  propLogic30 _ _ fact329 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1335 : ¬(Countable (sp27)) :=
  propLogic30 _ _ fact330 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1336 : FirstCountableTopology (sp27) :=
  propLogic29 _ _ fact331 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1337 : SecondCountableTopology (sp27) :=
  propLogic29 _ _ fact332 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1338 : BaireSpace (sp27) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1339 : T0Space (sp27) :=
  propLogic29 _ _ fact334 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1340 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic44 _ _ _ Shared02.fact857 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1341 : ¬(T1Space (sp3)) :=
  propLogic44 _ _ _ Shared02.fact859 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1342 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic44 _ _ _ Shared02.fact849 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1343 : ¬(T2Space (sp3)) :=
  propLogic44 _ _ _ Shared02.fact860 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1344 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic39 _ _ _ Shared00.fact974 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1345 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic39 _ _ _ Shared00.fact987 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1346 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic39 _ _ _ Shared00.fact982 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1347 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic44 _ _ _ Shared02.fact826 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1348 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic59 _ _ _ Shared02.fact854 Shared00.fact980 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1349 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic39 _ _ _ Shared00.fact961 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1350 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic39 _ _ _ Shared00.fact963 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1351 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic59 _ _ _ Shared02.fact844 Shared00.fact973 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1352 : ¬(CompactSpace (sp3)) :=
  propLogic44 _ _ _ Shared02.fact840 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1353 : LocallyCompactSpace (sp3) :=
  propLogic59 _ _ _ Shared02.fact850 Shared00.fact978 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1354 : PrespectralSpace (sp3) :=
  propLogic59 _ _ _ Shared02.fact842 Shared00.fact970 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1355 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic59 _ _ _ Shared02.fact839 Shared00.fact965 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1356 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic44 _ _ _ Shared02.fact851 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1357 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic44 _ _ _ Shared02.fact861 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1358 : ¬(Finite (sp3)) :=
  propLogic44 _ _ _ Shared02.fact846 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1359 : ¬(Countable (sp3)) :=
  propLogic44 _ _ _ Shared02.fact845 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1360 : FirstCountableTopology (sp3) :=
  propLogic59 _ _ _ Shared02.fact848 Shared00.fact976 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1361 : SecondCountableTopology (sp3) :=
  propLogic59 _ _ _ Shared02.fact855 Shared00.fact981 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1362 : BaireSpace (sp3) :=
  propLogic59 _ _ _ Shared02.fact835 Shared00.fact962 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1363 : T0Space (sp3) :=
  propLogic59 _ _ _ Shared02.fact858 Shared00.fact984 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1364 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic51 _ _ _ Shared00.fact922 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1365 : ¬(T1Space (sp17)) :=
  propLogic56 _ _ _ Shared03.fact200 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1366 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic56 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1367 : ¬(T2Space (sp17)) :=
  propLogic56 _ _ _ Shared03.fact201 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1368 : TopologyByExample.DSpace (sp17) :=
  propLogic58 _ _ _ Shared03.fact182 Shared00.fact912 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1369 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic58 _ _ _ Shared03.fact202 Shared00.fact925 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1370 : TopologyByExample.SoberSpace (sp17) :=
  propLogic58 _ _ _ Shared03.fact195 Shared00.fact920 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1371 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic51 _ _ _ Shared00.fact892 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1372 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic58 _ _ _ Shared03.fact193 Shared00.fact917 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1373 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic51 _ _ _ Shared00.fact893 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1374 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic51 _ _ _ Shared00.fact902 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1375 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic58 _ _ _ Shared03.fact180 Shared00.fact909 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1376 : ¬(CompactSpace (sp17)) :=
  propLogic56 _ _ _ Shared03.fact176 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1377 : LocallyCompactSpace (sp17) :=
  propLogic58 _ _ _ Shared03.fact179 Shared00.fact915 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1378 : PrespectralSpace (sp17) :=
  propLogic58 _ _ _ Shared03.fact177 Shared00.fact907 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1379 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic58 _ _ _ Shared03.fact173 Shared00.fact905 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1380 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic56 _ _ _ Shared03.fact189 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1381 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic56 _ _ _ Shared03.fact187 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1382 : ¬(Finite (sp17)) :=
  propLogic56 _ _ _ Shared03.fact183 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1383 : ¬(Countable (sp17)) :=
  propLogic51 _ _ _ Shared00.fact910 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1384 : FirstCountableTopology (sp17) :=
  propLogic58 _ _ _ Shared03.fact184 Shared00.fact914 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1385 : SecondCountableTopology (sp17) :=
  propLogic58 _ _ _ Shared03.fact194 Shared00.fact918 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1386 : BaireSpace (sp17) :=
  propLogic58 _ _ _ Shared03.fact170 Shared00.fact901 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1387 : T0Space (sp17) :=
  propLogic58 _ _ _ Shared03.fact197 Shared00.fact923 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1388 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic56 _ _ _ Shared03.fact383 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1389 : ¬(T1Space (sp15)) :=
  propLogic56 _ _ _ Shared03.fact384 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic56 _ _ _ Shared03.fact386 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1391 : ¬(T2Space (sp15)) :=
  propLogic56 _ _ _ Shared03.fact389 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1392 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic51 _ _ _ Shared00.fact974 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1393 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic51 _ _ _ Shared00.fact987 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1394 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic51 _ _ _ Shared00.fact982 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1395 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic56 _ _ _ Shared03.fact369 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1396 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic58 _ _ _ Shared03.fact388 Shared00.fact980 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1397 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic51 _ _ _ Shared00.fact961 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1398 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic51 _ _ _ Shared00.fact963 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1399 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic58 _ _ _ Shared03.fact380 Shared00.fact973 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1400 : CompactSpace (sp15) :=
  propLogic58 _ _ _ Shared03.fact378 Shared00.fact968 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1401 : LocallyCompactSpace (sp15) :=
  propLogic58 _ _ _ Shared03.fact372 Shared00.fact978 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1402 : PrespectralSpace (sp15) :=
  propLogic58 _ _ _ Shared03.fact379 Shared00.fact970 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1403 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic58 _ _ _ Shared03.fact377 Shared00.fact965 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1404 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic56 _ _ _ Shared03.fact387 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1405 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic56 _ _ _ Shared03.fact391 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1406 : ¬(Finite (sp15)) :=
  propLogic56 _ _ _ Shared03.fact381 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1407 : ¬(Countable (sp15)) :=
  propLogic56 _ _ _ Shared03.fact368 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1408 : FirstCountableTopology (sp15) :=
  propLogic58 _ _ _ Shared03.fact382 Shared00.fact976 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1409 : SecondCountableTopology (sp15) :=
  propLogic58 _ _ _ Shared03.fact367 Shared00.fact981 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1410 : BaireSpace (sp15) :=
  propLogic58 _ _ _ Shared03.fact376 Shared00.fact962 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1411 : T0Space (sp15) :=
  propLogic58 _ _ _ Shared03.fact366 Shared00.fact984 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1412 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic35 _ _ fact465 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact1413 : ¬(T1Space (sp11)) :=
  have _h2963 : Nonempty (sp30) := condition628
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2966 : Nonempty (sp30) := condition628
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1415 : ¬(T2Space (sp11)) :=
  have _h2969 : Nonempty (sp30) := condition628
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1416 : TopologyByExample.DSpace (sp11) :=
  propLogic37 _ _ fact470 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1417 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic35 _ _ fact471 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1418 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic35 _ _ fact472 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1419 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic82 _ _ fact473 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1420 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic99 _ _ _ fact474 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic35 _ _ fact475 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1422 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic35 _ _ fact476 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1423 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic35 _ _ fact479 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1424 : ¬(CompactSpace (sp11)) :=
  propLogic35 _ _ fact481 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1425 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic35 _ _ fact483 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1426 : ¬(PrespectralSpace (sp11)) :=
  propLogic35 _ _ fact485 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1427 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic35 _ _ fact487 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1428 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic35 _ _ fact489 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1429 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2998 : Nonempty (sp30) := condition628
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1430 : ¬(Finite (sp11)) :=
  propLogic35 _ _ fact491 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1431 : Countable (sp11) :=
  propLogic37 _ _ fact493 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1432 : FirstCountableTopology (sp11) :=
  propLogic37 _ _ fact495 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1433 : SecondCountableTopology (sp11) :=
  propLogic37 _ _ fact497 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1434 : BaireSpace (sp11) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1435 : T0Space (sp11) :=
  propLogic37 _ _ fact500 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1436 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic30 _ _ fact626 («conditional_rule.closed-extension-t-d» (X := (sp12)))
private theorem fact1437 : ¬(T1Space (sp2)) :=
  propLogic3 _ _ fact1436 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1438 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic30 _ _ fact643 («conditional_rule.closed-extension-coherent» (X := (sp12)))
private theorem fact1439 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic3 _ _ fact1438 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1440 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic25 _ («conditional_rule.closed-extension-path-connected» (X := (sp12)))
private theorem fact1441 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp12)) :=
  have _h3025 : Nonempty (sp30) := condition628
  propLogic38 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp30)))
private theorem fact1442 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic31 _ _ fact1441 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp12)))
private theorem fact1443 : ¬(T2Space (sp2)) :=
  propLogic19 _ _ _ fact1440 fact1442 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1444 : TopologyByExample.DSpace (sp2) :=
  propLogic29 _ _ fact632 («conditional_rule.closed-extension-d-space» (X := (sp12)))
private theorem fact1445 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic30 _ _ fact633 («conditional_rule.closed-extension-well-filtered» (X := (sp12)))
private theorem fact1446 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic30 _ _ fact634 («conditional_rule.closed-extension-sober» (X := (sp12)))
private theorem fact1447 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic31 _ _ fact635 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp12)))
private theorem fact1448 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic100 _ _ _ fact636 («conditional_rule.closed-extension-scott» (X := (sp12)))
private theorem fact1449 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic30 _ _ fact637 («conditional_rule.closed-extension-b-space» (X := (sp12)))
private theorem fact1450 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic30 _ _ fact638 («conditional_rule.closed-extension-c-space» (X := (sp12)))
private theorem fact1451 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic30 _ _ fact639 («conditional_rule.closed-extension-core-compact» (X := (sp12)))
private theorem fact1452 : CompactSpace (sp2) :=
  propLogic29 _ _ fact640 («conditional_rule.closed-extension-compact» (X := (sp12)))
private theorem fact1453 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic30 _ _ fact641 («conditional_rule.closed-extension-locally-compact» (X := (sp12)))
private theorem fact1454 : ¬(PrespectralSpace (sp2)) :=
  propLogic30 _ _ fact642 («conditional_rule.closed-extension-compact-open-basis» (X := (sp12)))
private theorem fact1455 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic30 _ _ fact644 («conditional_rule.closed-extension-noetherian» (X := (sp12)))
private theorem fact1456 : PreconnectedSpace (sp2) :=
  propLogic1 _ _ fact1440 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1457 : ¬(IndiscreteTopology (sp2)) :=
  propLogic0 _ _ fact1455 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1458 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic15 _ _ _ fact1456 fact1457 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1459 : ¬(Finite (sp2)) :=
  propLogic30 _ _ fact646 («conditional_rule.closed-extension-finite» (X := (sp12)))
private theorem fact1460 : Countable (sp2) :=
  propLogic29 _ _ fact647 («conditional_rule.closed-extension-countable» (X := (sp12)))
private theorem fact1461 : FirstCountableTopology (sp2) :=
  propLogic29 _ _ fact648 («conditional_rule.closed-extension-first-countable» (X := (sp12)))
private theorem fact1462 : SecondCountableTopology (sp2) :=
  propLogic29 _ _ fact649 («conditional_rule.closed-extension-second-countable» (X := (sp12)))
private theorem fact1463 : BaireSpace (sp2) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp12)))
private theorem fact1464 : T0Space (sp2) :=
  propLogic29 _ _ fact651 («conditional_rule.closed-extension-t0» (X := (sp12)))
private theorem fact1465 : TopologyByExample.TDSpace (sp14) :=
  propLogic37 _ _ fact652 («conditional_rule.closed-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1466 : Nonempty (CofiniteTopology ℕ) := by
  have h3076 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3076
  have h3075 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3076
    exact (inferInstance))
  exact h3075
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1467 : Nonempty (sp34) := by
  have h3077 : Nonempty (CofiniteTopology ℕ) := condition1466
  let : Nonempty (CofiniteTopology ℕ) := h3077
  have h3074 : Nonempty (sp34) := inferInstance
  exact h3074
private theorem fact1468 : ¬(T1Space (sp14)) :=
  have _h3078 : Nonempty (sp34) := condition1467
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1469 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h3081 : Nonempty (sp34) := condition1467
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1470 : ¬(T2Space (sp14)) :=
  have _h3084 : Nonempty (sp34) := condition1467
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1471 : TopologyByExample.DSpace (sp14) :=
  propLogic37 _ _ fact658 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1472 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic35 _ _ fact659 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1473 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic35 _ _ fact660 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1474 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic82 _ _ fact661 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1475 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic99 _ _ _ fact662 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1476 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic35 _ _ fact663 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1477 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic35 _ _ fact664 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1478 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic35 _ _ fact665 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1479 : CompactSpace (sp14) :=
  propLogic37 _ _ fact666 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1480 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic35 _ _ fact667 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1481 : ¬(PrespectralSpace (sp14)) :=
  propLogic35 _ _ fact668 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1482 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic35 _ _ fact669 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1483 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic35 _ _ fact670 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1484 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h3113 : Nonempty (sp34) := condition1467
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1485 : ¬(Finite (sp14)) :=
  propLogic35 _ _ fact672 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1486 : Countable (sp14) :=
  propLogic37 _ _ fact673 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1487 : FirstCountableTopology (sp14) :=
  propLogic37 _ _ fact674 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1488 : SecondCountableTopology (sp14) :=
  propLogic37 _ _ fact675 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1489 : BaireSpace (sp14) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1490 : T0Space (sp14) :=
  propLogic37 _ _ fact677 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1491 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic35 _ _ fact758 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1492 : Nonempty (sp50) := by
  have h3131 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h3131
  have h3130 : Nonempty (sp50) := inferInstance
  exact h3130
private theorem fact1493 : ¬(T1Space (sp32)) :=
  have _h3132 : Nonempty (sp50) := condition1492
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1494 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h3135 : Nonempty (sp50) := condition1492
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1495 : ¬(T2Space (sp32)) :=
  have _h3138 : Nonempty (sp50) := condition1492
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1496 : TopologyByExample.DSpace (sp32) :=
  propLogic37 _ _ fact762 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1497 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic35 _ _ fact763 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1498 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic35 _ _ fact764 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1499 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic82 _ _ fact765 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1500 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic99 _ _ _ fact766 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1501 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic35 _ _ fact767 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1502 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic35 _ _ fact768 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1503 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic35 _ _ fact769 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1504 : ¬(CompactSpace (sp32)) :=
  propLogic35 _ _ fact770 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1505 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic35 _ _ fact771 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1506 : ¬(PrespectralSpace (sp32)) :=
  propLogic35 _ _ fact772 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1507 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic37 _ _ fact773 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1508 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic35 _ _ fact774 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1509 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h3167 : Nonempty (sp50) := condition1492
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1510 : ¬(Finite (sp32)) :=
  propLogic35 _ _ fact776 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1511 : Countable (sp32) :=
  propLogic37 _ _ fact777 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1512 : FirstCountableTopology (sp32) :=
  propLogic37 _ _ fact778 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1513 : SecondCountableTopology (sp32) :=
  propLogic37 _ _ fact779 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1514 : BaireSpace (sp32) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1515 : T0Space (sp32) :=
  propLogic37 _ _ fact781 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1516 : TopologyByExample.TDSpace (sp53) :=
  propLogic37 _ _ fact806 («conditional_rule.closed-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1517 : Nonempty (sp64) := by
  have h3185 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h3185
  have h3184 : Nonempty (sp64) := inferInstance
  exact h3184
private theorem fact1518 : ¬(T1Space (sp53)) :=
  have _h3186 : Nonempty (sp64) := condition1517
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1519 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h3189 : Nonempty (sp64) := condition1517
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1520 : ¬(T2Space (sp53)) :=
  have _h3192 : Nonempty (sp64) := condition1517
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1521 : TopologyByExample.DSpace (sp53) :=
  propLogic37 _ _ fact810 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1522 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic35 _ _ fact811 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1523 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic35 _ _ fact812 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1524 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic82 _ _ fact813 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1525 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic99 _ _ _ fact814 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1526 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic35 _ _ fact815 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1527 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic35 _ _ fact816 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1528 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic35 _ _ fact817 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1529 : ¬(CompactSpace (sp53)) :=
  propLogic35 _ _ fact818 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1530 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic35 _ _ fact819 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1531 : ¬(PrespectralSpace (sp53)) :=
  propLogic35 _ _ fact820 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1532 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic37 _ _ fact821 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1533 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic35 _ _ fact822 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1534 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h3221 : Nonempty (sp64) := condition1517
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1535 : ¬(Finite (sp53)) :=
  propLogic35 _ _ fact824 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1536 : Countable (sp53) :=
  propLogic37 _ _ fact825 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1537 : FirstCountableTopology (sp53) :=
  propLogic37 _ _ fact826 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1538 : SecondCountableTopology (sp53) :=
  propLogic37 _ _ fact827 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1539 : BaireSpace (sp53) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1540 : T0Space (sp53) :=
  propLogic37 _ _ fact829 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1541 : TopologyByExample.TDSpace (sp62) :=
  propLogic29 _ _ Shared03.fact897 («conditional_rule.closed-extension-t-d» (X := (ℚ)))
private theorem fact1542 : ¬(T1Space (sp62)) :=
  have _h3238 : Nonempty ℚ := condition44
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact1543 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3241 : Nonempty ℚ := condition44
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℚ)))
private theorem fact1544 : ¬(T2Space (sp62)) :=
  have _h3244 : Nonempty ℚ := condition44
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact1545 : TopologyByExample.DSpace (sp62) :=
  propLogic29 _ _ Shared03.fact890 («conditional_rule.closed-extension-d-space» (X := (ℚ)))
private theorem fact1546 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic29 _ _ Shared01.fact847 («conditional_rule.closed-extension-well-filtered» (X := (ℚ)))
private theorem fact1547 : TopologyByExample.SoberSpace (sp62) :=
  propLogic29 _ _ Shared03.fact895 («conditional_rule.closed-extension-sober» (X := (ℚ)))
private theorem fact1548 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic31 _ _ Shared01.fact816 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℚ)))
private theorem fact1549 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic100 _ _ _ Shared01.fact844 («conditional_rule.closed-extension-scott» (X := (ℚ)))
private theorem fact1550 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic30 _ _ Shared01.fact818 («conditional_rule.closed-extension-b-space» (X := (ℚ)))
private theorem fact1551 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic30 _ _ Shared01.fact817 («conditional_rule.closed-extension-c-space» (X := (ℚ)))
private theorem fact1552 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic30 _ _ Shared01.fact837 («conditional_rule.closed-extension-core-compact» (X := (ℚ)))
private theorem fact1553 : ¬(CompactSpace (sp62)) :=
  propLogic30 _ _ Shared01.fact828 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact1554 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic30 _ _ Shared03.fact882 («conditional_rule.closed-extension-locally-compact» (X := (ℚ)))
private theorem fact1555 : ¬(PrespectralSpace (sp62)) :=
  propLogic30 _ _ Shared01.fact829 («conditional_rule.closed-extension-compact-open-basis» (X := (ℚ)))
private theorem fact1556 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic29 _ _ Shared01.fact827 («conditional_rule.closed-extension-coherent» (X := (ℚ)))
private theorem fact1557 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic30 _ _ Shared01.fact842 («conditional_rule.closed-extension-noetherian» (X := (ℚ)))
private theorem fact1558 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3273 : Nonempty ℚ := condition44
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1559 : ¬(Finite (sp62)) :=
  propLogic30 _ _ Shared01.fact840 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact1560 : Countable (sp62) :=
  propLogic29 _ _ Shared03.fact877 («conditional_rule.closed-extension-countable» (X := (ℚ)))
private theorem fact1561 : FirstCountableTopology (sp62) :=
  propLogic29 _ _ Shared02.fact738 («conditional_rule.closed-extension-first-countable» (X := (ℚ)))
private theorem fact1562 : SecondCountableTopology (sp62) :=
  propLogic29 _ _ Shared02.fact739 («conditional_rule.closed-extension-second-countable» (X := (ℚ)))
private theorem fact1563 : BaireSpace (sp62) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (ℚ)))
private theorem fact1564 : T0Space (sp62) :=
  propLogic29 _ _ Shared03.fact899 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact1565 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic35 _ _ fact955 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1566 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h3293 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h3293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1567 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3292 : Nonempty (CofiniteTopology ℕ) := condition1466
  let : Nonempty (CofiniteTopology ℕ) := h3292
  have h3294 : Nonempty TopologyByExample.NatTopScottSpace := condition1566
  let : Nonempty TopologyByExample.NatTopScottSpace := h3294
  have h3291 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1568 : Nonempty (sp33) := by
  have h3295 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1567
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3295
  have h3290 : Nonempty (sp33) := inferInstance
  exact h3290
private theorem fact1569 : ¬(T1Space (sp13)) :=
  have _h3296 : Nonempty (sp33) := condition1568
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1570 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h3299 : Nonempty (sp33) := condition1568
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1571 : ¬(T2Space (sp13)) :=
  have _h3302 : Nonempty (sp33) := condition1568
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1572 : TopologyByExample.DSpace (sp13) :=
  propLogic37 _ _ fact960 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1573 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic35 _ _ fact961 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1574 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic35 _ _ fact962 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1575 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic82 _ _ fact963 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1576 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic99 _ _ _ fact964 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1577 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic35 _ _ fact965 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1578 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic35 _ _ fact966 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1579 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic35 _ _ fact967 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1580 : CompactSpace (sp13) :=
  propLogic37 _ _ fact968 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1581 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic35 _ _ fact969 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1582 : ¬(PrespectralSpace (sp13)) :=
  propLogic35 _ _ fact970 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1583 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic37 _ _ fact971 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1584 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic35 _ _ fact972 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1585 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h3331 : Nonempty (sp33) := condition1568
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1586 : ¬(Finite (sp13)) :=
  propLogic35 _ _ fact974 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1587 : Countable (sp13) :=
  propLogic37 _ _ fact975 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1588 : FirstCountableTopology (sp13) :=
  propLogic37 _ _ fact976 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1589 : SecondCountableTopology (sp13) :=
  propLogic37 _ _ fact977 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1590 : BaireSpace (sp13) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1591 : T0Space (sp13) :=
  propLogic37 _ _ fact979 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1592 : TopologyByExample.TDSpace (sp35) :=
  propLogic37 _ _ fact980 («conditional_rule.closed-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1593 : Nonempty (sp55) := by
  have h3349 : Nonempty (CofiniteTopology ℕ) := condition1466
  let : Nonempty (CofiniteTopology ℕ) := h3349
  have h3348 : Nonempty (sp55) := inferInstance
  exact h3348
private theorem fact1594 : ¬(T1Space (sp35)) :=
  have _h3350 : Nonempty (sp55) := condition1593
  propLogic38 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact1595 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h3353 : Nonempty (sp55) := condition1593
  propLogic38 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact1596 : ¬(T2Space (sp35)) :=
  have _h3356 : Nonempty (sp55) := condition1593
  propLogic38 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact1597 : TopologyByExample.DSpace (sp35) :=
  propLogic37 _ _ fact985 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1598 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic35 _ _ fact986 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1599 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic35 _ _ fact987 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1600 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic82 _ _ fact988 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1601 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic99 _ _ _ fact989 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1602 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic35 _ _ fact990 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1603 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic35 _ _ fact991 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1604 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic35 _ _ fact992 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1605 : CompactSpace (sp35) :=
  propLogic37 _ _ fact993 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1606 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic35 _ _ fact994 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1607 : ¬(PrespectralSpace (sp35)) :=
  propLogic35 _ _ fact995 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1608 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic37 _ _ fact996 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1609 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic35 _ _ fact997 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1610 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h3385 : Nonempty (sp55) := condition1593
  propLogic38 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1611 : ¬(Finite (sp35)) :=
  propLogic35 _ _ fact999 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1612 : Countable (sp35) :=
  propLogic37 _ _ fact1000 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1613 : FirstCountableTopology (sp35) :=
  propLogic37 _ _ fact1001 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1614 : SecondCountableTopology (sp35) :=
  propLogic37 _ _ fact1002 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1615 : BaireSpace (sp35) :=
  propLogic25 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1616 : T0Space (sp35) :=
  propLogic37 _ _ fact1004 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1617 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic51 _ _ _ fact1035 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1618 : ¬(T1Space (sp56)) :=
  propLogic56 _ _ _ Shared03.fact200 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1619 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic56 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1620 : ¬(T2Space (sp56)) :=
  propLogic56 _ _ _ Shared03.fact201 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1621 : TopologyByExample.DSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact182 fact1043 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1622 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact202 fact1042 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1623 : TopologyByExample.SoberSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact195 fact1041 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1624 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic51 _ _ _ fact1047 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1625 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic51 _ _ _ fact1049 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1626 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic51 _ _ _ fact1052 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1627 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic51 _ _ _ fact1051 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1628 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact180 fact1058 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1629 : ¬(CompactSpace (sp56)) :=
  propLogic56 _ _ _ Shared03.fact176 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1630 : LocallyCompactSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact179 fact1057 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1631 : PrespectralSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact177 fact1056 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1632 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact173 fact1064 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic56 _ _ _ Shared03.fact189 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1634 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic56 _ _ _ Shared03.fact187 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1635 : ¬(Finite (sp56)) :=
  propLogic56 _ _ _ Shared03.fact183 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1636 : Countable (PrimeSpectrum ℤ) := TopologyByExample.CardinalitySpaceCoverage.primeIdeal_countable
private theorem fact1637 : Countable (sp56) :=
  propLogic58 _ _ _ Shared03.fact181 fact1636 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1638 : FirstCountableTopology (sp56) :=
  propLogic58 _ _ _ Shared03.fact184 fact1071 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1639 : SecondCountableTopology (sp56) :=
  propLogic58 _ _ _ Shared03.fact194 fact1070 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1640 : BaireSpace (sp56) :=
  propLogic58 _ _ _ Shared03.fact170 fact1074 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1641 : T0Space (sp56) :=
  propLogic58 _ _ _ Shared03.fact197 fact1040 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1642 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic44 _ _ _ fact1035 («conditional_rule.sum-t-d» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1643 : ¬(T1Space (sp52)) :=
  propLogic39 _ _ _ Shared03.fact494 («conditional_rule.sum-t1» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1644 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic39 _ _ _ Shared03.fact483 («conditional_rule.sum-kc-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1645 : ¬(T2Space (sp52)) :=
  propLogic39 _ _ _ Shared03.fact496 («conditional_rule.sum-t2» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1646 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic39 _ _ _ Shared03.fact477 («conditional_rule.sum-d-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1647 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic39 _ _ _ Shared03.fact482 («conditional_rule.sum-well-filtered» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1648 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic39 _ _ _ Shared03.fact487 («conditional_rule.sum-sober» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1649 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic44 _ _ _ fact1047 («conditional_rule.sum-alexandrov» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1650 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic39 _ _ _ Shared01.fact136 («conditional_rule.sum-scott» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1651 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic44 _ _ _ fact1052 («conditional_rule.sum-b-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1652 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic44 _ _ _ fact1051 («conditional_rule.sum-c-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1653 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic59 _ _ _ fact1058 Shared01.fact126 («conditional_rule.sum-core-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1654 : CompactSpace (sp52) :=
  propLogic59 _ _ _ fact1060 Shared03.fact468 («conditional_rule.sum-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1655 : LocallyCompactSpace (sp52) :=
  propLogic59 _ _ _ fact1057 Shared01.fact125 («conditional_rule.sum-locally-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1656 : PrespectralSpace (sp52) :=
  propLogic59 _ _ _ fact1056 Shared01.fact118 («conditional_rule.sum-compact-open-basis» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1657 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic59 _ _ _ fact1064 Shared01.fact116 («conditional_rule.sum-coherent» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1658 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic39 _ _ _ Shared03.fact501 («conditional_rule.sum-noetherian» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1659 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic39 _ _ _ Shared03.fact505 («conditional_rule.sum-zero-dimensional» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1660 : ¬(Finite (sp52)) :=
  propLogic39 _ _ _ Shared01.fact132 («conditional_rule.sum-finite» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1661 : Countable (sp52) :=
  propLogic59 _ _ _ fact1636 Shared03.fact474 («conditional_rule.sum-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1662 : FirstCountableTopology (sp52) :=
  propLogic59 _ _ _ fact1071 Shared03.fact479 («conditional_rule.sum-first-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1663 : SecondCountableTopology (sp52) :=
  propLogic59 _ _ _ fact1070 Shared03.fact473 («conditional_rule.sum-second-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1664 : BaireSpace (sp52) :=
  propLogic59 _ _ _ fact1074 Shared03.fact455 («conditional_rule.sum-baire» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1665 : T0Space (sp52) :=
  propLogic59 _ _ _ fact1040 Shared03.fact471 («conditional_rule.sum-t0» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1666 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic35 _ _ fact1617 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1667 : Nonempty TopologyByExample.KhalimskyLine := by
  have h3499 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h3499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1668 : Nonempty (sp56) := by
  have h3500 : Nonempty TopologyByExample.KhalimskyLine := condition1667
  let : Nonempty TopologyByExample.KhalimskyLine := h3500
  have h3498 : Nonempty (sp56) := inferInstance
  exact h3498
private theorem fact1669 : ¬(T1Space (sp37)) :=
  have _h3501 : Nonempty (sp56) := condition1668
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact1670 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h3504 : Nonempty (sp56) := condition1668
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact1671 : ¬(T2Space (sp37)) :=
  have _h3507 : Nonempty (sp56) := condition1668
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact1672 : TopologyByExample.DSpace (sp37) :=
  propLogic37 _ _ fact1621 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact1673 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic37 _ _ fact1622 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact1674 : TopologyByExample.SoberSpace (sp37) :=
  propLogic37 _ _ fact1623 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact1675 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic35 _ _ fact1624 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact1676 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic35 _ _ fact1625 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact1677 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic35 _ _ fact1626 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact1678 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic35 _ _ fact1627 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact1679 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic37 _ _ fact1628 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact1680 : CompactSpace (sp37) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact1681 : LocallyCompactSpace (sp37) :=
  propLogic37 _ _ fact1630 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact1682 : PrespectralSpace (sp37) :=
  propLogic37 _ _ fact1631 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact1683 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic37 _ _ fact1632 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact1684 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic35 _ _ fact1633 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact1685 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h3536 : Nonempty (sp56) := condition1668
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1686 : ¬(Finite (sp37)) :=
  propLogic35 _ _ fact1635 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact1687 : Countable (sp37) :=
  propLogic37 _ _ fact1637 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact1688 : FirstCountableTopology (sp37) :=
  propLogic37 _ _ fact1638 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact1689 : SecondCountableTopology (sp37) :=
  propLogic37 _ _ fact1639 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact1690 : BaireSpace (sp37) :=
  propLogic37 _ _ fact1640 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact1691 : T0Space (sp37) :=
  propLogic37 _ _ fact1641 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact1692 : ¬(R0Space (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_r0Space
private theorem fact1693 : ¬(T1Space (PrimeSpectrum ℤ)) :=
  propLogic3 _ _ fact1692 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1694 : ¬(Finite (PrimeSpectrum ℤ)) :=
  propLogic0 _ _ fact1049 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (PrimeSpectrum ℤ)))
private theorem fact1695 : ¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ)) :=
  propLogic11 _ _ _ fact1055 fact1694 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (PrimeSpectrum ℤ)))
private theorem fact1696 : ¬(NormalSpace (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_normalSpace
private theorem fact1697 : ¬(T2Space (PrimeSpectrum ℤ)) :=
  propLogic15 _ _ _ fact1060 fact1696 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1698 : LocallyPathConnectedSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.locallyPathConnectedSpace
private theorem fact1699 : LocallyConnectedSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1698 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (PrimeSpectrum ℤ)))
private theorem fact1700 : ¬(PerfectlyNormalSpace (PrimeSpectrum ℤ)) :=
  propLogic0 _ _ fact1692 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1701 : ¬(ZeroDimensionalSpace (PrimeSpectrum ℤ)) :=
  propLogic15 _ _ _ fact1699 fact1700 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1702 : TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact858 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1703 : TopologyByExample.CSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact867 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1704 : LocallyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact855 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1705 : TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact1704 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1706 : TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact858 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1707 : TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact1706 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1708 : BaireSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact859 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Pseudocircle)))
-- 10000000000010010000100: sum(closed-ray-omega-one, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness273 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact9, fact10, fact12, fact14, fact16, fact18, fact20, fact22, fact24, fact26, fact27, fact28, fact29, fact31, fact32, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises273 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  Core.mk_realises 1085441 (dec_true fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact9) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_true fact18) (dec_false fact20) (dec_false fact22) (dec_true fact24) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_true fact31) (dec_false fact32) (dec_false fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact36, realises273⟩
-- 11111110000000010100100: rationals-times-discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness322 : (TopologyByExample.TDSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T1Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T2Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(AlexandrovDiscrete (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(LocallyCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(Finite (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(Countable (ℚ × WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(BaireSpace (ℚ × WithDiscreteTopology ℝ))) := ⟨fact37, fact38, fact40, fact39, fact41, fact43, fact42, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises322 : Core.studyRow (ℚ × WithDiscreteTopology ℝ) = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  Core.mk_realises 1212543 (dec_true fact37) (dec_true fact38) (dec_true fact40) (dec_true fact39) (dec_true fact41) (dec_true fact43) (dec_true fact42) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_false fact60) (dec_false fact61)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow322 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  ⟨(ℚ × WithDiscreteTopology ℝ), inferInstance, fact62, realises322⟩
-- 00000000000000000000110: sum(rationals, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness323 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact73, fact75, fact77, fact79, fact80, fact82, fact83, fact85, fact86, fact88, fact90, fact92, fact94, fact95, fact97, fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises323 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  Core.mk_realises 3145728 (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact73) (dec_false fact75) (dec_false fact77) (dec_false fact79) (dec_false fact80) (dec_false fact82) (dec_false fact83) (dec_false fact85) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_true fact95) (dec_true fact97) (dec_false fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow323 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact99, realises323⟩
-- 10001000000000000000110: sum(rationals, open-extension(product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness326 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises326 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  Core.mk_realises 3145745 (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact120) (dec_true fact121) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow326 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact123, realises326⟩
-- 11001000000000000000110: sum(rationals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness327 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises327 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  Core.mk_realises 3145747 (dec_true fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact144) (dec_true fact145) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow327 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact147, realises327⟩
-- 00000000000010000000110: open-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness332 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact148, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises332 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  Core.mk_realises 3149824 (dec_false fact148) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_true fact170) (dec_false fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow332 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact172, realises332⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared02.fact641, Shared02.fact644, Shared02.fact634, Shared02.fact645, Shared02.fact630, Shared02.fact646, Shared02.fact639, fact72, fact74, fact76, fact78, Shared02.fact628, fact81, Shared02.fact635, fact84, Shared02.fact624, fact87, fact89, fact91, fact93, Shared02.fact633, fact96, Shared02.fact623⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared02.fact641) (dec_false Shared02.fact644) (dec_false Shared02.fact634) (dec_false Shared02.fact645) (dec_false Shared02.fact630) (dec_false Shared02.fact646) (dec_false Shared02.fact639) (dec_false fact72) (dec_false fact74) (dec_false fact76) (dec_false fact78) (dec_true Shared02.fact628) (dec_false fact81) (dec_true Shared02.fact635) (dec_false fact84) (dec_false Shared02.fact624) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_true Shared02.fact633) (dec_true fact96) (dec_false Shared02.fact623)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact642, realises339⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact173, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_true fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_true fact195) (dec_false fact196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact197, realises347⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact198, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact198) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_true fact209) (dec_true fact210) (dec_true fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_true fact220) (dec_false fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact222, realises354⟩
-- 00000000100101100000110: sum(sum(khalimsky-line, nat-upper-alexandrov), sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness360 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact232, fact234, fact236, fact238, fact240, fact241, fact243, fact245, fact247, fact248, fact249, fact250, fact252, fact254, fact256, fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises360 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  Core.mk_realises 3172608 (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact232) (dec_true fact234) (dec_false fact236) (dec_false fact238) (dec_true fact240) (dec_false fact241) (dec_true fact243) (dec_true fact245) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact252) (dec_true fact254) (dec_true fact256) (dec_false fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow360 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact259, realises360⟩
-- 00000000100111100000110: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness368 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact273, fact274, fact275, fact276, fact278, fact279, fact280, fact281, fact282, fact283, fact284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises368 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  Core.mk_realises 3176704 (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_true fact273) (dec_true fact274) (dec_true fact275) (dec_false fact276) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_true fact283) (dec_false fact284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow368 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact285, realises368⟩
-- 00000000000000010000110: sum(rationals, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness371 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises371 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  Core.mk_realises 3178496 (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_true fact307) (dec_false fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow371 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact309, realises371⟩
-- 00000000000010010000110: open-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness380 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact310, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises380 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  Core.mk_realises 3182592 (dec_false fact310) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_true fact332) (dec_false fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow380 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact334, realises380⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared02.fact640, Shared02.fact643, Shared01.fact865, Shared01.fact871, Shared02.fact629, Shared02.fact637, Shared02.fact638, Shared02.fact990, Shared02.fact1006, Shared02.fact993, Shared02.fact625, Shared02.fact627, Shared01.fact858, Shared02.fact626, Shared02.fact992, Shared01.fact857, Shared01.fact866, Shared01.fact872, Shared01.fact862, Shared02.fact989, Shared02.fact632, Shared02.fact631, Shared02.fact621⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared02.fact640) (dec_false Shared02.fact643) (dec_false Shared01.fact865) (dec_false Shared01.fact871) (dec_false Shared02.fact629) (dec_false Shared02.fact637) (dec_false Shared02.fact638) (dec_false Shared02.fact990) (dec_true Shared02.fact1006) (dec_false Shared02.fact993) (dec_true Shared02.fact625) (dec_true Shared02.fact627) (dec_false Shared01.fact858) (dec_true Shared02.fact626) (dec_false Shared02.fact992) (dec_true Shared01.fact857) (dec_false Shared01.fact866) (dec_false Shared01.fact872) (dec_false Shared01.fact862) (dec_false Shared02.fact989) (dec_true Shared02.fact632) (dec_true Shared02.fact631) (dec_false Shared02.fact621)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared02.fact636, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_false fact344) (dec_true fact345) (dec_true fact346) (dec_true fact347) (dec_true fact348) (dec_false fact349) (dec_true fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true fact355) (dec_true fact356) (dec_false fact357)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact358, realises402⟩
-- 00000000100101110000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness408 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises408 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3205376 : Nat).testBit i.val) :=
  Core.mk_realises 3205376 (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_false fact371) (dec_true fact372) (dec_true fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_true fact379) (dec_true fact380) (dec_false fact381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow408 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205376 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact382, realises408⟩
-- 00000000100111110000110: sum(power-nat-scott, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness416 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises416 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  Core.mk_realises 3209472 (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_true fact394) (dec_true fact395) (dec_true fact396) (dec_true fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_true fact404) (dec_false fact405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow416 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact406, realises416⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact408, fact407, fact410, fact409, fact411, fact412, fact413, fact419, fact420, fact424, fact423, fact425, fact426, fact422, fact427, fact428, fact429, fact430, fact431, fact433, fact434, fact435, fact439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact408) (dec_true fact407) (dec_true fact410) (dec_true fact409) (dec_true fact411) (dec_true fact412) (dec_true fact413) (dec_false fact419) (dec_false fact420) (dec_false fact424) (dec_false fact423) (dec_false fact425) (dec_false fact426) (dec_false fact422) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_true fact430) (dec_false fact431) (dec_false fact433) (dec_true fact434) (dec_true fact435) (dec_false fact439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact440, realises419⟩
-- 00000000000000000001110: sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness420 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises420 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  Core.mk_realises 3670016 (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_true fact460) (dec_true fact461) (dec_true fact462) (dec_false fact463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow420 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact464, realises420⟩
-- 00001000000000000001110: sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness422 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact465, fact466, fact467, fact468, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact479, fact481, fact483, fact485, fact487, fact489, fact490, fact491, fact493, fact495, fact497, fact498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises422 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  Core.mk_realises 3670032 (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact479) (dec_false fact481) (dec_false fact483) (dec_false fact485) (dec_false fact487) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_true fact493) (dec_true fact495) (dec_true fact497) (dec_false fact498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact500, realises422⟩
-- 10001000000000000001110: sum(rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness423 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises423 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  Core.mk_realises 3670033 (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_true fact520) (dec_true fact521) (dec_true fact522) (dec_false fact523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact524, realises423⟩
-- 00001110000000000001110: sum(rationals, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness425 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises425 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  Core.mk_realises 3670128 (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_true fact529) (dec_true fact530) (dec_true fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_true fact544) (dec_true fact545) (dec_true fact546) (dec_false fact547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact548, realises425⟩
-- 10001110000000000001110: product(poset-two-zeros, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness426 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) := ⟨fact549, fact550, fact551, fact552, fact469, fact554, fact553, fact555, fact556, fact557, fact558, fact478, fact480, fact482, fact484, fact486, fact488, fact559, fact560, fact492, fact494, fact496, fact561⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises426 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (ℚ)) = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  Core.mk_realises 3670129 (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact469) (dec_true fact554) (dec_true fact553) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact478) (dec_false fact480) (dec_false fact482) (dec_false fact484) (dec_false fact486) (dec_false fact488) (dec_false fact559) (dec_false fact560) (dec_true fact492) (dec_true fact494) (dec_true fact496) (dec_false fact561)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow426 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (ℚ)), inferInstance, fact499, realises426⟩
-- 00000000000010000001110: open-extension(sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness428 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact562, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises428 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  Core.mk_realises 3674112 (dec_false fact562) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_true fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_true fact582) (dec_true fact583) (dec_true fact584) (dec_false fact585)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow428 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact586, realises428⟩
-- 10000000000010000001110: sum(nat-upper-alexandrov, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness429 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact596, fact598, fact600, fact602, fact604, fact606, fact608, fact610, fact612, fact614, fact615, fact616, fact618, fact620, fact622, fact623⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises429 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  Core.mk_realises 3674113 (dec_true fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact596) (dec_false fact598) (dec_false fact600) (dec_false fact602) (dec_false fact604) (dec_true fact606) (dec_false fact608) (dec_false fact610) (dec_false fact612) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_true fact618) (dec_true fact620) (dec_true fact622) (dec_false fact623)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow429 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact625, realises429⟩
-- 00001000000010000001110: open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness430 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact626, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises430 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  Core.mk_realises 3674128 (dec_false fact626) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_true fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_true fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_true fact647) (dec_true fact648) (dec_true fact649) (dec_false fact650)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow430 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact651, realises430⟩
-- 10001000000010000001110: sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness431 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact652, fact654, fact655, fact656, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises431 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  Core.mk_realises 3674129 (dec_true fact652) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_true fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_true fact673) (dec_true fact674) (dec_true fact675) (dec_false fact676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow431 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact677, realises431⟩
-- 00001110000010000001110: open-extension(sum(rationals, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness432 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact678, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises432 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  Core.mk_realises 3674224 (dec_false fact678) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_true fact684) (dec_true fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698) (dec_true fact699) (dec_true fact700) (dec_false fact701)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow432 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact702, realises432⟩
-- 10001110000010000001110: open-extension(product(poset-two-zeros, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness433 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) := ⟨fact587, fact653, fact703, fact704, fact657, fact705, fact706, fact595, fact597, fact599, fact601, fact603, fact605, fact607, fact609, fact611, fact613, fact707, fact708, fact617, fact619, fact621, fact709⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises433 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))) = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  Core.mk_realises 3674225 (dec_true fact587) (dec_false fact653) (dec_false fact703) (dec_false fact704) (dec_true fact657) (dec_true fact705) (dec_true fact706) (dec_false fact595) (dec_false fact597) (dec_false fact599) (dec_false fact601) (dec_false fact603) (dec_true fact605) (dec_false fact607) (dec_false fact609) (dec_false fact611) (dec_false fact613) (dec_false fact707) (dec_false fact708) (dec_true fact617) (dec_true fact619) (dec_true fact621) (dec_false fact709)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow433 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))), inferInstance, fact624, realises433⟩
-- 00000000000000010001110: sum(rationals, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness454 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises454 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  Core.mk_realises 3702784 (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_true fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_true fact730) (dec_true fact731) (dec_false fact732)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow454 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact733, realises454⟩
-- 10000000000000010001110: sum(rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness455 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises455 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  Core.mk_realises 3702785 (dec_true fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_true fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_true fact754) (dec_true fact755) (dec_false fact756)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow455 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact757, realises455⟩
-- 00001000000000010001110: sum(rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness456 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises456 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  Core.mk_realises 3702800 (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_true fact778) (dec_true fact779) (dec_false fact780)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow456 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact781, realises456⟩
-- 10001000000000010001110: sum(rationals, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness457 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises457 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  Core.mk_realises 3702801 (dec_true fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_true fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_true fact802) (dec_true fact803) (dec_false fact804)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow457 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact805, realises457⟩
-- 11001000000000010001110: sum(rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness458 : (TopologyByExample.TDSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises458 : Core.studyRow ((ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  Core.mk_realises 3702803 (dec_true fact806) (dec_true fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_true fact826) (dec_true fact827) (dec_false fact828)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow458 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact829, realises458⟩
-- 00001110000000010001110: sum(rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness459 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises459 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  Core.mk_realises 3702896 (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_true fact835) (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_true fact850) (dec_true fact851) (dec_false fact852)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow459 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact853, realises459⟩
-- 10001110000000010001110: product(pseudocircle, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness460 : (TopologyByExample.TDSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (Countable ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) := ⟨fact857, fact866, fact873, fact877, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact897, fact899, fact901, fact902⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises460 : Core.studyRow ((TopologyByExample.Pseudocircle) × (ℚ)) = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  Core.mk_realises 3702897 (dec_true fact857) (dec_false fact866) (dec_false fact873) (dec_false fact877) (dec_true fact881) (dec_true fact882) (dec_true fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_true fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_true fact897) (dec_true fact899) (dec_true fact901) (dec_false fact902)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow460 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Pseudocircle) × (ℚ)), inferInstance, fact903, realises460⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact904, fact905, fact906, fact907, fact909, fact911, fact913, fact914, fact917, fact919, fact921, fact923, fact925, fact927, fact929, fact931, fact933, fact934, fact935, fact938, fact940, fact943, fact945⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact909) (dec_false fact911) (dec_false fact913) (dec_false fact914) (dec_false fact917) (dec_false fact919) (dec_false fact921) (dec_false fact923) (dec_true fact925) (dec_false fact927) (dec_false fact929) (dec_true fact931) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_true fact938) (dec_true fact940) (dec_true fact943) (dec_false fact945)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact947, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact948, fact949, fact950, fact951, fact908, fact910, fact912, fact952, fact916, fact918, fact920, fact922, fact924, fact926, fact928, fact930, fact932, fact953, fact954, fact937, fact939, fact942, fact944⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact908) (dec_false fact910) (dec_false fact912) (dec_false fact952) (dec_false fact916) (dec_false fact918) (dec_false fact920) (dec_false fact922) (dec_true fact924) (dec_false fact926) (dec_false fact928) (dec_true fact930) (dec_false fact932) (dec_false fact953) (dec_false fact954) (dec_true fact937) (dec_true fact939) (dec_true fact942) (dec_false fact944)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact946, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact955, fact956, fact957, fact958, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_true fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_true fact975) (dec_true fact976) (dec_true fact977) (dec_false fact978)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact979, realises464⟩
-- 10001000000010010001110: sum(cofinite-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness465 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact980, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises465 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  Core.mk_realises 3706897 (dec_true fact980) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_true fact993) (dec_false fact994) (dec_false fact995) (dec_true fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_true fact1000) (dec_true fact1001) (dec_true fact1002) (dec_false fact1003)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow465 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1004, realises465⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1005, fact1006, fact1007, fact1008, fact1009, fact1011, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_true fact1009) (dec_true fact1011) (dec_true fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_true fact1027) (dec_true fact1028) (dec_false fact1029)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1030, realises466⟩
-- 10001110000010010001110: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness467 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) ∧ (Countable (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ℚ))) := ⟨fact0, fact981, fact1031, fact1032, fact959, fact1010, fact1012, fact8, fact915, fact11, fact13, fact15, fact17, fact19, fact21, fact23, fact25, fact1033, fact1034, fact936, fact30, fact941, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises467 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  Core.mk_realises 3706993 (dec_true fact0) (dec_false fact981) (dec_false fact1031) (dec_false fact1032) (dec_true fact959) (dec_true fact1010) (dec_true fact1012) (dec_false fact8) (dec_false fact915) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_true fact17) (dec_false fact19) (dec_false fact21) (dec_true fact23) (dec_false fact25) (dec_false fact1033) (dec_false fact1034) (dec_true fact936) (dec_true fact30) (dec_true fact941) (dec_false fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow467 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact35, realises467⟩
-- 11111110000000010101110: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness498 : (TopologyByExample.TDSpace ℚ) ∧ (T1Space ℚ) ∧ (TopologyByExample.KCSpace ℚ) ∧ (T2Space ℚ) ∧ (TopologyByExample.DSpace ℚ) ∧ (TopologyByExample.WellFilteredSpace ℚ) ∧ (TopologyByExample.SoberSpace ℚ) ∧ (¬(AlexandrovDiscrete ℚ)) ∧ (¬(TopologyByExample.ScottTopologySpace ℚ)) ∧ (¬(TopologyByExample.BSpace ℚ)) ∧ (¬(TopologyByExample.CSpace ℚ)) ∧ (¬(TopologyByExample.CoreCompactSpace ℚ)) ∧ (¬(CompactSpace ℚ)) ∧ (¬(LocallyCompactSpace ℚ)) ∧ (¬(PrespectralSpace ℚ)) ∧ (TopologyByExample.CoherentSpace ℚ) ∧ (¬(TopologicalSpace.NoetherianSpace ℚ)) ∧ (ZeroDimensionalSpace ℚ) ∧ (¬(Finite ℚ)) ∧ (Countable ℚ) ∧ (FirstCountableTopology ℚ) ∧ (SecondCountableTopology ℚ) ∧ (¬(BaireSpace ℚ)) := ⟨Shared03.fact897, Shared03.fact889, Shared01.fact826, Shared03.fact880, Shared03.fact890, Shared01.fact847, Shared03.fact895, Shared01.fact816, Shared01.fact844, Shared01.fact818, Shared01.fact817, Shared01.fact837, Shared01.fact828, Shared03.fact882, Shared01.fact829, Shared01.fact827, Shared01.fact842, Shared01.fact848, Shared01.fact840, Shared03.fact877, Shared02.fact738, Shared02.fact739, Shared03.fact883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises498 : Core.studyRow (ℚ) = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  Core.mk_realises 3833983 (dec_true Shared03.fact897) (dec_true Shared03.fact889) (dec_true Shared01.fact826) (dec_true Shared03.fact880) (dec_true Shared03.fact890) (dec_true Shared01.fact847) (dec_true Shared03.fact895) (dec_false Shared01.fact816) (dec_false Shared01.fact844) (dec_false Shared01.fact818) (dec_false Shared01.fact817) (dec_false Shared01.fact837) (dec_false Shared01.fact828) (dec_false Shared03.fact882) (dec_false Shared01.fact829) (dec_true Shared01.fact827) (dec_false Shared01.fact842) (dec_true Shared01.fact848) (dec_false Shared01.fact840) (dec_true Shared03.fact877) (dec_true Shared02.fact738) (dec_true Shared02.fact739) (dec_false Shared03.fact883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow498 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared03.fact899, realises498⟩
-- 00001110000111110000101: sum(either-or, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness867 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) := ⟨fact1036, fact1037, fact1038, fact1039, fact1044, fact1045, fact1046, fact1048, fact1050, fact1053, fact1054, fact1059, fact1061, fact1062, fact1063, fact1065, fact1066, fact1067, fact1068, fact1069, fact1072, fact1073, fact1075⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises867 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  Core.mk_realises 5306480 (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1044) (dec_true fact1045) (dec_true fact1046) (dec_false fact1048) (dec_false fact1050) (dec_false fact1053) (dec_false fact1054) (dec_true fact1059) (dec_true fact1061) (dec_true fact1062) (dec_true fact1063) (dec_true fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1072) (dec_false fact1073) (dec_true fact1075)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow867 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1076, realises867⟩
-- 00000000000000000000111: closed-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness888 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises888 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  Core.mk_realises 7340032 (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact1097) (dec_true fact1098) (dec_true fact1099)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow888 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1100, realises888⟩
-- 10001000000000000000111: closed-extension(sum(rationals, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness891 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1101, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises891 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  Core.mk_realises 7340049 (dec_true fact1101) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_true fact1123) (dec_true fact1124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow891 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1125, realises891⟩
-- 00000000000010000000111: closed-extension(open-extension(sum(rationals, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness896 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1126, fact1128, fact1130, fact1134, fact1127, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1129, fact1145, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises896 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  Core.mk_realises 7344128 (dec_false fact1126) (dec_false fact1128) (dec_false fact1130) (dec_false fact1134) (dec_false fact1127) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1129) (dec_false fact1145) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_true fact1152) (dec_true fact1153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow896 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1154, realises896⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_false fact1167) (dec_true fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_true fact1175) (dec_true fact1176) (dec_true fact1177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1178, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1179, fact1181, fact1183, fact1187, fact1180, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1182, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1179) (dec_false fact1181) (dec_false fact1183) (dec_false fact1187) (dec_false fact1180) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194) (dec_true fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1182) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_true fact1202) (dec_true fact1203) (dec_true fact1204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1205, realises915⟩
-- 00000000100101100000111: sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness934 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises934 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  Core.mk_realises 7366912 (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217) (dec_false fact1218) (dec_true fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_true fact1227) (dec_true fact1228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow934 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1229, realises934⟩
-- 00001110100101100000111: sum(khalimsky-line, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness935 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1230, fact1231, fact1232, fact1233, fact1235, fact1237, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises935 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  Core.mk_realises 7367024 (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1235) (dec_true fact1237) (dec_true fact1239) (dec_false fact1240) (dec_true fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_true fact1246) (dec_true fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_true fact1254) (dec_true fact1256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow935 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1257, realises935⟩
-- 00000000100111100000111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness946 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises946 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  Core.mk_realises 7371008 (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_true fact1270) (dec_true fact1271) (dec_true fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_true fact1279) (dec_true fact1280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow946 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1281, realises946⟩
-- 00001110100111100000111: sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness947 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact223, fact1282, fact1283, fact1284, fact1234, fact1236, fact1238, fact231, fact233, fact235, fact237, fact239, fact272, fact242, fact244, fact246, fact277, fact1285, fact1286, fact251, fact253, fact255, fact1255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises947 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  Core.mk_realises 7371120 (dec_false fact223) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1234) (dec_true fact1236) (dec_true fact1238) (dec_false fact231) (dec_true fact233) (dec_false fact235) (dec_false fact237) (dec_true fact239) (dec_true fact272) (dec_true fact242) (dec_true fact244) (dec_false fact246) (dec_false fact277) (dec_false fact1285) (dec_false fact1286) (dec_false fact251) (dec_true fact253) (dec_true fact255) (dec_true fact1255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow947 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact258, realises947⟩
-- 00000000000000010000111: closed-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness951 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises951 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  Core.mk_realises 7372800 (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307) (dec_true fact1308) (dec_true fact1309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow951 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1310, realises951⟩
-- 00000000000010010000111: closed-extension(open-extension(sum(rationals, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness959 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1311, fact1313, fact1315, fact1319, fact1312, fact1314, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises959 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  Core.mk_realises 7376896 (dec_false fact1311) (dec_false fact1313) (dec_false fact1315) (dec_false fact1319) (dec_false fact1312) (dec_false fact1314) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_false fact1330) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_true fact1336) (dec_true fact1337) (dec_true fact1338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow959 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1339, realises959⟩
-- 00000000100101110000111: sum(sum(khalimsky-line, power-nat-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness996 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises996 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  Core.mk_realises 7399680 (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_false fact1349) (dec_false fact1350) (dec_true fact1351) (dec_false fact1352) (dec_true fact1353) (dec_true fact1354) (dec_true fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_true fact1361) (dec_true fact1362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow996 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1363, realises996⟩
-- 00001110100101110000111: sum(khalimsky-line, sum(power-nat-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness997 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises997 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  Core.mk_realises 7399792 (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_true fact1369) (dec_true fact1370) (dec_false fact1371) (dec_true fact1372) (dec_false fact1373) (dec_false fact1374) (dec_true fact1375) (dec_false fact1376) (dec_true fact1377) (dec_true fact1378) (dec_true fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_true fact1385) (dec_true fact1386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow997 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1387, realises997⟩
-- 00000000100111110000111: sum(power-nat-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1007 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1007 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  Core.mk_realises 7403776 (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_true fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401) (dec_true fact1402) (dec_true fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_true fact1409) (dec_true fact1410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1007 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1411, realises1007⟩
-- 00001000000000000001111: closed-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1017 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1017 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  Core.mk_realises 7864336 (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1017 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1435, realises1017⟩
-- 00001000000010000001111: closed-extension(open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1024 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1436, fact1437, fact1439, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1438, fact1455, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1024 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  Core.mk_realises 7868432 (dec_false fact1436) (dec_false fact1437) (dec_false fact1439) (dec_false fact1443) (dec_true fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1438) (dec_false fact1455) (dec_false fact1458) (dec_false fact1459) (dec_true fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1024 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1464, realises1024⟩
-- 10001000000010000001111: closed-extension(sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1025 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact1465, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1025 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  Core.mk_realises 7868433 (dec_true fact1465) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_true fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_true fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488) (dec_true fact1489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1025 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))), inferInstance, fact1490, realises1025⟩
-- 00001000000000010001111: closed-extension(sum(rationals, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1060 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1491, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1060 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  Core.mk_realises 7897104 (dec_false fact1491) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_true fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513) (dec_true fact1514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1060 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1515, realises1060⟩
-- 10001000000000010001111: closed-extension(sum(rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1061 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1516, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1061 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  Core.mk_realises 7897105 (dec_true fact1516) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_true fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_true fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1061 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1540, realises1061⟩
-- 10001110000000010001111: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1063 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) ∧ (Countable (TopologyByExample.ClosedExtension (ℚ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℚ))) := ⟨fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1063 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  Core.mk_realises 7897201 (dec_true fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_true fact1561) (dec_true fact1562) (dec_true fact1563)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1063 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact1564, realises1063⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1565, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1565) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_true fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1591, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1592, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1592) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_true fact1605) (dec_false fact1606) (dec_false fact1607) (dec_true fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_true fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1616, realises1068⟩
-- 00001110000101110001111: sum(khalimsky-line, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1075 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) := ⟨fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1637, fact1638, fact1639, fact1640⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1075 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  Core.mk_realises 7923824 (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_true fact1630) (dec_true fact1631) (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1637) (dec_true fact1638) (dec_true fact1639) (dec_true fact1640)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1075 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1641, realises1075⟩
-- 00000000000111110001111: sum(prime-ideal-topology, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1085 : (¬(TopologyByExample.TDSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1085 : Core.studyRow ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  Core.mk_realises 7927808 (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_true fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656) (dec_true fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_true fact1661) (dec_true fact1662) (dec_true fact1663) (dec_true fact1664)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1085 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  ⟨((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1665, realises1085⟩
-- 00001110000111110001111: open-extension(sum(khalimsky-line, prime-ideal-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1089 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) := ⟨fact1666, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1089 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  Core.mk_realises 7927920 (dec_false fact1666) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_true fact1672) (dec_true fact1673) (dec_true fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_true fact1679) (dec_true fact1680) (dec_true fact1681) (dec_true fact1682) (dec_true fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_true fact1687) (dec_true fact1688) (dec_true fact1689) (dec_true fact1690)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1089 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))), inferInstance, fact1691, realises1089⟩
-- 00001110000111111001111: prime-ideal-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1103 : (¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ))) ∧ (¬(T1Space (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ))) ∧ (¬(T2Space (PrimeSpectrum ℤ))) ∧ (TopologyByExample.DSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.SoberSpace (PrimeSpectrum ℤ)) ∧ (¬(AlexandrovDiscrete (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.BSpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.CSpace (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ)) ∧ (CompactSpace (PrimeSpectrum ℤ)) ∧ (LocallyCompactSpace (PrimeSpectrum ℤ)) ∧ (PrespectralSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.CoherentSpace (PrimeSpectrum ℤ)) ∧ (TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ)) ∧ (¬(ZeroDimensionalSpace (PrimeSpectrum ℤ))) ∧ (¬(Finite (PrimeSpectrum ℤ))) ∧ (Countable (PrimeSpectrum ℤ)) ∧ (FirstCountableTopology (PrimeSpectrum ℤ)) ∧ (SecondCountableTopology (PrimeSpectrum ℤ)) ∧ (BaireSpace (PrimeSpectrum ℤ)) := ⟨fact1035, fact1693, fact1695, fact1697, fact1043, fact1042, fact1041, fact1047, fact1049, fact1052, fact1051, fact1058, fact1060, fact1057, fact1056, fact1064, fact1055, fact1701, fact1694, fact1636, fact1071, fact1070, fact1074⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1103 : Core.studyRow (PrimeSpectrum ℤ) = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  Core.mk_realises 7993456 (dec_false fact1035) (dec_false fact1693) (dec_false fact1695) (dec_false fact1697) (dec_true fact1043) (dec_true fact1042) (dec_true fact1041) (dec_false fact1047) (dec_false fact1049) (dec_false fact1052) (dec_false fact1051) (dec_true fact1058) (dec_true fact1060) (dec_true fact1057) (dec_true fact1056) (dec_true fact1064) (dec_true fact1055) (dec_false fact1701) (dec_false fact1694) (dec_true fact1636) (dec_true fact1071) (dec_true fact1070) (dec_true fact1074)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  ⟨(PrimeSpectrum ℤ), inferInstance, fact1040, realises1103⟩
-- 10001111111111111011111: pseudocircle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1115 : (TopologyByExample.TDSpace TopologyByExample.Pseudocircle) ∧ (¬(T1Space TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle)) ∧ (¬(T2Space TopologyByExample.Pseudocircle)) ∧ (TopologyByExample.DSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.SoberSpace TopologyByExample.Pseudocircle) ∧ (AlexandrovDiscrete TopologyByExample.Pseudocircle) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.BSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle) ∧ (CompactSpace TopologyByExample.Pseudocircle) ∧ (LocallyCompactSpace TopologyByExample.Pseudocircle) ∧ (PrespectralSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle)) ∧ (Finite TopologyByExample.Pseudocircle) ∧ (Countable TopologyByExample.Pseudocircle) ∧ (FirstCountableTopology TopologyByExample.Pseudocircle) ∧ (SecondCountableTopology TopologyByExample.Pseudocircle) ∧ (BaireSpace TopologyByExample.Pseudocircle) := ⟨fact856, fact864, fact872, fact876, fact880, fact879, fact878, fact855, fact1702, fact867, fact1703, fact1705, fact874, fact1704, fact868, fact1707, fact1706, fact871, fact858, fact896, fact898, fact900, fact1708⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1115 : Core.studyRow (TopologyByExample.Pseudocircle) = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  Core.mk_realises 8257521 (dec_true fact856) (dec_false fact864) (dec_false fact872) (dec_false fact876) (dec_true fact880) (dec_true fact879) (dec_true fact878) (dec_true fact855) (dec_true fact1702) (dec_true fact867) (dec_true fact1703) (dec_true fact1705) (dec_true fact874) (dec_true fact1704) (dec_true fact868) (dec_true fact1707) (dec_true fact1706) (dec_false fact871) (dec_true fact858) (dec_true fact896) (dec_true fact898) (dec_true fact900) (dec_true fact1708)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Pseudocircle), inferInstance, fact854, realises1115⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
